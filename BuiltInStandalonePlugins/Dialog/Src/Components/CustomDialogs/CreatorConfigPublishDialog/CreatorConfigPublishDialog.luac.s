PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["onResolved"]
        3 DUPTABLE                         R1 K2 [{"message"}]
        4 GETUPVAL                         R2 1
        5 SETTABLEKS                       R2 R1 K1 ["message"]
        7 CALL                             R0 1 0
        8 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["onResolved"]
        3 LOADNIL                          R1
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_2:
        0 GETTABLEKS                       R1 R0 K0 ["input"]
        2 GETTABLEKS                       R2 R1 K1 ["translationStrings"]
        4 GETUPVAL                         R3 0
        5 GETTABLEKS                       R3 R3 K2 ["useState"]
        7 LOADK                            R4 K3 [""]
        8 CALL                             R3 1 2
        9 GETUPVAL                         R5 0
       10 GETTABLEKS                       R5 R5 K4 ["useCallback"]
       12 NEWCLOSURE                       R6 P0
       13 CAPTURE                          VAL R0
       14 CAPTURE                          VAL R3
       15 NEWTABLE                         R7 0 2
       17 GETTABLEKS                       R8 R0 K5 ["onResolved"]
       19 MOVE                             R9 R3
       20 SETLIST                          R7 R8 2 [1]
       22 CALL                             R5 2 1
       23 GETUPVAL                         R6 0
       24 GETTABLEKS                       R6 R6 K4 ["useCallback"]
       26 NEWCLOSURE                       R7 P1
       27 CAPTURE                          VAL R0
       28 NEWTABLE                         R8 0 1
       30 GETTABLEKS                       R9 R0 K5 ["onResolved"]
       32 SETLIST                          R8 R9 1 [1]
       34 CALL                             R6 2 1
       35 GETUPVAL                         R7 0
       36 GETTABLEKS                       R7 R7 K6 ["createElement"]
       38 GETUPVAL                         R8 1
       39 DUPTABLE                         R9 K16 [{["uri"], ["type"] = "Default", ["title"], ["width"] = 405, ["primaryAction"], ["secondaryAction"], ["escapeAction"]}]
       40 GETTABLEKS                       R10 R0 K7 ["uri"]
       42 SETTABLEKS                       R10 R9 K7 ["uri"]
       44 GETTABLEKS                       R10 R2 K17 ["Title"]
       46 SETTABLEKS                       R10 R9 K10 ["title"]
       48 DUPTABLE                         R10 K20 [{"uri", "text", "onActivated"}]
       49 GETUPVAL                         R11 2
       50 GETTABLEKS                       R11 R11 K21 ["child"]
       52 GETTABLEKS                       R12 R0 K7 ["uri"]
       54 LOADK                            R13 K22 ["Publish"]
       55 CALL                             R11 2 1
       56 SETTABLEKS                       R11 R10 K7 ["uri"]
       58 GETTABLEKS                       R11 R2 K23 ["PublishButton"]
       60 SETTABLEKS                       R11 R10 K18 ["text"]
       62 SETTABLEKS                       R5 R10 K19 ["onActivated"]
       64 SETTABLEKS                       R10 R9 K13 ["primaryAction"]
       66 DUPTABLE                         R10 K20 [{"uri", "text", "onActivated"}]
       67 GETUPVAL                         R11 2
       68 GETTABLEKS                       R11 R11 K21 ["child"]
       70 GETTABLEKS                       R12 R0 K7 ["uri"]
       72 LOADK                            R13 K24 ["Cancel"]
       73 CALL                             R11 2 1
       74 SETTABLEKS                       R11 R10 K7 ["uri"]
       76 GETTABLEKS                       R11 R2 K25 ["CancelButton"]
       78 SETTABLEKS                       R11 R10 K18 ["text"]
       80 SETTABLEKS                       R6 R10 K19 ["onActivated"]
       82 SETTABLEKS                       R10 R9 K14 ["secondaryAction"]
       84 DUPTABLE                         R10 K27 [{"uri", "onClose"}]
       85 GETUPVAL                         R11 2
       86 GETTABLEKS                       R11 R11 K21 ["child"]
       88 GETTABLEKS                       R12 R0 K7 ["uri"]
       90 LOADK                            R13 K28 ["Close"]
       91 CALL                             R11 2 1
       92 SETTABLEKS                       R11 R10 K7 ["uri"]
       94 SETTABLEKS                       R6 R10 K26 ["onClose"]
       96 SETTABLEKS                       R10 R9 K15 ["escapeAction"]
       98 DUPTABLE                         R10 K30 [{"MessageField"}]
       99 GETUPVAL                         R11 0
      100 GETTABLEKS                       R11 R11 K6 ["createElement"]
      102 GETUPVAL                         R12 3
      103 DUPTABLE                         R13 K36 [{"text", "label", "hint", "placeholder", "size", "width", "onChanged"}]
      104 SETTABLEKS                       R3 R13 K18 ["text"]
      106 GETTABLEKS                       R14 R2 K37 ["MessageFieldLabel"]
      108 SETTABLEKS                       R14 R13 K31 ["label"]
      110 GETTABLEKS                       R14 R2 K38 ["MessageFieldHint"]
      112 SETTABLEKS                       R14 R13 K32 ["hint"]
      114 GETTABLEKS                       R14 R2 K39 ["MessageFieldPlaceholder"]
      116 SETTABLEKS                       R14 R13 K33 ["placeholder"]
      118 GETUPVAL                         R14 4
      119 GETTABLEKS                       R14 R14 K40 ["Small"]
      121 SETTABLEKS                       R14 R13 K34 ["size"]
      123 GETIMPORT                        R14 K43 [UDim.new]
      125 LOADN                            R15 1
      126 LOADN                            R16 0
      127 CALL                             R14 2 1
      128 SETTABLEKS                       R14 R13 K11 ["width"]
      130 SETTABLEKS                       R4 R13 K35 ["onChanged"]
      132 CALL                             R11 2 1
      133 SETTABLEKS                       R11 R10 K29 ["MessageField"]
      135 CALL                             R7 3 -1
      136 RETURN                           R7 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Dialog"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Foundation"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["React"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Packages"]
       25 GETTABLEKS                       R4 R4 K9 ["StudioFoundation"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K5 [require]
       30 GETTABLEKS                       R5 R0 K10 ["Src"]
       32 GETTABLEKS                       R5 R5 K11 ["Types"]
       34 CALL                             R4 1 1
       35 GETTABLEKS                       R5 R3 K12 ["Components"]
       37 GETTABLEKS                       R5 R5 K2 ["Dialog"]
       39 GETTABLEKS                       R6 R3 K13 ["Util"]
       41 GETTABLEKS                       R6 R6 K14 ["StudioUri"]
       43 GETTABLEKS                       R7 R1 K15 ["Enums"]
       45 GETTABLEKS                       R7 R7 K16 ["InputSize"]
       47 GETTABLEKS                       R8 R1 K17 ["TextInput"]
       49 DUPCLOSURE                       R9 K18 [PROTO_2]
       50 CAPTURE                          VAL R2
       51 CAPTURE                          VAL R5
       52 CAPTURE                          VAL R6
       53 CAPTURE                          VAL R8
       54 CAPTURE                          VAL R7
       55 GETIMPORT                        R10 K21 [table.freeze]
       57 DUPTABLE                         R11 K24 [{"uri", "component"}]
       58 GETTABLEKS                       R12 R6 K25 ["fromWidget"]
       60 LOADK                            R13 K26 ["CreatorConfig"]
       61 LOADK                            R14 K27 ["PublishDialog"]
       62 CALL                             R12 2 1
       63 SETTABLEKS                       R12 R11 K22 ["uri"]
       65 GETTABLEKS                       R12 R2 K28 ["memo"]
       67 MOVE                             R13 R9
       68 CALL                             R12 1 1
       69 SETTABLEKS                       R12 R11 K23 ["component"]
       71 CALL                             R10 1 -1
       72 RETURN                           R10 -1
