PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["OnClose"]
        3 CALL                             R0 0 0
        4 RETURN                           R0 0

PROTO_1:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Stylizer"]
        4 GETTABLEKS                       R2 R2 K2 ["CannotConfigureSelectionDialog"]
        6 GETTABLEKS                       R3 R1 K3 ["Localization"]
        8 GETUPVAL                         R4 0
        9 GETTABLEKS                       R4 R4 K4 ["createElement"]
       11 GETUPVAL                         R5 1
       12 DUPTABLE                         R6 K8 [{["Style"] = "Box", ["Layout"]}]
       13 GETIMPORT                        R7 K12 [Enum.FillDirection.Vertical]
       15 SETTABLEKS                       R7 R6 K7 ["Layout"]
       17 DUPTABLE                         R7 K14 [{"TextLabel"}]
       18 GETUPVAL                         R8 0
       19 GETTABLEKS                       R8 R8 K4 ["createElement"]
       21 GETUPVAL                         R9 2
       22 DUPTABLE                         R10 K24 [{["LayoutOrder"] = 1, ["TextWrapped"] = True, ["RichText"] = True, ["TextXAlignment"], ["TextYAlignment"], ["AutomaticSize"], ["Text"]}]
       23 GETIMPORT                        R11 K26 [Enum.TextXAlignment.Left]
       25 SETTABLEKS                       R11 R10 K20 ["TextXAlignment"]
       27 GETIMPORT                        R11 K28 [Enum.TextYAlignment.Top]
       29 SETTABLEKS                       R11 R10 K21 ["TextYAlignment"]
       31 GETIMPORT                        R11 K30 [Enum.AutomaticSize.XY]
       33 SETTABLEKS                       R11 R10 K22 ["AutomaticSize"]
       35 LOADK                            R13 K2 ["CannotConfigureSelectionDialog"]
       36 LOADK                            R14 K31 ["WarningMessage"]
       37 NEWTABLE                         R15 0 1
       39 LOADK                            R16 K32 ["<b>%*</b>"]
       40 GETUPVAL                         R18 3
       41 GETTABLEKS                       R18 R18 K33 ["CursorGroupName"]
       43 NAMECALL                         R16 R16 K34 ["format"]
       45 CALL                             R16 2 1
       46 SETLIST                          R15 R16 1 [1]
       48 NAMECALL                         R11 R3 K35 ["getText"]
       50 CALL                             R11 4 1
       51 SETTABLEKS                       R11 R10 K23 ["Text"]
       53 CALL                             R8 2 1
       54 SETTABLEKS                       R8 R7 K13 ["TextLabel"]
       56 CALL                             R4 3 1
       57 GETUPVAL                         R5 4
       58 JUMPIFNOT                        R5 ; [+90]
       59 GETTABLEKS                       R5 R0 K36 ["state"]
       61 GETTABLEKS                       R5 R5 K37 ["userRequestedDialogNeverShow"]
       63 JUMPIF                           R5 ; [+3]
       64 GETTABLEKS                       R5 R1 K38 ["Enabled"]
       66 JUMPIF                           R5 ; [+2]
       67 LOADNIL                          R5
       68 RETURN                           R5 1
       69 GETUPVAL                         R5 0
       70 GETTABLEKS                       R5 R5 K4 ["createElement"]
       72 GETUPVAL                         R6 5
       73 DUPTABLE                         R7 K50 [{["uri"], ["type"] = "Default", ["title"] = , ["windowTitle"], ["modal"] = False, ["width"], ["primaryAction"], ["escapeAction"]}]
       74 GETUPVAL                         R8 6
       75 SETTABLEKS                       R8 R7 K39 ["uri"]
       77 LOADK                            R10 K2 ["CannotConfigureSelectionDialog"]
       78 LOADK                            R11 K51 ["DialogWindowTitle"]
       79 NEWTABLE                         R12 0 1
       81 GETUPVAL                         R13 3
       82 GETTABLEKS                       R13 R13 K33 ["CursorGroupName"]
       84 SETLIST                          R12 R13 1 [1]
       86 NAMECALL                         R8 R3 K35 ["getText"]
       88 CALL                             R8 4 1
       89 SETTABLEKS                       R8 R7 K44 ["windowTitle"]
       91 GETTABLEKS                       R9 R2 K53 ["DialogMinimumSize"]
       93 GETTABLEKS                       R9 R9 K54 ["X"]
       95 ADDK                             R8 R9 K52 [40]
       96 SETTABLEKS                       R8 R7 K47 ["width"]
       98 DUPTABLE                         R8 K57 [{"uri", "text", "onActivated"}]
       99 GETUPVAL                         R9 7
      100 SETTABLEKS                       R9 R8 K39 ["uri"]
      102 LOADK                            R11 K58 ["RenameWarningDialog"]
      103 LOADK                            R12 K59 ["Ok"]
      104 NAMECALL                         R9 R3 K35 ["getText"]
      106 CALL                             R9 3 1
      107 SETTABLEKS                       R9 R8 K55 ["text"]
      109 NEWCLOSURE                       R9 P0
      110 CAPTURE                          VAL R1
      111 SETTABLEKS                       R9 R8 K56 ["onActivated"]
      113 SETTABLEKS                       R8 R7 K48 ["primaryAction"]
      115 DUPTABLE                         R8 K61 [{"uri", "onClose"}]
      116 GETUPVAL                         R9 8
      117 SETTABLEKS                       R9 R8 K39 ["uri"]
      119 GETTABLEKS                       R9 R1 K62 ["OnClose"]
      121 SETTABLEKS                       R9 R8 K60 ["onClose"]
      123 SETTABLEKS                       R8 R7 K49 ["escapeAction"]
      125 DUPTABLE                         R8 K64 [{"Contents"}]
      126 GETUPVAL                         R9 0
      127 GETTABLEKS                       R9 R9 K4 ["createElement"]
      129 LOADK                            R10 K65 ["Frame"]
      130 DUPTABLE                         R11 K68 [{["BackgroundTransparency"] = 1, ["Size"]}]
      131 GETIMPORT                        R12 K71 [UDim2.new]
      133 LOADN                            R13 1
      134 LOADN                            R14 0
      135 LOADN                            R15 0
      136 GETTABLEKS                       R16 R2 K53 ["DialogMinimumSize"]
      138 GETTABLEKS                       R16 R16 K72 ["Y"]
      140 CALL                             R12 4 1
      141 SETTABLEKS                       R12 R11 K67 ["Size"]
      143 MOVE                             R12 R4
      144 CALL                             R9 3 1
      145 SETTABLEKS                       R9 R8 K63 ["Contents"]
      147 CALL                             R5 3 -1
      148 RETURN                           R5 -1
      149 GETUPVAL                         R5 0
      150 GETTABLEKS                       R5 R5 K4 ["createElement"]
      152 GETUPVAL                         R6 9
      153 DUPTABLE                         R7 K78 [{["Style"] = "Alert", ["Enabled"], ["Title"], ["MinContentSize"], ["Buttons"], ["OnButtonPressed"], ["OnClose"]}]
      154 GETTABLEKS                       R9 R0 K36 ["state"]
      156 GETTABLEKS                       R9 R9 K37 ["userRequestedDialogNeverShow"]
      158 NOT                              R8 R9
      159 JUMPIFNOT                        R8 ; [+2]
      160 GETTABLEKS                       R8 R1 K38 ["Enabled"]
      162 SETTABLEKS                       R8 R7 K38 ["Enabled"]
      164 LOADK                            R10 K2 ["CannotConfigureSelectionDialog"]
      165 LOADK                            R11 K51 ["DialogWindowTitle"]
      166 NEWTABLE                         R12 0 1
      168 GETUPVAL                         R13 3
      169 GETTABLEKS                       R13 R13 K33 ["CursorGroupName"]
      171 SETLIST                          R12 R13 1 [1]
      173 NAMECALL                         R8 R3 K35 ["getText"]
      175 CALL                             R8 4 1
      176 SETTABLEKS                       R8 R7 K74 ["Title"]
      178 GETTABLEKS                       R8 R2 K53 ["DialogMinimumSize"]
      180 SETTABLEKS                       R8 R7 K75 ["MinContentSize"]
      182 NEWTABLE                         R8 0 1
      184 DUPTABLE                         R9 K81 [{["Key"] = "ok", ["Text"]}]
      185 LOADK                            R12 K58 ["RenameWarningDialog"]
      186 LOADK                            R13 K59 ["Ok"]
      187 NAMECALL                         R10 R3 K35 ["getText"]
      189 CALL                             R10 3 1
      190 SETTABLEKS                       R10 R9 K23 ["Text"]
      192 SETLIST                          R8 R9 1 [1]
      194 SETTABLEKS                       R8 R7 K76 ["Buttons"]
      196 GETTABLEKS                       R8 R1 K62 ["OnClose"]
      198 SETTABLEKS                       R8 R7 K77 ["OnButtonPressed"]
      200 GETTABLEKS                       R8 R1 K62 ["OnClose"]
      202 SETTABLEKS                       R8 R7 K62 ["OnClose"]
      204 DUPTABLE                         R8 K64 [{"Contents"}]
      205 SETTABLEKS                       R4 R8 K63 ["Contents"]
      207 CALL                             R5 3 -1
      208 RETURN                           R5 -1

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
       30 GETTABLEKS                       R4 R2 K9 ["ContextServices"]
       32 GETIMPORT                        R5 K4 [require]
       34 GETIMPORT                        R6 K1 [script]
       36 GETTABLEKS                       R6 R6 K2 ["Parent"]
       38 GETTABLEKS                       R6 R6 K2 ["Parent"]
       40 GETTABLEKS                       R6 R6 K10 ["Constants"]
       42 CALL                             R5 1 1
       43 GETTABLEKS                       R6 R2 K11 ["UI"]
       45 GETTABLEKS                       R7 R6 K12 ["Pane"]
       47 GETTABLEKS                       R8 R6 K13 ["StyledDialog"]
       49 GETTABLEKS                       R9 R6 K14 ["TextLabel"]
       51 GETTABLEKS                       R10 R3 K15 ["Components"]
       53 GETTABLEKS                       R10 R10 K16 ["Dialog"]
       55 GETTABLEKS                       R11 R3 K17 ["Util"]
       57 GETTABLEKS                       R11 R11 K18 ["StudioUri"]
       59 GETIMPORT                        R12 K4 [require]
       61 GETIMPORT                        R13 K1 [script]
       63 GETTABLEKS                       R13 R13 K2 ["Parent"]
       65 GETTABLEKS                       R13 R13 K2 ["Parent"]
       67 GETTABLEKS                       R13 R13 K19 ["Flags"]
       69 GETTABLEKS                       R13 R13 K20 ["getFFlagCollisionGroupsEditorMigrateStyledDialog"]
       71 CALL                             R12 1 1
       72 CALL                             R12 0 1
       73 GETTABLEKS                       R13 R11 K21 ["fromWidget"]
       75 LOADK                            R14 K22 ["CollisionGroupsEditor"]
       76 LOADK                            R15 K23 ["CannotConfigureSelection"]
       77 CALL                             R13 2 1
       78 GETTABLEKS                       R14 R11 K24 ["child"]
       80 MOVE                             R15 R13
       81 LOADK                            R16 K25 ["ok"]
       82 CALL                             R14 2 1
       83 GETTABLEKS                       R15 R11 K24 ["child"]
       85 MOVE                             R16 R13
       86 LOADK                            R17 K26 ["Escape"]
       87 CALL                             R15 2 1
       88 GETTABLEKS                       R16 R1 K27 ["Component"]
       90 LOADK                            R18 K28 ["CannotConfigureSelectionDialog"]
       91 NAMECALL                         R16 R16 K29 ["extend"]
       93 CALL                             R16 2 1
       94 DUPCLOSURE                       R17 K30 [PROTO_1]
       95 CAPTURE                          VAL R1
       96 CAPTURE                          VAL R7
       97 CAPTURE                          VAL R9
       98 CAPTURE                          VAL R5
       99 CAPTURE                          VAL R12
      100 CAPTURE                          VAL R10
      101 CAPTURE                          VAL R13
      102 CAPTURE                          VAL R14
      103 CAPTURE                          VAL R15
      104 CAPTURE                          VAL R8
      105 SETTABLEKS                       R17 R16 K31 ["render"]
      107 GETTABLEKS                       R17 R4 K32 ["withContext"]
      109 DUPTABLE                         R18 K36 [{"Plugin", "Stylizer", "Localization"}]
      110 GETTABLEKS                       R19 R4 K33 ["Plugin"]
      112 SETTABLEKS                       R19 R18 K33 ["Plugin"]
      114 GETTABLEKS                       R19 R4 K34 ["Stylizer"]
      116 SETTABLEKS                       R19 R18 K34 ["Stylizer"]
      118 GETTABLEKS                       R19 R4 K35 ["Localization"]
      120 SETTABLEKS                       R19 R18 K35 ["Localization"]
      122 CALL                             R17 1 1
      123 MOVE                             R18 R16
      124 CALL                             R17 1 1
      125 MOVE                             R16 R17
      126 RETURN                           R16 1
