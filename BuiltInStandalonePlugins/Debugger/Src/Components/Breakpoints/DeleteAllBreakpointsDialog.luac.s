PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["DeleteAllBreakpoints"]
        3 CALL                             R0 0 0
        4 GETUPVAL                         R0 0
        5 GETTABLEKS                       R0 R0 K1 ["CloseDialog"]
        7 CALL                             R0 0 0
        8 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["CloseDialog"]
        3 CALL                             R0 0 0
        4 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["CloseDialog"]
        3 CALL                             R0 0 0
        4 RETURN                           R0 0

PROTO_3:
        0 JUMPIFNOTEQKS                    R0 K0 ["Yes"] ; [+5]
        2 GETUPVAL                         R1 0
        3 GETTABLEKS                       R1 R1 K1 ["DeleteAllBreakpoints"]
        5 CALL                             R1 0 0
        6 GETUPVAL                         R1 0
        7 GETTABLEKS                       R1 R1 K2 ["CloseDialog"]
        9 CALL                             R1 0 0
       10 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["CloseDialog"]
        3 CALL                             R0 0 0
        4 RETURN                           R0 0

PROTO_5:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Localization"]
        4 GETUPVAL                         R3 0
        5 JUMPIFNOT                        R3 ; [+73]
        6 GETTABLEKS                       R3 R1 K2 ["Enabled"]
        8 JUMPIF                           R3 ; [+2]
        9 LOADNIL                          R3
       10 RETURN                           R3 1
       11 GETUPVAL                         R3 1
       12 GETTABLEKS                       R3 R3 K3 ["createElement"]
       14 GETUPVAL                         R4 2
       15 DUPTABLE                         R5 K18 [{["uri"], ["type"] = "Default", ["title"] = , ["windowTitle"], ["description"], ["modal"] = True, ["width"] = 300, ["primaryAction"], ["secondaryAction"], ["escapeAction"]}]
       16 GETUPVAL                         R6 3
       17 SETTABLEKS                       R6 R5 K4 ["uri"]
       19 LOADK                            R8 K19 ["BreakpointsWindow"]
       20 LOADK                            R9 K20 ["DeleteAll"]
       21 NAMECALL                         R6 R2 K21 ["getText"]
       23 CALL                             R6 3 1
       24 SETTABLEKS                       R6 R5 K9 ["windowTitle"]
       26 LOADK                            R8 K19 ["BreakpointsWindow"]
       27 LOADK                            R9 K22 ["DeleteAllPopupText"]
       28 NAMECALL                         R6 R2 K21 ["getText"]
       30 CALL                             R6 3 1
       31 SETTABLEKS                       R6 R5 K10 ["description"]
       33 DUPTABLE                         R6 K25 [{"uri", "text", "onActivated"}]
       34 GETUPVAL                         R7 4
       35 SETTABLEKS                       R7 R6 K4 ["uri"]
       37 LOADK                            R9 K19 ["BreakpointsWindow"]
       38 LOADK                            R10 K26 ["DeleteAllPopupYes"]
       39 NAMECALL                         R7 R2 K21 ["getText"]
       41 CALL                             R7 3 1
       42 SETTABLEKS                       R7 R6 K23 ["text"]
       44 NEWCLOSURE                       R7 P0
       45 CAPTURE                          VAL R1
       46 SETTABLEKS                       R7 R6 K24 ["onActivated"]
       48 SETTABLEKS                       R6 R5 K15 ["primaryAction"]
       50 DUPTABLE                         R6 K25 [{"uri", "text", "onActivated"}]
       51 GETUPVAL                         R7 5
       52 SETTABLEKS                       R7 R6 K4 ["uri"]
       54 LOADK                            R9 K19 ["BreakpointsWindow"]
       55 LOADK                            R10 K27 ["DeleteAllPopupNo"]
       56 NAMECALL                         R7 R2 K21 ["getText"]
       58 CALL                             R7 3 1
       59 SETTABLEKS                       R7 R6 K23 ["text"]
       61 NEWCLOSURE                       R7 P1
       62 CAPTURE                          VAL R1
       63 SETTABLEKS                       R7 R6 K24 ["onActivated"]
       65 SETTABLEKS                       R6 R5 K16 ["secondaryAction"]
       67 DUPTABLE                         R6 K29 [{"uri", "onClose"}]
       68 GETUPVAL                         R7 6
       69 SETTABLEKS                       R7 R6 K4 ["uri"]
       71 NEWCLOSURE                       R7 P2
       72 CAPTURE                          VAL R1
       73 SETTABLEKS                       R7 R6 K28 ["onClose"]
       75 SETTABLEKS                       R6 R5 K17 ["escapeAction"]
       77 CALL                             R3 2 -1
       78 RETURN                           R3 -1
       79 GETUPVAL                         R3 1
       80 GETTABLEKS                       R3 R3 K3 ["createElement"]
       82 GETUPVAL                         R4 7
       83 DUPTABLE                         R5 K38 [{["Style"] = "AcceptCancel", ["Enabled"], ["Modal"] = True, ["Title"], ["MinContentSize"], ["Buttons"], ["OnButtonPressed"], ["OnClose"]}]
       84 GETTABLEKS                       R6 R1 K2 ["Enabled"]
       86 SETTABLEKS                       R6 R5 K2 ["Enabled"]
       88 LOADK                            R8 K19 ["BreakpointsWindow"]
       89 LOADK                            R9 K20 ["DeleteAll"]
       90 NAMECALL                         R6 R2 K21 ["getText"]
       92 CALL                             R6 3 1
       93 SETTABLEKS                       R6 R5 K33 ["Title"]
       95 GETIMPORT                        R6 K41 [Vector2.new]
       97 LOADN                            R7 300
       98 LOADN                            R8 100
       99 CALL                             R6 2 1
      100 SETTABLEKS                       R6 R5 K34 ["MinContentSize"]
      102 NEWTABLE                         R6 0 2
      104 DUPTABLE                         R7 K45 [{["Key"] = "Yes", ["Text"]}]
      105 LOADK                            R10 K19 ["BreakpointsWindow"]
      106 LOADK                            R11 K26 ["DeleteAllPopupYes"]
      107 NAMECALL                         R8 R2 K21 ["getText"]
      109 CALL                             R8 3 1
      110 SETTABLEKS                       R8 R7 K44 ["Text"]
      112 DUPTABLE                         R8 K47 [{["Key"] = "No", ["Text"]}]
      113 LOADK                            R11 K19 ["BreakpointsWindow"]
      114 LOADK                            R12 K27 ["DeleteAllPopupNo"]
      115 NAMECALL                         R9 R2 K21 ["getText"]
      117 CALL                             R9 3 1
      118 SETTABLEKS                       R9 R8 K44 ["Text"]
      120 SETLIST                          R6 R7 2 [1]
      122 SETTABLEKS                       R6 R5 K35 ["Buttons"]
      124 NEWCLOSURE                       R6 P3
      125 CAPTURE                          VAL R1
      126 SETTABLEKS                       R6 R5 K36 ["OnButtonPressed"]
      128 NEWCLOSURE                       R6 P4
      129 CAPTURE                          VAL R1
      130 SETTABLEKS                       R6 R5 K37 ["OnClose"]
      132 DUPTABLE                         R6 K49 [{"Contents"}]
      133 GETUPVAL                         R7 1
      134 GETTABLEKS                       R7 R7 K3 ["createElement"]
      136 GETUPVAL                         R8 8
      137 DUPTABLE                         R9 K57 [{["BackgroundTransparency"] = 1, ["TextSize"] = 20, ["Text"], ["TextColor3"], ["Size"], ["Position"]}]
      138 LOADK                            R12 K19 ["BreakpointsWindow"]
      139 LOADK                            R13 K22 ["DeleteAllPopupText"]
      140 NAMECALL                         R10 R2 K21 ["getText"]
      142 CALL                             R10 3 1
      143 SETTABLEKS                       R10 R9 K44 ["Text"]
      145 GETIMPORT                        R10 K59 [Color3.new]
      147 LOADN                            R11 1
      148 LOADN                            R12 1
      149 LOADN                            R13 1
      150 CALL                             R10 3 1
      151 SETTABLEKS                       R10 R9 K54 ["TextColor3"]
      153 GETIMPORT                        R10 K62 [UDim2.fromScale]
      155 LOADN                            R11 1
      156 LOADN                            R12 1
      157 CALL                             R10 2 1
      158 SETTABLEKS                       R10 R9 K55 ["Size"]
      160 GETIMPORT                        R10 K62 [UDim2.fromScale]
      162 LOADN                            R11 0
      163 LOADN                            R12 0
      164 CALL                             R10 2 1
      165 SETTABLEKS                       R10 R9 K56 ["Position"]
      167 CALL                             R7 2 1
      168 SETTABLEKS                       R7 R6 K48 ["Contents"]
      170 CALL                             R3 3 -1
      171 RETURN                           R3 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETIMPORT                        R1 K1 [script]
       11 GETTABLEKS                       R1 R1 K2 ["Parent"]
       13 GETTABLEKS                       R1 R1 K2 ["Parent"]
       15 GETTABLEKS                       R1 R1 K2 ["Parent"]
       17 GETTABLEKS                       R1 R1 K2 ["Parent"]
       19 GETIMPORT                        R2 K4 [require]
       21 GETTABLEKS                       R3 R1 K5 ["Packages"]
       23 GETTABLEKS                       R3 R3 K6 ["Roact"]
       25 CALL                             R2 1 1
       26 GETIMPORT                        R3 K4 [require]
       28 GETTABLEKS                       R4 R1 K5 ["Packages"]
       30 GETTABLEKS                       R4 R4 K7 ["Framework"]
       32 CALL                             R3 1 1
       33 GETIMPORT                        R4 K4 [require]
       35 GETTABLEKS                       R5 R1 K5 ["Packages"]
       37 GETTABLEKS                       R5 R5 K8 ["StudioFoundation"]
       39 CALL                             R4 1 1
       40 GETTABLEKS                       R5 R3 K9 ["UI"]
       42 GETTABLEKS                       R6 R5 K10 ["TextLabel"]
       44 GETTABLEKS                       R7 R5 K11 ["StyledDialog"]
       46 GETTABLEKS                       R8 R4 K12 ["Components"]
       48 GETTABLEKS                       R8 R8 K13 ["Dialog"]
       50 GETTABLEKS                       R9 R4 K14 ["Util"]
       52 GETTABLEKS                       R9 R9 K15 ["StudioUri"]
       54 GETTABLEKS                       R10 R3 K16 ["ContextServices"]
       56 GETTABLEKS                       R11 R10 K17 ["Localization"]
       58 GETIMPORT                        R12 K4 [require]
       60 GETTABLEKS                       R13 R0 K18 ["Flags"]
       62 GETTABLEKS                       R13 R13 K19 ["getFFlagStudioDebuggerMigrateStyledDialog"]
       64 CALL                             R12 1 1
       65 CALL                             R12 0 1
       66 GETTABLEKS                       R13 R9 K20 ["fromWidget"]
       68 LOADK                            R14 K21 ["Debugger"]
       69 LOADK                            R15 K22 ["DeleteAllBreakpointsDialog"]
       70 CALL                             R13 2 1
       71 GETTABLEKS                       R14 R9 K23 ["child"]
       73 MOVE                             R15 R13
       74 LOADK                            R16 K24 ["Yes"]
       75 CALL                             R14 2 1
       76 GETTABLEKS                       R15 R9 K23 ["child"]
       78 MOVE                             R16 R13
       79 LOADK                            R17 K25 ["No"]
       80 CALL                             R15 2 1
       81 GETTABLEKS                       R16 R9 K23 ["child"]
       83 MOVE                             R17 R13
       84 LOADK                            R18 K26 ["Escape"]
       85 CALL                             R16 2 1
       86 GETTABLEKS                       R17 R2 K27 ["PureComponent"]
       88 LOADK                            R19 K22 ["DeleteAllBreakpointsDialog"]
       89 NAMECALL                         R17 R17 K28 ["extend"]
       91 CALL                             R17 2 1
       92 DUPCLOSURE                       R18 K29 [PROTO_5]
       93 CAPTURE                          VAL R12
       94 CAPTURE                          VAL R2
       95 CAPTURE                          VAL R8
       96 CAPTURE                          VAL R13
       97 CAPTURE                          VAL R14
       98 CAPTURE                          VAL R15
       99 CAPTURE                          VAL R16
      100 CAPTURE                          VAL R7
      101 CAPTURE                          VAL R6
      102 SETTABLEKS                       R18 R17 K30 ["render"]
      104 GETTABLEKS                       R18 R10 K31 ["withContext"]
      106 DUPTABLE                         R19 K32 [{"Localization"}]
      107 SETTABLEKS                       R11 R19 K17 ["Localization"]
      109 CALL                             R18 1 1
      110 MOVE                             R19 R17
      111 CALL                             R18 1 1
      112 MOVE                             R17 R18
      113 RETURN                           R17 1
