PROTO_0:
        0 GETTABLEKS                       R2 R0 K0 ["userRequestedDialogNeverShow"]
        2 NOT                              R1 R2
        3 DUPTABLE                         R2 K2 [{"neverShowCheckboxToggled"}]
        4 SETTABLEKS                       R1 R2 K1 ["neverShowCheckboxToggled"]
        6 RETURN                           R2 1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 DUPCLOSURE                       R2 K0 [PROTO_0]
        2 NAMECALL                         R0 R0 K1 ["setState"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_2:
        0 DUPTABLE                         R3 K3 [{[1] = False, ["userRequestedDialogNeverShow"] = False}]
        1 NAMECALL                         R1 R0 K4 ["setState"]
        3 CALL                             R1 2 0
        4 NEWCLOSURE                       R1 P0
        5 CAPTURE                          VAL R0
        6 SETTABLEKS                       R1 R0 K5 ["toggleDialogNeverShow"]
        8 RETURN                           R0 0

PROTO_3:
        0 DUPTABLE                         R1 K1 [{"userRequestedDialogNeverShow"}]
        1 GETTABLEKS                       R2 R0 K2 ["neverShowCheckboxToggled"]
        3 SETTABLEKS                       R2 R1 K0 ["userRequestedDialogNeverShow"]
        5 RETURN                           R1 1

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["OnClose"]
        3 CALL                             R0 0 0
        4 GETUPVAL                         R0 1
        5 LOADK                            R2 K1 ["userRequestedRenameDialogNeverShow"]
        6 GETUPVAL                         R3 2
        7 GETTABLEKS                       R3 R3 K2 ["state"]
        9 GETTABLEKS                       R3 R3 K3 ["neverShowCheckboxToggled"]
       11 NAMECALL                         R0 R0 K4 ["SetSetting"]
       13 CALL                             R0 3 0
       14 GETUPVAL                         R0 2
       15 DUPCLOSURE                       R2 K5 [PROTO_3]
       16 NAMECALL                         R0 R0 K6 ["setState"]
       18 CALL                             R0 2 0
       19 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["OnClose"]
        3 CALL                             R0 0 0
        4 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["OnClose"]
        3 CALL                             R1 0 0
        4 GETUPVAL                         R1 1
        5 LOADK                            R3 K1 ["userRequestedRenameDialogNeverShow"]
        6 GETUPVAL                         R4 2
        7 GETTABLEKS                       R4 R4 K2 ["state"]
        9 GETTABLEKS                       R4 R4 K3 ["neverShowCheckboxToggled"]
       11 NAMECALL                         R1 R1 K4 ["SetSetting"]
       13 CALL                             R1 3 0
       14 GETUPVAL                         R1 2
       15 DUPCLOSURE                       R3 K5 [PROTO_3]
       16 NAMECALL                         R1 R1 K6 ["setState"]
       18 CALL                             R1 2 0
       19 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["OnClose"]
        3 CALL                             R0 0 0
        4 RETURN                           R0 0

PROTO_8:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Stylizer"]
        4 GETTABLEKS                       R2 R2 K2 ["GroupRenameDialog"]
        6 GETTABLEKS                       R3 R1 K3 ["Localization"]
        8 GETTABLEKS                       R4 R1 K4 ["Plugin"]
       10 NAMECALL                         R4 R4 K5 ["get"]
       12 CALL                             R4 1 1
       13 NEWCLOSURE                       R5 P0
       14 CAPTURE                          VAL R1
       15 CAPTURE                          VAL R4
       16 CAPTURE                          VAL R0
       17 GETUPVAL                         R6 0
       18 GETTABLEKS                       R6 R6 K6 ["createElement"]
       20 GETUPVAL                         R7 1
       21 DUPTABLE                         R8 K12 [{["Style"] = "Box", ["Layout"], ["Padding"], ["Spacing"]}]
       22 GETIMPORT                        R9 K16 [Enum.FillDirection.Vertical]
       24 SETTABLEKS                       R9 R8 K9 ["Layout"]
       26 GETTABLEKS                       R9 R2 K10 ["Padding"]
       28 SETTABLEKS                       R9 R8 K10 ["Padding"]
       30 GETTABLEKS                       R9 R2 K11 ["Spacing"]
       32 SETTABLEKS                       R9 R8 K11 ["Spacing"]
       34 DUPTABLE                         R9 K19 [{"TextLabel", "Checkbox"}]
       35 GETUPVAL                         R10 0
       36 GETTABLEKS                       R10 R10 K6 ["createElement"]
       38 GETUPVAL                         R11 2
       39 DUPTABLE                         R12 K26 [{["LayoutOrder"] = 1, ["TextWrapped"] = True, ["Size"], ["Text"]}]
       40 GETTABLEKS                       R13 R2 K27 ["WarningTextSize"]
       42 SETTABLEKS                       R13 R12 K24 ["Size"]
       44 LOADK                            R15 K28 ["RenameWarningDialog"]
       45 LOADK                            R16 K29 ["WarningMessage"]
       46 NAMECALL                         R13 R3 K30 ["getText"]
       48 CALL                             R13 3 1
       49 SETTABLEKS                       R13 R12 K25 ["Text"]
       51 CALL                             R10 2 1
       52 SETTABLEKS                       R10 R9 K17 ["TextLabel"]
       54 GETUPVAL                         R10 0
       55 GETTABLEKS                       R10 R10 K6 ["createElement"]
       57 GETUPVAL                         R11 3
       58 DUPTABLE                         R12 K34 [{["LayoutOrder"] = 2, ["Text"], ["Checked"], ["OnClick"]}]
       59 LOADK                            R15 K28 ["RenameWarningDialog"]
       60 LOADK                            R16 K35 ["DontShowThisWarningAgain"]
       61 NAMECALL                         R13 R3 K30 ["getText"]
       63 CALL                             R13 3 1
       64 SETTABLEKS                       R13 R12 K25 ["Text"]
       66 GETTABLEKS                       R13 R0 K36 ["state"]
       68 GETTABLEKS                       R13 R13 K37 ["neverShowCheckboxToggled"]
       70 SETTABLEKS                       R13 R12 K32 ["Checked"]
       72 GETTABLEKS                       R13 R0 K38 ["toggleDialogNeverShow"]
       74 SETTABLEKS                       R13 R12 K33 ["OnClick"]
       76 CALL                             R10 2 1
       77 SETTABLEKS                       R10 R9 K18 ["Checkbox"]
       79 CALL                             R6 3 1
       80 GETUPVAL                         R7 4
       81 JUMPIFNOT                        R7 ; [+81]
       82 GETTABLEKS                       R7 R0 K36 ["state"]
       84 GETTABLEKS                       R7 R7 K39 ["userRequestedDialogNeverShow"]
       86 JUMPIF                           R7 ; [+3]
       87 GETTABLEKS                       R7 R1 K40 ["Enabled"]
       89 JUMPIF                           R7 ; [+2]
       90 LOADNIL                          R7
       91 RETURN                           R7 1
       92 GETUPVAL                         R7 0
       93 GETTABLEKS                       R7 R7 K6 ["createElement"]
       95 GETUPVAL                         R8 5
       96 DUPTABLE                         R9 K52 [{["uri"], ["type"] = "Default", ["title"] = , ["windowTitle"], ["modal"] = False, ["width"], ["primaryAction"], ["escapeAction"]}]
       97 GETUPVAL                         R10 6
       98 SETTABLEKS                       R10 R9 K41 ["uri"]
      100 LOADK                            R12 K28 ["RenameWarningDialog"]
      101 LOADK                            R13 K53 ["DialogWindowTitle"]
      102 NAMECALL                         R10 R3 K30 ["getText"]
      104 CALL                             R10 3 1
      105 SETTABLEKS                       R10 R9 K46 ["windowTitle"]
      107 GETTABLEKS                       R11 R2 K55 ["DialogMinimumSize"]
      109 GETTABLEKS                       R11 R11 K56 ["X"]
      111 ADDK                             R10 R11 K54 [40]
      112 SETTABLEKS                       R10 R9 K49 ["width"]
      114 DUPTABLE                         R10 K59 [{"uri", "text", "onActivated"}]
      115 GETUPVAL                         R11 7
      116 SETTABLEKS                       R11 R10 K41 ["uri"]
      118 LOADK                            R13 K28 ["RenameWarningDialog"]
      119 LOADK                            R14 K60 ["Ok"]
      120 NAMECALL                         R11 R3 K30 ["getText"]
      122 CALL                             R11 3 1
      123 SETTABLEKS                       R11 R10 K57 ["text"]
      125 SETTABLEKS                       R5 R10 K58 ["onActivated"]
      127 SETTABLEKS                       R10 R9 K50 ["primaryAction"]
      129 DUPTABLE                         R10 K62 [{"uri", "onClose"}]
      130 GETUPVAL                         R11 8
      131 SETTABLEKS                       R11 R10 K41 ["uri"]
      133 NEWCLOSURE                       R11 P1
      134 CAPTURE                          VAL R1
      135 SETTABLEKS                       R11 R10 K61 ["onClose"]
      137 SETTABLEKS                       R10 R9 K51 ["escapeAction"]
      139 DUPTABLE                         R10 K64 [{"Contents"}]
      140 GETUPVAL                         R11 0
      141 GETTABLEKS                       R11 R11 K6 ["createElement"]
      143 LOADK                            R12 K65 ["Frame"]
      144 DUPTABLE                         R13 K67 [{["BackgroundTransparency"] = 1, ["Size"]}]
      145 GETIMPORT                        R14 K70 [UDim2.new]
      147 LOADN                            R15 1
      148 LOADN                            R16 0
      149 LOADN                            R17 0
      150 GETTABLEKS                       R18 R2 K55 ["DialogMinimumSize"]
      152 GETTABLEKS                       R18 R18 K71 ["Y"]
      154 CALL                             R14 4 1
      155 SETTABLEKS                       R14 R13 K24 ["Size"]
      157 MOVE                             R14 R6
      158 CALL                             R11 3 1
      159 SETTABLEKS                       R11 R10 K63 ["Contents"]
      161 CALL                             R7 3 -1
      162 RETURN                           R7 -1
      163 GETUPVAL                         R7 0
      164 GETTABLEKS                       R7 R7 K6 ["createElement"]
      166 GETUPVAL                         R8 9
      167 DUPTABLE                         R9 K78 [{["Style"] = "Alert", ["Enabled"], ["Title"], ["MinContentSize"], ["Buttons"], ["OnButtonPressed"], ["OnClose"]}]
      168 GETTABLEKS                       R11 R0 K36 ["state"]
      170 GETTABLEKS                       R11 R11 K39 ["userRequestedDialogNeverShow"]
      172 NOT                              R10 R11
      173 JUMPIFNOT                        R10 ; [+2]
      174 GETTABLEKS                       R10 R1 K40 ["Enabled"]
      176 SETTABLEKS                       R10 R9 K40 ["Enabled"]
      178 LOADK                            R12 K28 ["RenameWarningDialog"]
      179 LOADK                            R13 K53 ["DialogWindowTitle"]
      180 NAMECALL                         R10 R3 K30 ["getText"]
      182 CALL                             R10 3 1
      183 SETTABLEKS                       R10 R9 K73 ["Title"]
      185 GETTABLEKS                       R10 R2 K55 ["DialogMinimumSize"]
      187 SETTABLEKS                       R10 R9 K74 ["MinContentSize"]
      189 NEWTABLE                         R10 0 1
      191 DUPTABLE                         R11 K81 [{["Key"] = "ok", ["Text"]}]
      192 LOADK                            R14 K28 ["RenameWarningDialog"]
      193 LOADK                            R15 K60 ["Ok"]
      194 NAMECALL                         R12 R3 K30 ["getText"]
      196 CALL                             R12 3 1
      197 SETTABLEKS                       R12 R11 K25 ["Text"]
      199 SETLIST                          R10 R11 1 [1]
      201 SETTABLEKS                       R10 R9 K75 ["Buttons"]
      203 NEWCLOSURE                       R10 P2
      204 CAPTURE                          VAL R1
      205 CAPTURE                          VAL R4
      206 CAPTURE                          VAL R0
      207 SETTABLEKS                       R10 R9 K76 ["OnButtonPressed"]
      209 NEWCLOSURE                       R10 P3
      210 CAPTURE                          VAL R1
      211 SETTABLEKS                       R10 R9 K77 ["OnClose"]
      213 DUPTABLE                         R10 K64 [{"Contents"}]
      214 SETTABLEKS                       R6 R10 K63 ["Contents"]
      216 CALL                             R7 3 -1
      217 RETURN                           R7 -1

PROTO_9:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R1 R1 K1 ["Plugin"]
        4 NAMECALL                         R1 R1 K2 ["get"]
        6 CALL                             R1 1 1
        7 LOADK                            R4 K3 ["userRequestedRenameDialogNeverShow"]
        8 NAMECALL                         R2 R1 K4 ["GetSetting"]
       10 CALL                             R2 2 1
       11 DUPTABLE                         R5 K6 [{"userRequestedDialogNeverShow"}]
       12 SETTABLEKS                       R2 R5 K5 ["userRequestedDialogNeverShow"]
       14 NAMECALL                         R3 R0 K7 ["setState"]
       16 CALL                             R3 2 0
       17 RETURN                           R0 0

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
       32 GETTABLEKS                       R5 R2 K10 ["UI"]
       34 GETTABLEKS                       R6 R5 K11 ["Checkbox"]
       36 GETTABLEKS                       R7 R5 K12 ["Pane"]
       38 GETTABLEKS                       R8 R5 K13 ["TextLabel"]
       40 GETTABLEKS                       R9 R5 K14 ["StyledDialog"]
       42 GETTABLEKS                       R10 R3 K15 ["Components"]
       44 GETTABLEKS                       R10 R10 K16 ["Dialog"]
       46 GETTABLEKS                       R11 R3 K17 ["Util"]
       48 GETTABLEKS                       R11 R11 K18 ["StudioUri"]
       50 GETIMPORT                        R12 K4 [require]
       52 GETIMPORT                        R13 K1 [script]
       54 GETTABLEKS                       R13 R13 K2 ["Parent"]
       56 GETTABLEKS                       R13 R13 K2 ["Parent"]
       58 GETTABLEKS                       R13 R13 K19 ["Flags"]
       60 GETTABLEKS                       R13 R13 K20 ["getFFlagCollisionGroupsEditorMigrateStyledDialog"]
       62 CALL                             R12 1 1
       63 CALL                             R12 0 1
       64 GETTABLEKS                       R13 R11 K21 ["fromWidget"]
       66 LOADK                            R14 K22 ["CollisionGroupsEditor"]
       67 LOADK                            R15 K23 ["GroupRename"]
       68 CALL                             R13 2 1
       69 GETTABLEKS                       R14 R11 K24 ["child"]
       71 MOVE                             R15 R13
       72 LOADK                            R16 K25 ["ok"]
       73 CALL                             R14 2 1
       74 GETTABLEKS                       R15 R11 K24 ["child"]
       76 MOVE                             R16 R13
       77 LOADK                            R17 K26 ["Escape"]
       78 CALL                             R15 2 1
       79 GETTABLEKS                       R16 R1 K27 ["Component"]
       81 LOADK                            R18 K28 ["GroupRenameDialog"]
       82 NAMECALL                         R16 R16 K29 ["extend"]
       84 CALL                             R16 2 1
       85 DUPCLOSURE                       R17 K30 [PROTO_2]
       86 SETTABLEKS                       R17 R16 K31 ["init"]
       88 DUPCLOSURE                       R17 K32 [PROTO_8]
       89 CAPTURE                          VAL R1
       90 CAPTURE                          VAL R7
       91 CAPTURE                          VAL R8
       92 CAPTURE                          VAL R6
       93 CAPTURE                          VAL R12
       94 CAPTURE                          VAL R10
       95 CAPTURE                          VAL R13
       96 CAPTURE                          VAL R14
       97 CAPTURE                          VAL R15
       98 CAPTURE                          VAL R9
       99 SETTABLEKS                       R17 R16 K33 ["render"]
      101 DUPCLOSURE                       R17 K34 [PROTO_9]
      102 SETTABLEKS                       R17 R16 K35 ["didMount"]
      104 GETTABLEKS                       R17 R4 K36 ["withContext"]
      106 DUPTABLE                         R18 K40 [{"Plugin", "Stylizer", "Localization"}]
      107 GETTABLEKS                       R19 R4 K37 ["Plugin"]
      109 SETTABLEKS                       R19 R18 K37 ["Plugin"]
      111 GETTABLEKS                       R19 R4 K38 ["Stylizer"]
      113 SETTABLEKS                       R19 R18 K38 ["Stylizer"]
      115 GETTABLEKS                       R19 R4 K39 ["Localization"]
      117 SETTABLEKS                       R19 R18 K39 ["Localization"]
      119 CALL                             R17 1 1
      120 MOVE                             R18 R16
      121 CALL                             R17 1 1
      122 MOVE                             R16 R17
      123 RETURN                           R16 1
