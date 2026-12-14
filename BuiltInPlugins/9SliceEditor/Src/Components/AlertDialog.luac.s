PROTO_0:
        0 GETUPVAL                         R0 0
        1 DUPTABLE                         R2 K2 [{[1] = False}]
        2 NAMECALL                         R0 R0 K3 ["setState"]
        4 CALL                             R0 2 0
        5 GETUPVAL                         R0 0
        6 GETTABLEKS                       R0 R0 K4 ["props"]
        8 GETTABLEKS                       R0 R0 K5 ["OnClose"]
       10 CALL                             R0 0 0
       11 RETURN                           R0 0

PROTO_1:
        0 DUPTABLE                         R4 K1 [{"enabled"}]
        1 GETTABLEKS                       R5 R1 K2 ["Enabled"]
        3 SETTABLEKS                       R5 R4 K0 ["enabled"]
        5 NAMECALL                         R2 R0 K3 ["setState"]
        7 CALL                             R2 2 0
        8 NEWCLOSURE                       R2 P0
        9 CAPTURE                          VAL R0
       10 SETTABLEKS                       R2 R0 K4 ["closeDialog"]
       12 RETURN                           R0 0

PROTO_2:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Stylizer"]
        4 GETTABLEKS                       R3 R1 K2 ["Localization"]
        6 GETUPVAL                         R4 0
        7 JUMPIFNOT                        R4 ; [+69]
        8 GETTABLEKS                       R4 R0 K3 ["state"]
       10 GETTABLEKS                       R4 R4 K4 ["enabled"]
       12 JUMPIF                           R4 ; [+2]
       13 LOADNIL                          R4
       14 RETURN                           R4 1
       15 GETUPVAL                         R4 1
       16 GETTABLEKS                       R4 R4 K5 ["createElement"]
       18 GETUPVAL                         R5 2
       19 DUPTABLE                         R6 K18 [{["uri"], ["type"] = "Default", ["title"] = , ["windowTitle"], ["description"], ["modal"] = True, ["width"], ["primaryAction"], ["escapeAction"]}]
       20 GETUPVAL                         R7 3
       21 SETTABLEKS                       R7 R6 K6 ["uri"]
       23 LOADK                            R9 K19 ["AlertDialog"]
       24 GETTABLEKS                       R10 R1 K20 ["TitleKey"]
       26 NAMECALL                         R7 R3 K21 ["getText"]
       28 CALL                             R7 3 1
       29 SETTABLEKS                       R7 R6 K11 ["windowTitle"]
       31 LOADK                            R9 K19 ["AlertDialog"]
       32 GETTABLEKS                       R10 R1 K22 ["MessageKey"]
       34 GETTABLEKS                       R11 R1 K23 ["MessageKeyFormatTable"]
       36 NAMECALL                         R7 R3 K21 ["getText"]
       38 CALL                             R7 4 1
       39 SETTABLEKS                       R7 R6 K12 ["description"]
       41 GETTABLEKS                       R8 R2 K25 ["PopupMessageSize"]
       43 GETTABLEKS                       R8 R8 K26 ["X"]
       45 ADDK                             R7 R8 K24 [40]
       46 SETTABLEKS                       R7 R6 K15 ["width"]
       48 DUPTABLE                         R7 K29 [{"uri", "text", "onActivated"}]
       49 GETUPVAL                         R8 4
       50 SETTABLEKS                       R8 R7 K6 ["uri"]
       52 LOADK                            R10 K19 ["AlertDialog"]
       53 LOADK                            R11 K30 ["OkButtonText"]
       54 NAMECALL                         R8 R3 K21 ["getText"]
       56 CALL                             R8 3 1
       57 SETTABLEKS                       R8 R7 K27 ["text"]
       59 GETTABLEKS                       R8 R0 K31 ["closeDialog"]
       61 SETTABLEKS                       R8 R7 K28 ["onActivated"]
       63 SETTABLEKS                       R7 R6 K16 ["primaryAction"]
       65 DUPTABLE                         R7 K33 [{"uri", "onClose"}]
       66 GETUPVAL                         R8 5
       67 SETTABLEKS                       R8 R7 K6 ["uri"]
       69 GETTABLEKS                       R8 R1 K34 ["OnClose"]
       71 SETTABLEKS                       R8 R7 K32 ["onClose"]
       73 SETTABLEKS                       R7 R6 K17 ["escapeAction"]
       75 CALL                             R4 2 -1
       76 RETURN                           R4 -1
       77 GETUPVAL                         R4 1
       78 GETTABLEKS                       R4 R4 K5 ["createElement"]
       80 GETUPVAL                         R5 6
       81 DUPTABLE                         R6 K43 [{["Style"] = "Alert", ["Enabled"], ["Title"], ["Buttons"], ["OnButtonPressed"], ["OnClose"], ["MinContentSize"], ["Modal"] = True}]
       82 GETTABLEKS                       R7 R0 K3 ["state"]
       84 GETTABLEKS                       R7 R7 K4 ["enabled"]
       86 SETTABLEKS                       R7 R6 K37 ["Enabled"]
       88 LOADK                            R9 K19 ["AlertDialog"]
       89 GETTABLEKS                       R10 R1 K20 ["TitleKey"]
       91 NAMECALL                         R7 R3 K21 ["getText"]
       93 CALL                             R7 3 1
       94 SETTABLEKS                       R7 R6 K38 ["Title"]
       96 NEWTABLE                         R7 0 1
       98 DUPTABLE                         R8 K47 [{["Key"] = "ok", ["Text"]}]
       99 LOADK                            R11 K19 ["AlertDialog"]
      100 LOADK                            R12 K30 ["OkButtonText"]
      101 NAMECALL                         R9 R3 K21 ["getText"]
      103 CALL                             R9 3 1
      104 SETTABLEKS                       R9 R8 K46 ["Text"]
      106 SETLIST                          R7 R8 1 [1]
      108 SETTABLEKS                       R7 R6 K39 ["Buttons"]
      110 GETTABLEKS                       R7 R0 K31 ["closeDialog"]
      112 SETTABLEKS                       R7 R6 K40 ["OnButtonPressed"]
      114 GETTABLEKS                       R7 R1 K34 ["OnClose"]
      116 SETTABLEKS                       R7 R6 K34 ["OnClose"]
      118 GETTABLEKS                       R7 R2 K25 ["PopupMessageSize"]
      120 SETTABLEKS                       R7 R6 K41 ["MinContentSize"]
      122 DUPTABLE                         R7 K49 [{"Label"}]
      123 GETUPVAL                         R8 1
      124 GETTABLEKS                       R8 R8 K5 ["createElement"]
      126 GETUPVAL                         R9 7
      127 DUPTABLE                         R10 K57 [{["Size"], ["AnchorPoint"], ["Position"], ["Text"], ["TextColor"], ["TextWrapped"] = True, ["TextSize"], ["TextXAlignment"]}]
      128 GETIMPORT                        R11 K60 [UDim2.fromScale]
      130 LOADK                            R12 K61 [0.95]
      131 LOADN                            R13 1
      132 CALL                             R11 2 1
      133 SETTABLEKS                       R11 R10 K50 ["Size"]
      135 GETIMPORT                        R11 K64 [Vector2.new]
      137 LOADK                            R12 K65 [0.5]
      138 LOADN                            R13 0
      139 CALL                             R11 2 1
      140 SETTABLEKS                       R11 R10 K51 ["AnchorPoint"]
      142 GETIMPORT                        R11 K60 [UDim2.fromScale]
      144 LOADK                            R12 K65 [0.5]
      145 LOADN                            R13 0
      146 CALL                             R11 2 1
      147 SETTABLEKS                       R11 R10 K52 ["Position"]
      149 LOADK                            R13 K19 ["AlertDialog"]
      150 GETTABLEKS                       R14 R1 K22 ["MessageKey"]
      152 GETTABLEKS                       R15 R1 K23 ["MessageKeyFormatTable"]
      154 NAMECALL                         R11 R3 K21 ["getText"]
      156 CALL                             R11 4 1
      157 SETTABLEKS                       R11 R10 K46 ["Text"]
      159 GETTABLEKS                       R11 R2 K53 ["TextColor"]
      161 SETTABLEKS                       R11 R10 K53 ["TextColor"]
      163 GETTABLEKS                       R11 R2 K55 ["TextSize"]
      165 SETTABLEKS                       R11 R10 K55 ["TextSize"]
      167 GETIMPORT                        R11 K68 [Enum.TextXAlignment.Left]
      169 SETTABLEKS                       R11 R10 K56 ["TextXAlignment"]
      171 CALL                             R8 2 1
      172 SETTABLEKS                       R8 R7 K48 ["Label"]
      174 CALL                             R4 3 -1
      175 RETURN                           R4 -1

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
       32 GETTABLEKS                       R5 R4 K10 ["withContext"]
       34 GETTABLEKS                       R6 R4 K11 ["Localization"]
       36 GETTABLEKS                       R7 R2 K12 ["UI"]
       38 GETTABLEKS                       R8 R7 K13 ["TextLabel"]
       40 GETTABLEKS                       R9 R7 K14 ["StyledDialog"]
       42 GETTABLEKS                       R10 R3 K15 ["Components"]
       44 GETTABLEKS                       R10 R10 K16 ["Dialog"]
       46 GETTABLEKS                       R11 R3 K17 ["Util"]
       48 GETTABLEKS                       R11 R11 K18 ["StudioUri"]
       50 GETIMPORT                        R12 K4 [require]
       52 GETTABLEKS                       R13 R0 K19 ["Src"]
       54 GETTABLEKS                       R13 R13 K20 ["Flags"]
       56 GETTABLEKS                       R13 R13 K21 ["getFFlag9SliceEditorMigrateStyledDialog"]
       58 CALL                             R12 1 1
       59 CALL                             R12 0 1
       60 GETTABLEKS                       R13 R11 K22 ["fromWidget"]
       62 LOADK                            R14 K23 ["9SliceEditor"]
       63 LOADK                            R15 K24 ["AlertDialog"]
       64 CALL                             R13 2 1
       65 GETTABLEKS                       R14 R11 K25 ["child"]
       67 MOVE                             R15 R13
       68 LOADK                            R16 K26 ["ok"]
       69 CALL                             R14 2 1
       70 GETTABLEKS                       R15 R11 K25 ["child"]
       72 MOVE                             R16 R13
       73 LOADK                            R17 K27 ["Escape"]
       74 CALL                             R15 2 1
       75 GETTABLEKS                       R16 R1 K28 ["PureComponent"]
       77 LOADK                            R18 K24 ["AlertDialog"]
       78 NAMECALL                         R16 R16 K29 ["extend"]
       80 CALL                             R16 2 1
       81 DUPCLOSURE                       R17 K30 [PROTO_1]
       82 SETTABLEKS                       R17 R16 K31 ["init"]
       84 DUPCLOSURE                       R17 K32 [PROTO_2]
       85 CAPTURE                          VAL R12
       86 CAPTURE                          VAL R1
       87 CAPTURE                          VAL R10
       88 CAPTURE                          VAL R13
       89 CAPTURE                          VAL R14
       90 CAPTURE                          VAL R15
       91 CAPTURE                          VAL R9
       92 CAPTURE                          VAL R8
       93 SETTABLEKS                       R17 R16 K33 ["render"]
       95 MOVE                             R17 R5
       96 DUPTABLE                         R18 K35 [{"Localization", "Stylizer"}]
       97 SETTABLEKS                       R6 R18 K11 ["Localization"]
       99 GETTABLEKS                       R19 R4 K34 ["Stylizer"]
      101 SETTABLEKS                       R19 R18 K34 ["Stylizer"]
      103 CALL                             R17 1 1
      104 MOVE                             R18 R16
      105 CALL                             R17 1 1
      106 MOVE                             R16 R17
      107 RETURN                           R16 1
