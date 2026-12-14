PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["props"]
        3 GETTABLEKS                       R0 R0 K1 ["onCancel"]
        5 CALL                             R0 0 0
        6 RETURN                           R0 0

PROTO_1:
        0 NEWCLOSURE                       R1 P0
        1 CAPTURE                          VAL R0
        2 SETTABLEKS                       R1 R0 K0 ["onClose"]
        4 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["props"]
        3 GETTABLEKS                       R0 R0 K1 ["onConfirm"]
        5 CALL                             R0 0 0
        6 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["props"]
        3 GETTABLEKS                       R0 R0 K1 ["onCancel"]
        5 CALL                             R0 0 0
        6 RETURN                           R0 0

PROTO_4:
        0 JUMPIFNOTEQKS                    R0 K0 ["Export"] ; [+8]
        2 GETUPVAL                         R1 0
        3 GETTABLEKS                       R1 R1 K1 ["props"]
        5 GETTABLEKS                       R1 R1 K2 ["onConfirm"]
        7 CALL                             R1 0 0
        8 RETURN                           R0 0
        9 GETUPVAL                         R1 0
       10 GETTABLEKS                       R1 R1 K1 ["props"]
       12 GETTABLEKS                       R1 R1 K3 ["onCancel"]
       14 CALL                             R1 0 0
       15 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOT                        R1 ; [+75]
        2 GETUPVAL                         R1 1
        3 GETTABLEKS                       R1 R1 K0 ["createElement"]
        5 GETUPVAL                         R2 2
        6 DUPTABLE                         R3 K13 [{["uri"], ["type"] = "Default", ["title"] = , ["windowTitle"], ["modal"] = False, ["resizable"] = False, ["primaryAction"], ["secondaryAction"], ["escapeAction"]}]
        7 GETUPVAL                         R4 3
        8 SETTABLEKS                       R4 R3 K1 ["uri"]
       10 GETTABLEKS                       R4 R0 K14 ["props"]
       12 GETTABLEKS                       R4 R4 K15 ["Localization"]
       14 LOADK                            R6 K16 ["DialogTitle"]
       15 LOADK                            R7 K17 ["ExportNonAccessory"]
       16 NAMECALL                         R4 R4 K18 ["getText"]
       18 CALL                             R4 3 1
       19 SETTABLEKS                       R4 R3 K6 ["windowTitle"]
       21 DUPTABLE                         R4 K21 [{"uri", "text", "onActivated"}]
       22 GETUPVAL                         R5 4
       23 SETTABLEKS                       R5 R4 K1 ["uri"]
       25 GETTABLEKS                       R5 R0 K14 ["props"]
       27 GETTABLEKS                       R5 R5 K15 ["Localization"]
       29 LOADK                            R7 K22 ["Dialog"]
       30 LOADK                            R8 K23 ["Export"]
       31 NAMECALL                         R5 R5 K18 ["getText"]
       33 CALL                             R5 3 1
       34 SETTABLEKS                       R5 R4 K19 ["text"]
       36 NEWCLOSURE                       R5 P0
       37 CAPTURE                          VAL R0
       38 SETTABLEKS                       R5 R4 K20 ["onActivated"]
       40 SETTABLEKS                       R4 R3 K10 ["primaryAction"]
       42 DUPTABLE                         R4 K21 [{"uri", "text", "onActivated"}]
       43 GETUPVAL                         R5 5
       44 SETTABLEKS                       R5 R4 K1 ["uri"]
       46 GETTABLEKS                       R5 R0 K14 ["props"]
       48 GETTABLEKS                       R5 R5 K15 ["Localization"]
       50 LOADK                            R7 K22 ["Dialog"]
       51 LOADK                            R8 K24 ["Cancel"]
       52 NAMECALL                         R5 R5 K18 ["getText"]
       54 CALL                             R5 3 1
       55 SETTABLEKS                       R5 R4 K19 ["text"]
       57 NEWCLOSURE                       R5 P1
       58 CAPTURE                          VAL R0
       59 SETTABLEKS                       R5 R4 K20 ["onActivated"]
       61 SETTABLEKS                       R4 R3 K11 ["secondaryAction"]
       63 DUPTABLE                         R4 K26 [{"uri", "onClose"}]
       64 GETUPVAL                         R5 6
       65 SETTABLEKS                       R5 R4 K1 ["uri"]
       67 GETTABLEKS                       R5 R0 K14 ["props"]
       69 GETTABLEKS                       R5 R5 K27 ["onCancel"]
       71 SETTABLEKS                       R5 R4 K25 ["onClose"]
       73 SETTABLEKS                       R4 R3 K12 ["escapeAction"]
       75 CALL                             R1 2 -1
       76 RETURN                           R1 -1
       77 GETUPVAL                         R1 1
       78 GETTABLEKS                       R1 R1 K0 ["createElement"]
       80 GETUPVAL                         R2 7
       81 DUPTABLE                         R3 K34 [{["Title"], ["Buttons"], ["Resizable"] = False, ["MinContentSize"], ["OnButtonPressed"], ["OnClose"]}]
       82 GETTABLEKS                       R4 R0 K14 ["props"]
       84 GETTABLEKS                       R4 R4 K15 ["Localization"]
       86 LOADK                            R6 K16 ["DialogTitle"]
       87 LOADK                            R7 K17 ["ExportNonAccessory"]
       88 NAMECALL                         R4 R4 K18 ["getText"]
       90 CALL                             R4 3 1
       91 SETTABLEKS                       R4 R3 K28 ["Title"]
       93 NEWTABLE                         R4 0 2
       95 DUPTABLE                         R5 K39 [{["Key"] = "Export", ["Text"], ["Style"] = "RoundPrimary"}]
       96 GETTABLEKS                       R6 R0 K14 ["props"]
       98 GETTABLEKS                       R6 R6 K15 ["Localization"]
      100 LOADK                            R8 K22 ["Dialog"]
      101 LOADK                            R9 K23 ["Export"]
      102 NAMECALL                         R6 R6 K18 ["getText"]
      104 CALL                             R6 3 1
      105 SETTABLEKS                       R6 R5 K36 ["Text"]
      107 DUPTABLE                         R6 K41 [{["Key"] = "Cancel", ["Text"], ["Style"] = "Round"}]
      108 GETTABLEKS                       R7 R0 K14 ["props"]
      110 GETTABLEKS                       R7 R7 K15 ["Localization"]
      112 LOADK                            R9 K22 ["Dialog"]
      113 LOADK                            R10 K24 ["Cancel"]
      114 NAMECALL                         R7 R7 K18 ["getText"]
      116 CALL                             R7 3 1
      117 SETTABLEKS                       R7 R6 K36 ["Text"]
      119 SETLIST                          R4 R5 2 [1]
      121 SETTABLEKS                       R4 R3 K29 ["Buttons"]
      123 GETIMPORT                        R4 K44 [Vector2.new]
      125 LOADN                            R5 0
      126 LOADN                            R6 0
      127 CALL                             R4 2 1
      128 SETTABLEKS                       R4 R3 K31 ["MinContentSize"]
      130 NEWCLOSURE                       R4 P2
      131 CAPTURE                          VAL R0
      132 SETTABLEKS                       R4 R3 K32 ["OnButtonPressed"]
      134 GETTABLEKS                       R4 R0 K14 ["props"]
      136 GETTABLEKS                       R4 R4 K27 ["onCancel"]
      138 SETTABLEKS                       R4 R3 K33 ["OnClose"]
      140 CALL                             R1 2 -1
      141 RETURN                           R1 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETIMPORT                        R1 K4 [require]
       11 GETTABLEKS                       R2 R0 K5 ["Packages"]
       13 GETTABLEKS                       R2 R2 K6 ["Roact"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K4 [require]
       18 GETTABLEKS                       R3 R0 K5 ["Packages"]
       20 GETTABLEKS                       R3 R3 K7 ["Framework"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K4 [require]
       25 GETTABLEKS                       R4 R0 K5 ["Packages"]
       27 GETTABLEKS                       R4 R4 K8 ["StudioFoundation"]
       29 CALL                             R3 1 1
       30 GETTABLEKS                       R4 R2 K9 ["UI"]
       32 GETTABLEKS                       R5 R4 K10 ["StyledDialog"]
       34 GETTABLEKS                       R6 R3 K11 ["Components"]
       36 GETTABLEKS                       R6 R6 K12 ["Dialog"]
       38 GETTABLEKS                       R7 R3 K13 ["Util"]
       40 GETTABLEKS                       R7 R7 K14 ["StudioUri"]
       42 GETTABLEKS                       R8 R2 K15 ["ContextServices"]
       44 GETTABLEKS                       R9 R8 K16 ["withContext"]
       46 GETTABLEKS                       R10 R8 K17 ["Plugin"]
       48 GETTABLEKS                       R11 R8 K18 ["Localization"]
       50 GETIMPORT                        R12 K4 [require]
       52 GETTABLEKS                       R13 R0 K19 ["Src"]
       54 GETTABLEKS                       R13 R13 K20 ["Flags"]
       56 GETTABLEKS                       R13 R13 K21 ["getFFlagInternalAvatarToolsMigrateStyledDialog"]
       58 CALL                             R12 1 1
       59 CALL                             R12 0 1
       60 GETTABLEKS                       R13 R7 K22 ["fromWidget"]
       62 LOADK                            R14 K23 ["InternalAvatarTools"]
       63 LOADK                            R15 K24 ["PromptExportNonAccessory"]
       64 CALL                             R13 2 1
       65 GETTABLEKS                       R14 R7 K25 ["child"]
       67 MOVE                             R15 R13
       68 LOADK                            R16 K26 ["Export"]
       69 CALL                             R14 2 1
       70 GETTABLEKS                       R15 R7 K25 ["child"]
       72 MOVE                             R16 R13
       73 LOADK                            R17 K27 ["Cancel"]
       74 CALL                             R15 2 1
       75 GETTABLEKS                       R16 R7 K25 ["child"]
       77 MOVE                             R17 R13
       78 LOADK                            R18 K28 ["Escape"]
       79 CALL                             R16 2 1
       80 GETTABLEKS                       R17 R1 K29 ["PureComponent"]
       82 LOADK                            R19 K24 ["PromptExportNonAccessory"]
       83 NAMECALL                         R17 R17 K30 ["extend"]
       85 CALL                             R17 2 1
       86 DUPCLOSURE                       R18 K31 [PROTO_1]
       87 SETTABLEKS                       R18 R17 K32 ["init"]
       89 DUPCLOSURE                       R18 K33 [PROTO_5]
       90 CAPTURE                          VAL R12
       91 CAPTURE                          VAL R1
       92 CAPTURE                          VAL R6
       93 CAPTURE                          VAL R13
       94 CAPTURE                          VAL R14
       95 CAPTURE                          VAL R15
       96 CAPTURE                          VAL R16
       97 CAPTURE                          VAL R5
       98 SETTABLEKS                       R18 R17 K34 ["render"]
      100 MOVE                             R18 R9
      101 DUPTABLE                         R19 K35 [{"Plugin", "Localization"}]
      102 SETTABLEKS                       R10 R19 K17 ["Plugin"]
      104 SETTABLEKS                       R11 R19 K18 ["Localization"]
      106 CALL                             R18 1 1
      107 MOVE                             R19 R17
      108 CALL                             R18 1 1
      109 MOVE                             R17 R18
      110 RETURN                           R17 1
