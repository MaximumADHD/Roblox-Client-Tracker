PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["onSave"]
        3 GETUPVAL                         R1 1
        4 NAMECALL                         R1 R1 K1 ["getValue"]
        6 CALL                             R1 1 1
        7 GETTABLEKS                       R1 R1 K2 ["point"]
        9 CALL                             R0 1 0
       10 RETURN                           R0 0

PROTO_1:
        0 GETIMPORT                        R1 K2 [UDim2.fromOffset]
        2 GETTABLEKS                       R2 R0 K3 ["point"]
        4 GETTABLEKS                       R2 R2 K4 ["X"]
        6 GETTABLEKS                       R3 R0 K3 ["point"]
        8 GETTABLEKS                       R3 R3 K5 ["Y"]
       10 CALL                             R1 2 -1
       11 RETURN                           R1 -1

PROTO_2:
        0 GETTABLEKS                       R1 R0 K0 ["visible"]
        2 RETURN                           R1 1

PROTO_3:
        0 GETIMPORT                        R1 K2 [UDim2.fromOffset]
        2 GETTABLEKS                       R2 R0 K3 ["composer"]
        4 GETTABLEKS                       R2 R2 K4 ["X"]
        6 GETTABLEKS                       R3 R0 K3 ["composer"]
        8 GETTABLEKS                       R3 R3 K5 ["Y"]
       10 CALL                             R1 2 -1
       11 RETURN                           R1 -1

PROTO_4:
        0 GETIMPORT                        R1 K2 [UDim2.fromOffset]
        2 GETTABLEKS                       R2 R0 K3 ["width"]
        4 LOADN                            R3 0
        5 CALL                             R1 2 -1
        6 RETURN                           R1 -1

PROTO_5:
        0 GETTABLEKS                       R1 R0 K0 ["composerVisible"]
        2 JUMPIFNOT                        R1 ; [+4]
        3 GETUPVAL                         R2 0
        4 GETTABLEKS                       R2 R2 K1 ["hideComposer"]
        6 NOT                              R1 R2
        7 RETURN                           R1 1

PROTO_6:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R2 R0 K0 ["anchor"]
        3 GETTABLEKS                       R3 R0 K1 ["toolbarRef"]
        5 GETTABLEKS                       R4 R0 K2 ["composerRef"]
        7 CALL                             R1 3 4
        8 GETUPVAL                         R5 1
        9 GETTABLEKS                       R5 R5 K3 ["useCallback"]
       11 NEWCLOSURE                       R6 P0
       12 CAPTURE                          VAL R0
       13 CAPTURE                          VAL R1
       14 NEWTABLE                         R7 0 2
       16 GETTABLEKS                       R8 R0 K4 ["onSave"]
       18 MOVE                             R9 R1
       19 SETLIST                          R7 R8 2 [1]
       21 CALL                             R5 2 1
       22 GETUPVAL                         R6 2
       23 GETUPVAL                         R7 3
       24 GETTABLEKS                       R7 R7 K5 ["View"]
       26 DUPTABLE                         R8 K11 [{["tag"] = "size-full", ["ref"], ["ZIndex"] = 3}]
       27 SETTABLEKS                       R2 R8 K8 ["ref"]
       29 DUPTABLE                         R9 K14 [{"Marker", "Composer"}]
       30 GETUPVAL                         R10 2
       31 GETUPVAL                         R11 3
       32 GETTABLEKS                       R11 R11 K5 ["View"]
       34 DUPTABLE                         R12 K19 [{["tag"] = "anchor-bottom-left", ["Position"], ["Size"], ["Visible"]}]
       35 DUPCLOSURE                       R15 K20 [PROTO_1]
       36 NAMECALL                         R13 R1 K21 ["map"]
       38 CALL                             R13 2 1
       39 SETTABLEKS                       R13 R12 K16 ["Position"]
       41 GETIMPORT                        R13 K24 [UDim2.fromOffset]
       43 MOVE                             R14 R4
       44 MOVE                             R15 R4
       45 CALL                             R13 2 1
       46 SETTABLEKS                       R13 R12 K17 ["Size"]
       48 DUPCLOSURE                       R15 K25 [PROTO_2]
       49 NAMECALL                         R13 R1 K21 ["map"]
       51 CALL                             R13 2 1
       52 SETTABLEKS                       R13 R12 K18 ["Visible"]
       54 DUPTABLE                         R13 K27 [{"Pin"}]
       55 GETUPVAL                         R14 2
       56 GETUPVAL                         R15 4
       57 DUPTABLE                         R16 K32 [{["testId"], ["text"] = "New note", ["hideTooltip"]}]
       58 GETTABLEKS                       R17 R0 K28 ["testId"]
       60 SETTABLEKS                       R17 R16 K28 ["testId"]
       62 GETTABLEKS                       R17 R0 K33 ["hideComposer"]
       64 SETTABLEKS                       R17 R16 K31 ["hideTooltip"]
       66 CALL                             R14 2 1
       67 SETTABLEKS                       R14 R13 K26 ["Pin"]
       69 CALL                             R10 3 1
       70 SETTABLEKS                       R10 R9 K12 ["Marker"]
       72 GETUPVAL                         R10 2
       73 GETUPVAL                         R11 3
       74 GETTABLEKS                       R11 R11 K5 ["View"]
       76 DUPTABLE                         R12 K36 [{["Position"], ["Size"], ["Visible"], ["tag"] = "auto-y", ["ZIndex"] = 2}]
       77 DUPCLOSURE                       R15 K37 [PROTO_3]
       78 NAMECALL                         R13 R1 K21 ["map"]
       80 CALL                             R13 2 1
       81 SETTABLEKS                       R13 R12 K16 ["Position"]
       83 DUPCLOSURE                       R15 K38 [PROTO_4]
       84 NAMECALL                         R13 R1 K21 ["map"]
       86 CALL                             R13 2 1
       87 SETTABLEKS                       R13 R12 K17 ["Size"]
       89 NEWCLOSURE                       R15 P5
       90 CAPTURE                          VAL R0
       91 NAMECALL                         R13 R1 K21 ["map"]
       93 CALL                             R13 2 1
       94 SETTABLEKS                       R13 R12 K18 ["Visible"]
       96 DUPTABLE                         R13 K40 [{"Input"}]
       97 GETUPVAL                         R14 2
       98 GETUPVAL                         R15 5
       99 DUPTABLE                         R16 K46 [{"text", "contextLabel", "onTextChanged", "onSave", "onCancel", "canSave", "saveError", "composerRef"}]
      100 GETTABLEKS                       R17 R0 K29 ["text"]
      102 SETTABLEKS                       R17 R16 K29 ["text"]
      104 GETTABLEKS                       R17 R0 K41 ["contextLabel"]
      106 SETTABLEKS                       R17 R16 K41 ["contextLabel"]
      108 GETTABLEKS                       R17 R0 K42 ["onTextChanged"]
      110 SETTABLEKS                       R17 R16 K42 ["onTextChanged"]
      112 SETTABLEKS                       R5 R16 K4 ["onSave"]
      114 GETTABLEKS                       R17 R0 K43 ["onCancel"]
      116 SETTABLEKS                       R17 R16 K43 ["onCancel"]
      118 GETTABLEKS                       R17 R0 K44 ["canSave"]
      120 SETTABLEKS                       R17 R16 K44 ["canSave"]
      122 GETTABLEKS                       R17 R0 K45 ["saveError"]
      124 SETTABLEKS                       R17 R16 K45 ["saveError"]
      126 SETTABLEKS                       R3 R16 K2 ["composerRef"]
      128 CALL                             R14 2 1
      129 SETTABLEKS                       R14 R13 K39 ["Input"]
      131 CALL                             R10 3 1
      132 SETTABLEKS                       R10 R9 K13 ["Composer"]
      134 CALL                             R6 3 -1
      135 RETURN                           R6 -1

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
       23 GETTABLEKS                       R4 R0 K9 ["Notes"]
       25 GETTABLEKS                       R4 R4 K10 ["UI"]
       27 GETTABLEKS                       R4 R4 K11 ["NoteComposer"]
       29 CALL                             R3 1 1
       30 GETIMPORT                        R4 K5 [require]
       32 GETTABLEKS                       R5 R0 K9 ["Notes"]
       34 GETTABLEKS                       R5 R5 K10 ["UI"]
       36 GETTABLEKS                       R5 R5 K12 ["NoteMarker"]
       38 CALL                             R4 1 1
       39 GETIMPORT                        R5 K5 [require]
       41 GETTABLEKS                       R6 R0 K13 ["Viewport"]
       43 GETTABLEKS                       R6 R6 K14 ["Types"]
       45 CALL                             R5 1 1
       46 GETIMPORT                        R6 K5 [require]
       48 GETTABLEKS                       R7 R0 K13 ["Viewport"]
       50 GETTABLEKS                       R7 R7 K15 ["useProjectedAnchor"]
       52 CALL                             R6 1 1
       53 GETTABLEKS                       R7 R2 K16 ["createElement"]
       55 DUPCLOSURE                       R8 K17 [PROTO_6]
       56 CAPTURE                          VAL R6
       57 CAPTURE                          VAL R2
       58 CAPTURE                          VAL R7
       59 CAPTURE                          VAL R1
       60 CAPTURE                          VAL R4
       61 CAPTURE                          VAL R3
       62 RETURN                           R8 1
