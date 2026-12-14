PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["createNextOrder"]
        3 CALL                             R1 0 1
        4 GETUPVAL                         R2 0
        5 GETTABLEKS                       R2 R2 K0 ["createNextOrder"]
        7 CALL                             R2 0 1
        8 GETUPVAL                         R3 1
        9 GETUPVAL                         R4 2
       10 GETTABLEKS                       R4 R4 K1 ["View"]
       12 DUPTABLE                         R5 K7 [{["ref"], ["tag"] = "col gap-small size-full-0 auto-y padding-small radius-large bg-surface-100", ["testId"] = "AnnotationsNoteComposer"}]
       13 GETTABLEKS                       R6 R0 K8 ["composerRef"]
       15 SETTABLEKS                       R6 R5 K2 ["ref"]
       17 DUPTABLE                         R6 K13 [{"Context", "Comment", "Error", "Actions"}]
       18 GETUPVAL                         R7 1
       19 GETUPVAL                         R8 2
       20 GETTABLEKS                       R8 R8 K14 ["Text"]
       22 DUPTABLE                         R9 K18 [{["Text"], ["tag"] = "size-full-0 auto-y text-body-small text-wrap text-align-x-left content-muted", ["LayoutOrder"], ["testId"] = "AnnotationsNoteContext"}]
       23 GETTABLEKS                       R10 R0 K19 ["contextLabel"]
       25 SETTABLEKS                       R10 R9 K14 ["Text"]
       27 MOVE                             R10 R1
       28 CALL                             R10 0 1
       29 SETTABLEKS                       R10 R9 K16 ["LayoutOrder"]
       31 CALL                             R7 2 1
       32 SETTABLEKS                       R7 R6 K9 ["Context"]
       34 GETUPVAL                         R7 1
       35 GETUPVAL                         R8 2
       36 GETTABLEKS                       R8 R8 K20 ["TextArea"]
       38 DUPTABLE                         R9 K31 [{["label"] = "Comment", ["placeholder"] = "What should change here?", ["text"], ["onChanged"], ["numLines"] = 2, ["size"], ["width"], ["LayoutOrder"], ["testId"] = "AnnotationsNoteComment"}]
       39 GETTABLEKS                       R10 R0 K24 ["text"]
       41 SETTABLEKS                       R10 R9 K24 ["text"]
       43 GETTABLEKS                       R10 R0 K32 ["onTextChanged"]
       45 SETTABLEKS                       R10 R9 K25 ["onChanged"]
       47 GETUPVAL                         R10 2
       48 GETTABLEKS                       R10 R10 K33 ["Enums"]
       50 GETTABLEKS                       R10 R10 K34 ["InputSize"]
       52 GETTABLEKS                       R10 R10 K35 ["Small"]
       54 SETTABLEKS                       R10 R9 K28 ["size"]
       56 GETIMPORT                        R10 K38 [UDim.new]
       58 LOADN                            R11 1
       59 LOADN                            R12 0
       60 CALL                             R10 2 1
       61 SETTABLEKS                       R10 R9 K29 ["width"]
       63 MOVE                             R10 R1
       64 CALL                             R10 0 1
       65 SETTABLEKS                       R10 R9 K16 ["LayoutOrder"]
       67 CALL                             R7 2 1
       68 SETTABLEKS                       R7 R6 K10 ["Comment"]
       70 GETTABLEKS                       R8 R0 K39 ["saveError"]
       72 JUMPIFNOT                        R8 ; [+15]
       73 GETUPVAL                         R7 1
       74 GETUPVAL                         R8 2
       75 GETTABLEKS                       R8 R8 K14 ["Text"]
       77 DUPTABLE                         R9 K42 [{["Text"], ["tag"] = "size-full-0 auto-y text-body-small text-wrap text-align-x-left content-system-alert", ["LayoutOrder"], ["testId"] = "AnnotationsNoteError"}]
       78 GETTABLEKS                       R10 R0 K39 ["saveError"]
       80 SETTABLEKS                       R10 R9 K14 ["Text"]
       82 MOVE                             R10 R1
       83 CALL                             R10 0 1
       84 SETTABLEKS                       R10 R9 K16 ["LayoutOrder"]
       86 CALL                             R7 2 1
       87 JUMP                             ; [+1]
       88 LOADNIL                          R7
       89 SETTABLEKS                       R7 R6 K11 ["Error"]
       91 GETUPVAL                         R7 1
       92 GETUPVAL                         R8 2
       93 GETTABLEKS                       R8 R8 K1 ["View"]
       95 DUPTABLE                         R9 K44 [{["tag"] = "row align-x-right gap-small size-full-0 auto-y", ["LayoutOrder"]}]
       96 MOVE                             R10 R1
       97 CALL                             R10 0 1
       98 SETTABLEKS                       R10 R9 K16 ["LayoutOrder"]
      100 DUPTABLE                         R10 K47 [{"Cancel", "Save"}]
      101 GETUPVAL                         R11 1
      102 GETUPVAL                         R12 2
      103 GETTABLEKS                       R12 R12 K48 ["Button"]
      105 DUPTABLE                         R13 K51 [{["text"] = "Cancel", ["size"], ["onActivated"], ["LayoutOrder"], ["testId"] = "AnnotationsNoteCancel"}]
      106 GETUPVAL                         R14 2
      107 GETTABLEKS                       R14 R14 K33 ["Enums"]
      109 GETTABLEKS                       R14 R14 K34 ["InputSize"]
      111 GETTABLEKS                       R14 R14 K35 ["Small"]
      113 SETTABLEKS                       R14 R13 K28 ["size"]
      115 GETTABLEKS                       R14 R0 K52 ["onCancel"]
      117 SETTABLEKS                       R14 R13 K49 ["onActivated"]
      119 MOVE                             R14 R2
      120 CALL                             R14 0 1
      121 SETTABLEKS                       R14 R13 K16 ["LayoutOrder"]
      123 CALL                             R11 2 1
      124 SETTABLEKS                       R11 R10 K45 ["Cancel"]
      126 GETUPVAL                         R11 1
      127 GETUPVAL                         R12 2
      128 GETTABLEKS                       R12 R12 K48 ["Button"]
      130 DUPTABLE                         R13 K57 [{["text"] = "Save Note", ["size"], ["variant"], ["onActivated"], ["isDisabled"], ["LayoutOrder"], ["testId"] = "AnnotationsNoteSave"}]
      131 GETUPVAL                         R14 2
      132 GETTABLEKS                       R14 R14 K33 ["Enums"]
      134 GETTABLEKS                       R14 R14 K34 ["InputSize"]
      136 GETTABLEKS                       R14 R14 K35 ["Small"]
      138 SETTABLEKS                       R14 R13 K28 ["size"]
      140 GETUPVAL                         R14 2
      141 GETTABLEKS                       R14 R14 K33 ["Enums"]
      143 GETTABLEKS                       R14 R14 K58 ["ButtonVariant"]
      145 GETTABLEKS                       R14 R14 K59 ["Emphasis"]
      147 SETTABLEKS                       R14 R13 K54 ["variant"]
      149 GETTABLEKS                       R14 R0 K60 ["onSave"]
      151 SETTABLEKS                       R14 R13 K49 ["onActivated"]
      153 GETTABLEKS                       R15 R0 K61 ["canSave"]
      155 NOT                              R14 R15
      156 SETTABLEKS                       R14 R13 K55 ["isDisabled"]
      158 MOVE                             R14 R2
      159 CALL                             R14 0 1
      160 SETTABLEKS                       R14 R13 K16 ["LayoutOrder"]
      162 CALL                             R11 2 1
      163 SETTABLEKS                       R11 R10 K46 ["Save"]
      165 CALL                             R7 3 1
      166 SETTABLEKS                       R7 R6 K12 ["Actions"]
      168 CALL                             R3 3 -1
      169 RETURN                           R3 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Annotations"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Parent"]
       11 GETTABLEKS                       R2 R2 K7 ["Foundation"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Parent"]
       18 GETTABLEKS                       R3 R3 K8 ["React"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Parent"]
       25 GETTABLEKS                       R4 R4 K9 ["ReactUtils"]
       27 CALL                             R3 1 1
       28 GETTABLEKS                       R4 R2 K10 ["createElement"]
       30 DUPCLOSURE                       R5 K11 [PROTO_0]
       31 CAPTURE                          VAL R3
       32 CAPTURE                          VAL R4
       33 CAPTURE                          VAL R1
       34 RETURN                           R5 1
