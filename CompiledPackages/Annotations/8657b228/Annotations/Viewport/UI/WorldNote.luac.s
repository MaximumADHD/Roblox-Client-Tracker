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
        2 RETURN                           R1 1

PROTO_6:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R2 R0 K0 ["anchor"]
        3 GETTABLEKS                       R3 R0 K1 ["toolbarRef"]
        5 CALL                             R1 2 4
        6 GETUPVAL                         R5 1
        7 GETTABLEKS                       R5 R5 K2 ["useCallback"]
        9 NEWCLOSURE                       R6 P0
       10 CAPTURE                          VAL R0
       11 CAPTURE                          VAL R1
       12 NEWTABLE                         R7 0 2
       14 GETTABLEKS                       R8 R0 K3 ["onSave"]
       16 MOVE                             R9 R1
       17 SETLIST                          R7 R8 2 [1]
       19 CALL                             R5 2 1
       20 GETUPVAL                         R6 2
       21 GETUPVAL                         R7 3
       22 GETTABLEKS                       R7 R7 K4 ["View"]
       24 DUPTABLE                         R8 K10 [{["tag"] = "size-full", ["ref"], ["ZIndex"] = 3}]
       25 SETTABLEKS                       R2 R8 K7 ["ref"]
       27 DUPTABLE                         R9 K13 [{"Marker", "Composer"}]
       28 GETUPVAL                         R10 2
       29 GETUPVAL                         R11 3
       30 GETTABLEKS                       R11 R11 K4 ["View"]
       32 DUPTABLE                         R12 K18 [{["tag"] = "anchor-bottom-left", ["Position"], ["Size"], ["Visible"]}]
       33 DUPCLOSURE                       R15 K19 [PROTO_1]
       34 NAMECALL                         R13 R1 K20 ["map"]
       36 CALL                             R13 2 1
       37 SETTABLEKS                       R13 R12 K15 ["Position"]
       39 GETIMPORT                        R13 K23 [UDim2.fromOffset]
       41 MOVE                             R14 R4
       42 MOVE                             R15 R4
       43 CALL                             R13 2 1
       44 SETTABLEKS                       R13 R12 K16 ["Size"]
       46 DUPCLOSURE                       R15 K24 [PROTO_2]
       47 NAMECALL                         R13 R1 K20 ["map"]
       49 CALL                             R13 2 1
       50 SETTABLEKS                       R13 R12 K17 ["Visible"]
       52 DUPTABLE                         R13 K26 [{"Pin"}]
       53 GETUPVAL                         R14 2
       54 GETUPVAL                         R15 4
       55 DUPTABLE                         R16 K28 [{"testId"}]
       56 GETTABLEKS                       R17 R0 K27 ["testId"]
       58 SETTABLEKS                       R17 R16 K27 ["testId"]
       60 CALL                             R14 2 1
       61 SETTABLEKS                       R14 R13 K25 ["Pin"]
       63 CALL                             R10 3 1
       64 SETTABLEKS                       R10 R9 K11 ["Marker"]
       66 GETUPVAL                         R10 2
       67 GETUPVAL                         R11 3
       68 GETTABLEKS                       R11 R11 K4 ["View"]
       70 DUPTABLE                         R12 K31 [{["Position"], ["Size"], ["Visible"], ["tag"] = "auto-y", ["ZIndex"] = 2}]
       71 DUPCLOSURE                       R15 K32 [PROTO_3]
       72 NAMECALL                         R13 R1 K20 ["map"]
       74 CALL                             R13 2 1
       75 SETTABLEKS                       R13 R12 K15 ["Position"]
       77 DUPCLOSURE                       R15 K33 [PROTO_4]
       78 NAMECALL                         R13 R1 K20 ["map"]
       80 CALL                             R13 2 1
       81 SETTABLEKS                       R13 R12 K16 ["Size"]
       83 DUPCLOSURE                       R15 K34 [PROTO_5]
       84 NAMECALL                         R13 R1 K20 ["map"]
       86 CALL                             R13 2 1
       87 SETTABLEKS                       R13 R12 K17 ["Visible"]
       89 DUPTABLE                         R13 K36 [{"Input"}]
       90 GETUPVAL                         R14 2
       91 GETUPVAL                         R15 5
       92 DUPTABLE                         R16 K44 [{"text", "contextLabel", "onTextChanged", "onSave", "onCancel", "canSave", "saveError", "composerRef"}]
       93 GETTABLEKS                       R17 R0 K37 ["text"]
       95 SETTABLEKS                       R17 R16 K37 ["text"]
       97 GETTABLEKS                       R17 R0 K38 ["contextLabel"]
       99 SETTABLEKS                       R17 R16 K38 ["contextLabel"]
      101 GETTABLEKS                       R17 R0 K39 ["onTextChanged"]
      103 SETTABLEKS                       R17 R16 K39 ["onTextChanged"]
      105 SETTABLEKS                       R5 R16 K3 ["onSave"]
      107 GETTABLEKS                       R17 R0 K40 ["onCancel"]
      109 SETTABLEKS                       R17 R16 K40 ["onCancel"]
      111 GETTABLEKS                       R17 R0 K41 ["canSave"]
      113 SETTABLEKS                       R17 R16 K41 ["canSave"]
      115 GETTABLEKS                       R17 R0 K42 ["saveError"]
      117 SETTABLEKS                       R17 R16 K42 ["saveError"]
      119 SETTABLEKS                       R3 R16 K43 ["composerRef"]
      121 CALL                             R14 2 1
      122 SETTABLEKS                       R14 R13 K35 ["Input"]
      124 CALL                             R10 3 1
      125 SETTABLEKS                       R10 R9 K12 ["Composer"]
      127 CALL                             R6 3 -1
      128 RETURN                           R6 -1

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
