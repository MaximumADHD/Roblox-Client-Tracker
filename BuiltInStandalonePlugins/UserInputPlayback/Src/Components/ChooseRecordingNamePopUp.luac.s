PROTO_0:
        0 GETUPVAL                         R1 0
        1 DUPTABLE                         R3 K1 [{"dialogInputValue"}]
        2 SETTABLEKS                       R0 R3 K0 ["dialogInputValue"]
        4 NAMECALL                         R1 R1 K2 ["setState"]
        6 CALL                             R1 2 0
        7 RETURN                           R0 0

PROTO_1:
        0 GETTABLEKS                       R3 R1 K0 ["OnSaveButtonPressed"]
        2 FASTCALL2K                       ASSERT R3 K1 ; [+4]
        4 LOADK                            R4 K1 ["OnSaveButtonPressed prop not defined"]
        5 GETIMPORT                        R2 K3 [assert]
        7 CALL                             R2 2 0
        8 GETTABLEKS                       R3 R1 K4 ["OnCancelButtonPressed"]
       10 FASTCALL2K                       ASSERT R3 K5 ; [+4]
       12 LOADK                            R4 K5 ["OnCancelButtonPressed prop not defined"]
       13 GETIMPORT                        R2 K3 [assert]
       15 CALL                             R2 2 0
       16 GETTABLEKS                       R3 R1 K6 ["MessageLocalizationKey"]
       18 FASTCALL2K                       ASSERT R3 K7 ; [+4]
       20 LOADK                            R4 K7 ["MessageLocalizationKey prop not defined"]
       21 GETIMPORT                        R2 K3 [assert]
       23 CALL                             R2 2 0
       24 DUPTABLE                         R4 K9 [{"dialogInputValue"}]
       25 GETTABLEKS                       R6 R1 K11 ["DefaultInputValue"]
       27 ORK                              R5 R6 K10 [""]
       28 SETTABLEKS                       R5 R4 K8 ["dialogInputValue"]
       30 NAMECALL                         R2 R0 K12 ["setState"]
       32 CALL                             R2 2 0
       33 NEWCLOSURE                       R2 P0
       34 CAPTURE                          VAL R0
       35 SETTABLEKS                       R2 R0 K13 ["onTextInputChanged"]
       37 RETURN                           R0 0

PROTO_2:
        0 JUMPIFNOTEQKS                    R0 K0 ["Save"] ; [+11]
        2 GETUPVAL                         R1 0
        3 GETTABLEKS                       R1 R1 K1 ["OnSaveButtonPressed"]
        5 GETUPVAL                         R2 1
        6 GETTABLEKS                       R2 R2 K2 ["state"]
        8 GETTABLEKS                       R2 R2 K3 ["dialogInputValue"]
       10 CALL                             R1 1 0
       11 RETURN                           R0 0
       12 JUMPIFNOTEQKS                    R0 K4 ["Cancel"] ; [+5]
       14 GETUPVAL                         R1 0
       15 GETTABLEKS                       R1 R1 K5 ["OnCancelButtonPressed"]
       17 CALL                             R1 0 0
       18 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["OnSaveButtonPressed"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["state"]
        6 GETTABLEKS                       R1 R1 K2 ["dialogInputValue"]
        8 CALL                             R0 1 0
        9 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["OnCancelButtonPressed"]
        3 CALL                             R0 0 0
        4 RETURN                           R0 0

PROTO_5:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Localization"]
        4 GETTABLEKS                       R3 R1 K2 ["Stylizer"]
        6 NEWCLOSURE                       R4 P0
        7 CAPTURE                          VAL R1
        8 CAPTURE                          VAL R0
        9 GETUPVAL                         R5 0
       10 GETTABLEKS                       R5 R5 K3 ["createElement"]
       12 GETUPVAL                         R6 1
       13 DUPTABLE                         R7 K9 [{"Size", "Position", "Spacing", "Layout", "HorizontalAlignment"}]
       14 GETTABLEKS                       R8 R3 K10 ["PanelSize"]
       16 SETTABLEKS                       R8 R7 K4 ["Size"]
       18 GETTABLEKS                       R8 R3 K11 ["PanelPosition"]
       20 SETTABLEKS                       R8 R7 K5 ["Position"]
       22 GETTABLEKS                       R8 R3 K12 ["PaddingPx"]
       24 SETTABLEKS                       R8 R7 K6 ["Spacing"]
       26 GETIMPORT                        R8 K16 [Enum.FillDirection.Vertical]
       28 SETTABLEKS                       R8 R7 K7 ["Layout"]
       30 GETIMPORT                        R8 K18 [Enum.HorizontalAlignment.Left]
       32 SETTABLEKS                       R8 R7 K8 ["HorizontalAlignment"]
       34 DUPTABLE                         R8 K21 [{"Message", "Input"}]
       35 GETUPVAL                         R9 0
       36 GETTABLEKS                       R9 R9 K3 ["createElement"]
       38 GETUPVAL                         R10 2
       39 DUPTABLE                         R11 K28 [{["Size"], ["Text"], ["TextXAlignment"], ["TextWrapped"] = True, ["LayoutOrder"] = 1}]
       40 GETTABLEKS                       R12 R3 K29 ["DialogMessageSize"]
       42 SETTABLEKS                       R12 R11 K4 ["Size"]
       44 LOADK                            R14 K30 ["ChooseRecordingNamePopUp"]
       45 GETTABLEKS                       R15 R1 K31 ["MessageLocalizationKey"]
       47 DUPTABLE                         R16 K33 [{"numBytes"}]
       48 GETTABLEKS                       R18 R1 K34 ["MessageLocalizationArgs"]
       50 GETTABLEN                        R17 R18 1
       51 SETTABLEKS                       R17 R16 K32 ["numBytes"]
       53 NAMECALL                         R12 R2 K35 ["getText"]
       55 CALL                             R12 4 1
       56 SETTABLEKS                       R12 R11 K22 ["Text"]
       58 GETIMPORT                        R12 K36 [Enum.TextXAlignment.Left]
       60 SETTABLEKS                       R12 R11 K23 ["TextXAlignment"]
       62 CALL                             R9 2 1
       63 SETTABLEKS                       R9 R8 K19 ["Message"]
       65 GETUPVAL                         R9 0
       66 GETTABLEKS                       R9 R9 K3 ["createElement"]
       68 GETUPVAL                         R10 3
       69 GETTABLEKS                       R10 R10 K37 ["TextInput"]
       71 DUPTABLE                         R11 K42 [{["Size"], ["Text"], ["OnTextChanged"], ["PlaceholderText"] = "", ["LayoutOrder"] = 2}]
       72 GETTABLEKS                       R12 R3 K43 ["TextInputSize"]
       74 SETTABLEKS                       R12 R11 K4 ["Size"]
       76 GETTABLEKS                       R12 R0 K44 ["state"]
       78 GETTABLEKS                       R12 R12 K45 ["dialogInputValue"]
       80 SETTABLEKS                       R12 R11 K22 ["Text"]
       82 GETTABLEKS                       R12 R0 K46 ["onTextInputChanged"]
       84 SETTABLEKS                       R12 R11 K38 ["OnTextChanged"]
       86 CALL                             R9 2 1
       87 SETTABLEKS                       R9 R8 K20 ["Input"]
       89 CALL                             R5 3 1
       90 GETUPVAL                         R6 4
       91 JUMPIFNOT                        R6 ; [+91]
       92 GETUPVAL                         R6 0
       93 GETTABLEKS                       R6 R6 K3 ["createElement"]
       95 GETUPVAL                         R7 5
       96 DUPTABLE                         R8 K59 [{["uri"], ["type"] = "Default", ["title"] = , ["windowTitle"], ["modal"] = False, ["width"], ["primaryAction"], ["secondaryAction"], ["escapeAction"]}]
       97 GETUPVAL                         R9 6
       98 SETTABLEKS                       R9 R8 K47 ["uri"]
      100 LOADK                            R11 K30 ["ChooseRecordingNamePopUp"]
      101 LOADK                            R12 K60 ["Title"]
      102 NAMECALL                         R9 R2 K35 ["getText"]
      104 CALL                             R9 3 1
      105 SETTABLEKS                       R9 R8 K52 ["windowTitle"]
      107 GETTABLEKS                       R10 R3 K62 ["ContentSize"]
      109 GETTABLEKS                       R10 R10 K63 ["X"]
      111 ADDK                             R9 R10 K61 [40]
      112 SETTABLEKS                       R9 R8 K55 ["width"]
      114 DUPTABLE                         R9 K66 [{"uri", "text", "onActivated"}]
      115 GETUPVAL                         R10 7
      116 SETTABLEKS                       R10 R9 K47 ["uri"]
      118 LOADK                            R12 K30 ["ChooseRecordingNamePopUp"]
      119 LOADK                            R13 K67 ["SaveButtonName"]
      120 NAMECALL                         R10 R2 K35 ["getText"]
      122 CALL                             R10 3 1
      123 SETTABLEKS                       R10 R9 K64 ["text"]
      125 NEWCLOSURE                       R10 P1
      126 CAPTURE                          VAL R1
      127 CAPTURE                          VAL R0
      128 SETTABLEKS                       R10 R9 K65 ["onActivated"]
      130 SETTABLEKS                       R9 R8 K56 ["primaryAction"]
      132 DUPTABLE                         R9 K66 [{"uri", "text", "onActivated"}]
      133 GETUPVAL                         R10 8
      134 SETTABLEKS                       R10 R9 K47 ["uri"]
      136 LOADK                            R12 K30 ["ChooseRecordingNamePopUp"]
      137 LOADK                            R13 K68 ["CancelButtonName"]
      138 NAMECALL                         R10 R2 K35 ["getText"]
      140 CALL                             R10 3 1
      141 SETTABLEKS                       R10 R9 K64 ["text"]
      143 NEWCLOSURE                       R10 P2
      144 CAPTURE                          VAL R1
      145 SETTABLEKS                       R10 R9 K65 ["onActivated"]
      147 SETTABLEKS                       R9 R8 K57 ["secondaryAction"]
      149 DUPTABLE                         R9 K70 [{"uri", "onClose"}]
      150 GETUPVAL                         R10 9
      151 SETTABLEKS                       R10 R9 K47 ["uri"]
      153 GETTABLEKS                       R10 R1 K71 ["OnCancelButtonPressed"]
      155 SETTABLEKS                       R10 R9 K69 ["onClose"]
      157 SETTABLEKS                       R9 R8 K58 ["escapeAction"]
      159 DUPTABLE                         R9 K73 [{"Contents"}]
      160 GETUPVAL                         R10 0
      161 GETTABLEKS                       R10 R10 K3 ["createElement"]
      163 LOADK                            R11 K74 ["Frame"]
      164 DUPTABLE                         R12 K76 [{["BackgroundTransparency"] = 1, ["Size"]}]
      165 GETIMPORT                        R13 K79 [UDim2.new]
      167 LOADN                            R14 1
      168 LOADN                            R15 0
      169 LOADN                            R16 0
      170 GETTABLEKS                       R17 R3 K62 ["ContentSize"]
      172 GETTABLEKS                       R17 R17 K80 ["Y"]
      174 CALL                             R13 4 1
      175 SETTABLEKS                       R13 R12 K4 ["Size"]
      177 MOVE                             R13 R5
      178 CALL                             R10 3 1
      179 SETTABLEKS                       R10 R9 K72 ["Contents"]
      181 CALL                             R6 3 -1
      182 RETURN                           R6 -1
      183 GETUPVAL                         R6 0
      184 GETTABLEKS                       R6 R6 K3 ["createElement"]
      186 GETUPVAL                         R7 10
      187 DUPTABLE                         R8 K85 [{"Title", "OnClose", "OnButtonPressed", "Buttons", "MinContentSize"}]
      188 LOADK                            R11 K30 ["ChooseRecordingNamePopUp"]
      189 LOADK                            R12 K60 ["Title"]
      190 NAMECALL                         R9 R2 K35 ["getText"]
      192 CALL                             R9 3 1
      193 SETTABLEKS                       R9 R8 K60 ["Title"]
      195 GETTABLEKS                       R9 R1 K71 ["OnCancelButtonPressed"]
      197 SETTABLEKS                       R9 R8 K81 ["OnClose"]
      199 SETTABLEKS                       R4 R8 K82 ["OnButtonPressed"]
      201 NEWTABLE                         R9 0 2
      203 DUPTABLE                         R10 K90 [{["Key"] = "Save", ["Text"], ["Style"] = "RoundPrimary"}]
      204 LOADK                            R13 K30 ["ChooseRecordingNamePopUp"]
      205 LOADK                            R14 K67 ["SaveButtonName"]
      206 NAMECALL                         R11 R2 K35 ["getText"]
      208 CALL                             R11 3 1
      209 SETTABLEKS                       R11 R10 K22 ["Text"]
      211 DUPTABLE                         R11 K93 [{["Key"] = "Cancel", ["Text"], ["Style"] = "Round"}]
      212 LOADK                            R14 K30 ["ChooseRecordingNamePopUp"]
      213 LOADK                            R15 K68 ["CancelButtonName"]
      214 NAMECALL                         R12 R2 K35 ["getText"]
      216 CALL                             R12 3 1
      217 SETTABLEKS                       R12 R11 K22 ["Text"]
      219 SETLIST                          R9 R10 2 [1]
      221 SETTABLEKS                       R9 R8 K83 ["Buttons"]
      223 GETTABLEKS                       R9 R3 K62 ["ContentSize"]
      225 SETTABLEKS                       R9 R8 K84 ["MinContentSize"]
      227 DUPTABLE                         R9 K95 [{"Container"}]
      228 SETTABLEKS                       R5 R9 K94 ["Container"]
      230 CALL                             R6 3 -1
      231 RETURN                           R6 -1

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
       34 GETTABLEKS                       R6 R5 K11 ["Pane"]
       36 GETTABLEKS                       R7 R5 K12 ["TextLabel"]
       38 GETTABLEKS                       R8 R5 K13 ["StyledDialog"]
       40 GETTABLEKS                       R9 R3 K14 ["Components"]
       42 GETTABLEKS                       R9 R9 K15 ["Dialog"]
       44 GETTABLEKS                       R10 R3 K16 ["Util"]
       46 GETTABLEKS                       R10 R10 K17 ["StudioUri"]
       48 GETIMPORT                        R11 K4 [require]
       50 GETTABLEKS                       R12 R0 K18 ["Src"]
       52 GETTABLEKS                       R12 R12 K19 ["Flags"]
       54 GETTABLEKS                       R12 R12 K20 ["getFFlagUserInputPlaybackMigrateStyledDialog"]
       56 CALL                             R11 1 1
       57 CALL                             R11 0 1
       58 GETTABLEKS                       R12 R10 K21 ["fromWidget"]
       60 LOADK                            R13 K22 ["UserInputPlayback"]
       61 LOADK                            R14 K23 ["ChooseRecordingName"]
       62 CALL                             R12 2 1
       63 GETTABLEKS                       R13 R10 K24 ["child"]
       65 MOVE                             R14 R12
       66 LOADK                            R15 K25 ["Save"]
       67 CALL                             R13 2 1
       68 GETTABLEKS                       R14 R10 K24 ["child"]
       70 MOVE                             R15 R12
       71 LOADK                            R16 K26 ["Cancel"]
       72 CALL                             R14 2 1
       73 GETTABLEKS                       R15 R10 K24 ["child"]
       75 MOVE                             R16 R12
       76 LOADK                            R17 K27 ["Escape"]
       77 CALL                             R15 2 1
       78 GETTABLEKS                       R16 R1 K28 ["PureComponent"]
       80 LOADK                            R18 K29 ["ChooseRecordingNamePopUp"]
       81 NAMECALL                         R16 R16 K30 ["extend"]
       83 CALL                             R16 2 1
       84 DUPCLOSURE                       R17 K31 [PROTO_1]
       85 SETTABLEKS                       R17 R16 K32 ["init"]
       87 DUPCLOSURE                       R17 K33 [PROTO_5]
       88 CAPTURE                          VAL R1
       89 CAPTURE                          VAL R6
       90 CAPTURE                          VAL R7
       91 CAPTURE                          VAL R5
       92 CAPTURE                          VAL R11
       93 CAPTURE                          VAL R9
       94 CAPTURE                          VAL R12
       95 CAPTURE                          VAL R13
       96 CAPTURE                          VAL R14
       97 CAPTURE                          VAL R15
       98 CAPTURE                          VAL R8
       99 SETTABLEKS                       R17 R16 K34 ["render"]
      101 GETTABLEKS                       R17 R4 K35 ["withContext"]
      103 DUPTABLE                         R18 K38 [{"Stylizer", "Localization"}]
      104 GETTABLEKS                       R19 R4 K36 ["Stylizer"]
      106 SETTABLEKS                       R19 R18 K36 ["Stylizer"]
      108 GETTABLEKS                       R19 R4 K37 ["Localization"]
      110 SETTABLEKS                       R19 R18 K37 ["Localization"]
      112 CALL                             R17 1 1
      113 MOVE                             R18 R16
      114 CALL                             R17 1 1
      115 MOVE                             R16 R17
      116 RETURN                           R16 1
