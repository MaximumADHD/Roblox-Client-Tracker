PROTO_0:
        0 GETTABLEKS                       R4 R1 K0 ["plugin"]
        2 JUMPIFNOTEQKNIL                  R4 ; [+2]
        4 LOADB                            R3 0 +1
        5 LOADB                            R3 1
        6 FASTCALL2K                       ASSERT R3 K1 ; [+4]
        8 LOADK                            R4 K1 ["BlockingDialog requires a Plugin."]
        9 GETIMPORT                        R2 K3 [assert]
       11 CALL                             R2 2 0
       12 GETUPVAL                         R2 0
       13 CALL                             R2 0 1
       14 SETTABLEKS                       R2 R0 K4 ["theme"]
       16 GETUPVAL                         R2 1
       17 GETTABLEKS                       R2 R2 K5 ["new"]
       19 DUPTABLE                         R3 K9 [{"pluginName", "stringResourceTable", "translationResourceTable"}]
       20 GETUPVAL                         R4 2
       21 GETTABLEKS                       R4 R4 K10 ["PLUGIN_NAME"]
       23 SETTABLEKS                       R4 R3 K6 ["pluginName"]
       25 GETUPVAL                         R4 3
       26 SETTABLEKS                       R4 R3 K7 ["stringResourceTable"]
       28 GETUPVAL                         R4 4
       29 SETTABLEKS                       R4 R3 K8 ["translationResourceTable"]
       31 CALL                             R2 1 1
       32 SETTABLEKS                       R2 R0 K11 ["localization"]
       34 GETUPVAL                         R3 5
       35 CALL                             R3 0 1
       36 JUMPIFNOT                        R3 ; [+3]
       37 GETTABLEKS                       R2 R1 K12 ["design"]
       39 JUMP                             ; [+1]
       40 LOADNIL                          R2
       41 SETTABLEKS                       R2 R0 K12 ["design"]
       43 RETURN                           R0 0

PROTO_1:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R0 K1 ["theme"]
        4 GETTABLEKS                       R3 R0 K2 ["localization"]
        6 GETTABLEKS                       R4 R1 K3 ["plugin"]
        8 GETTABLEKS                       R6 R1 K5 ["TitleKey"]
       10 ORK                              R5 R6 K4 ["Error"]
       11 GETUPVAL                         R6 0
       12 GETTABLEKS                       R6 R6 K6 ["Dictionary"]
       14 GETTABLEKS                       R6 R6 K7 ["join"]
       16 MOVE                             R7 R1
       17 DUPTABLE                         R8 K19 [{["Resizable"] = False, ["BorderPadding"] = 20, ["ButtonPadding"], ["ButtonHeight"], ["ButtonWidth"], ["TextSize"], ["Title"], ["OnClose"], ["OnButtonPressed"]}]
       18 GETUPVAL                         R9 1
       19 GETTABLEKS                       R9 R9 K20 ["PROMPT_BUTTON_PADDING"]
       21 SETTABLEKS                       R9 R8 K12 ["ButtonPadding"]
       23 GETUPVAL                         R9 1
       24 GETTABLEKS                       R9 R9 K21 ["PROMPT_BUTTON_SIZE"]
       26 GETTABLEKS                       R9 R9 K22 ["Y"]
       28 SETTABLEKS                       R9 R8 K13 ["ButtonHeight"]
       30 GETUPVAL                         R9 1
       31 GETTABLEKS                       R9 R9 K21 ["PROMPT_BUTTON_SIZE"]
       33 GETTABLEKS                       R9 R9 K23 ["X"]
       35 SETTABLEKS                       R9 R8 K14 ["ButtonWidth"]
       37 GETTABLEKS                       R9 R2 K24 ["__calculatedStyle"]
       39 GETTABLEKS                       R9 R9 K25 ["dialogTheme"]
       41 GETTABLEKS                       R9 R9 K26 ["textSize"]
       43 SETTABLEKS                       R9 R8 K15 ["TextSize"]
       45 LOADK                            R11 K16 ["Title"]
       46 MOVE                             R12 R5
       47 NAMECALL                         R9 R3 K27 ["getText"]
       49 CALL                             R9 3 1
       50 SETTABLEKS                       R9 R8 K16 ["Title"]
       52 GETTABLEKS                       R9 R1 K17 ["OnClose"]
       54 SETTABLEKS                       R9 R8 K17 ["OnClose"]
       56 GETTABLEKS                       R9 R1 K28 ["OnButtonClicked"]
       58 SETTABLEKS                       R9 R8 K18 ["OnButtonPressed"]
       60 CALL                             R6 2 1
       61 GETTABLEKS                       R7 R6 K29 ["Size"]
       63 JUMPIF                           R7 ; [+1]
       64 GETUPVAL                         R7 2
       65 SETTABLEKS                       R7 R6 K30 ["MinContentSize"]
       67 GETTABLEKS                       R7 R6 K31 ["Buttons"]
       69 JUMPIF                           R7 ; [+12]
       70 NEWTABLE                         R7 0 1
       72 DUPTABLE                         R8 K37 [{["Key"] = True, ["Text"], ["Style"] = "Round"}]
       73 LOADK                            R11 K38 ["Dialog"]
       74 LOADK                            R12 K39 ["Ok"]
       75 NAMECALL                         R9 R3 K27 ["getText"]
       77 CALL                             R9 3 1
       78 SETTABLEKS                       R9 R8 K34 ["Text"]
       80 SETLIST                          R7 R8 1 [1]
       82 SETTABLEKS                       R7 R6 K31 ["Buttons"]
       84 LOADNIL                          R7
       85 GETUPVAL                         R8 3
       86 CALL                             R8 0 1
       87 JUMPIFNOT                        R8 ; [+79]
       88 GETTABLEKS                       R8 R1 K40 ["DialogUri"]
       90 JUMPIF                           R8 ; [+1]
       91 GETUPVAL                         R8 4
       92 GETUPVAL                         R9 5
       93 MOVE                             R10 R8
       94 GETTABLEKS                       R11 R6 K31 ["Buttons"]
       96 GETTABLEKS                       R12 R6 K18 ["OnButtonPressed"]
       98 CALL                             R9 3 1
       99 GETUPVAL                         R10 6
      100 GETTABLEKS                       R10 R10 K41 ["createElement"]
      102 GETUPVAL                         R11 7
      103 GETUPVAL                         R12 0
      104 GETTABLEKS                       R12 R12 K6 ["Dictionary"]
      106 GETTABLEKS                       R12 R12 K7 ["join"]
      108 MOVE                             R13 R9
      109 DUPTABLE                         R14 K52 [{["uri"], ["type"] = "Default", ["title"] = , ["windowTitle"], ["modal"] = False, ["resizable"] = False, ["width"], ["escapeAction"]}]
      110 SETTABLEKS                       R8 R14 K42 ["uri"]
      112 GETTABLEKS                       R15 R6 K16 ["Title"]
      114 SETTABLEKS                       R15 R14 K47 ["windowTitle"]
      116 GETTABLEKS                       R16 R6 K30 ["MinContentSize"]
      118 GETTABLEKS                       R16 R16 K23 ["X"]
      120 ADDK                             R15 R16 K53 [40]
      121 SETTABLEKS                       R15 R14 K50 ["width"]
      123 DUPTABLE                         R15 K55 [{"uri", "onClose"}]
      124 GETUPVAL                         R16 8
      125 GETTABLEKS                       R16 R16 K56 ["child"]
      127 MOVE                             R17 R8
      128 LOADK                            R18 K57 ["Escape"]
      129 CALL                             R16 2 1
      130 SETTABLEKS                       R16 R15 K42 ["uri"]
      132 GETTABLEKS                       R16 R6 K17 ["OnClose"]
      134 SETTABLEKS                       R16 R15 K54 ["onClose"]
      136 SETTABLEKS                       R15 R14 K51 ["escapeAction"]
      138 CALL                             R12 2 1
      139 DUPTABLE                         R13 K59 [{"Contents"}]
      140 GETUPVAL                         R14 6
      141 GETTABLEKS                       R14 R14 K41 ["createElement"]
      143 LOADK                            R15 K60 ["Frame"]
      144 DUPTABLE                         R16 K63 [{["BackgroundTransparency"] = 1, ["Size"]}]
      145 GETIMPORT                        R17 K66 [UDim2.new]
      147 LOADN                            R18 1
      148 LOADN                            R19 0
      149 LOADN                            R20 0
      150 GETTABLEKS                       R21 R6 K30 ["MinContentSize"]
      152 GETTABLEKS                       R21 R21 K22 ["Y"]
      154 CALL                             R17 4 1
      155 SETTABLEKS                       R17 R16 K29 ["Size"]
      157 GETUPVAL                         R18 6
      158 GETTABLEKS                       R18 R18 K67 ["Children"]
      160 GETTABLE                         R17 R1 R18
      161 CALL                             R14 3 1
      162 SETTABLEKS                       R14 R13 K58 ["Contents"]
      164 CALL                             R10 3 1
      165 MOVE                             R7 R10
      166 JUMP                             ; [+7]
      167 GETUPVAL                         R8 6
      168 GETTABLEKS                       R8 R8 K41 ["createElement"]
      170 GETUPVAL                         R9 9
      171 MOVE                             R10 R6
      172 CALL                             R8 2 1
      173 MOVE                             R7 R8
      174 GETUPVAL                         R8 6
      175 GETTABLEKS                       R8 R8 K41 ["createElement"]
      177 GETUPVAL                         R9 10
      178 DUPTABLE                         R10 K69 [{"theme", "plugin", "localization", "design"}]
      179 SETTABLEKS                       R2 R10 K1 ["theme"]
      181 SETTABLEKS                       R4 R10 K3 ["plugin"]
      183 SETTABLEKS                       R3 R10 K2 ["localization"]
      185 GETTABLEKS                       R11 R0 K68 ["design"]
      187 SETTABLEKS                       R11 R10 K68 ["design"]
      189 DUPTABLE                         R11 K70 [{"Dialog"}]
      190 SETTABLEKS                       R7 R11 K38 ["Dialog"]
      192 CALL                             R8 3 -1
      193 RETURN                           R8 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K2 [Vector2.new]
        3 LOADN                            R1 400
        4 LOADN                            R2 200
        5 CALL                             R0 2 1
        6 GETIMPORT                        R1 K4 [script]
        8 LOADK                            R3 K5 ["AnimationClipEditor"]
        9 NAMECALL                         R1 R1 K6 ["FindFirstAncestor"]
       11 CALL                             R1 2 1
       12 GETIMPORT                        R2 K8 [require]
       14 GETTABLEKS                       R3 R1 K9 ["Packages"]
       16 GETTABLEKS                       R3 R3 K10 ["Roact"]
       18 CALL                             R2 1 1
       19 GETIMPORT                        R3 K8 [require]
       21 GETTABLEKS                       R4 R1 K9 ["Packages"]
       23 GETTABLEKS                       R4 R4 K11 ["Cryo"]
       25 CALL                             R3 1 1
       26 GETIMPORT                        R4 K8 [require]
       28 GETTABLEKS                       R5 R1 K12 ["Src"]
       30 GETTABLEKS                       R5 R5 K13 ["Util"]
       32 GETTABLEKS                       R5 R5 K14 ["Constants"]
       34 CALL                             R4 1 1
       35 GETIMPORT                        R5 K8 [require]
       37 GETTABLEKS                       R6 R1 K9 ["Packages"]
       39 GETTABLEKS                       R6 R6 K15 ["StudioFoundation"]
       41 CALL                             R5 1 1
       42 GETIMPORT                        R6 K8 [require]
       44 GETTABLEKS                       R7 R1 K9 ["Packages"]
       46 GETTABLEKS                       R7 R7 K16 ["Framework"]
       48 CALL                             R6 1 1
       49 GETTABLEKS                       R7 R6 K17 ["UI"]
       51 GETTABLEKS                       R8 R7 K18 ["StyledDialog"]
       53 GETTABLEKS                       R9 R5 K19 ["Components"]
       55 GETTABLEKS                       R9 R9 K20 ["Dialog"]
       57 GETTABLEKS                       R10 R5 K13 ["Util"]
       59 GETTABLEKS                       R10 R10 K21 ["StudioUri"]
       61 GETTABLEKS                       R11 R10 K22 ["fromWidget"]
       63 LOADK                            R12 K5 ["AnimationClipEditor"]
       64 LOADK                            R13 K23 ["BlockingDialog"]
       65 CALL                             R11 2 1
       66 GETIMPORT                        R12 K8 [require]
       68 GETTABLEKS                       R13 R1 K12 ["Src"]
       70 GETTABLEKS                       R13 R13 K24 ["Context"]
       72 GETTABLEKS                       R13 R13 K25 ["MainProvider"]
       74 CALL                             R12 1 1
       75 GETIMPORT                        R13 K8 [require]
       77 GETTABLEKS                       R14 R1 K12 ["Src"]
       79 GETTABLEKS                       R14 R14 K13 ["Util"]
       81 GETTABLEKS                       R14 R14 K26 ["getFoundationDialogActions"]
       83 CALL                             R13 1 1
       84 GETIMPORT                        R14 K8 [require]
       86 GETTABLEKS                       R15 R1 K12 ["Src"]
       88 GETTABLEKS                       R15 R15 K13 ["Util"]
       90 GETTABLEKS                       R15 R15 K27 ["Theme"]
       92 CALL                             R14 1 1
       93 GETTABLEKS                       R15 R6 K28 ["ContextServices"]
       95 GETTABLEKS                       R16 R15 K29 ["Localization"]
       97 GETTABLEKS                       R17 R1 K12 ["Src"]
       99 GETTABLEKS                       R17 R17 K30 ["Resources"]
      101 GETTABLEKS                       R17 R17 K31 ["SourceStrings"]
      103 GETTABLEKS                       R18 R1 K12 ["Src"]
      105 GETTABLEKS                       R18 R18 K30 ["Resources"]
      107 GETTABLEKS                       R18 R18 K32 ["LocalizedStrings"]
      109 GETIMPORT                        R19 K8 [require]
      111 GETTABLEKS                       R20 R1 K12 ["Src"]
      113 GETTABLEKS                       R20 R20 K33 ["Flags"]
      115 GETTABLEKS                       R20 R20 K34 ["getFFlagAnimationClipEditorMigrateStyledDialog"]
      117 CALL                             R19 1 1
      118 GETTABLEKS                       R20 R2 K35 ["PureComponent"]
      120 LOADK                            R22 K23 ["BlockingDialog"]
      121 NAMECALL                         R20 R20 K36 ["extend"]
      123 CALL                             R20 2 1
      124 DUPCLOSURE                       R21 K37 [PROTO_0]
      125 CAPTURE                          VAL R14
      126 CAPTURE                          VAL R16
      127 CAPTURE                          VAL R4
      128 CAPTURE                          VAL R17
      129 CAPTURE                          VAL R18
      130 CAPTURE                          VAL R19
      131 SETTABLEKS                       R21 R20 K38 ["init"]
      133 DUPCLOSURE                       R21 K39 [PROTO_1]
      134 CAPTURE                          VAL R3
      135 CAPTURE                          VAL R4
      136 CAPTURE                          VAL R0
      137 CAPTURE                          VAL R19
      138 CAPTURE                          VAL R11
      139 CAPTURE                          VAL R13
      140 CAPTURE                          VAL R2
      141 CAPTURE                          VAL R9
      142 CAPTURE                          VAL R10
      143 CAPTURE                          VAL R8
      144 CAPTURE                          VAL R12
      145 SETTABLEKS                       R21 R20 K40 ["render"]
      147 RETURN                           R20 1
