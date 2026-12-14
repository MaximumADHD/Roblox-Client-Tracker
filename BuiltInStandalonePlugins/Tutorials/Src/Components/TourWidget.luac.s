PROTO_0:
        0 GETUPVAL                         R0 0
        1 DUPTABLE                         R2 K1 [{"showTopics"}]
        2 GETUPVAL                         R4 0
        3 GETTABLEKS                       R4 R4 K2 ["state"]
        5 GETTABLEKS                       R4 R4 K0 ["showTopics"]
        7 NOT                              R3 R4
        8 SETTABLEKS                       R3 R2 K0 ["showTopics"]
       10 NAMECALL                         R0 R0 K3 ["setState"]
       12 CALL                             R0 2 0
       13 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["props"]
        3 GETTABLEKS                       R1 R1 K1 ["StepData"]
        5 GETTABLEKS                       R1 R1 K2 ["topic"]
        7 JUMPIFNOTLT                      R0 R1 ; [+19]
        9 GETUPVAL                         R1 0
       10 GETTABLEKS                       R1 R1 K0 ["props"]
       12 GETTABLEKS                       R1 R1 K3 ["OnSelectTopic"]
       14 MOVE                             R2 R0
       15 CALL                             R1 1 0
       16 GETUPVAL                         R1 0
       17 DUPTABLE                         R3 K7 [{["showTopics"] = False, ["jumpToTopic"]}]
       18 GETUPVAL                         R4 1
       19 GETTABLEKS                       R4 R4 K8 ["None"]
       21 SETTABLEKS                       R4 R3 K6 ["jumpToTopic"]
       23 NAMECALL                         R1 R1 K9 ["setState"]
       25 CALL                             R1 2 0
       26 RETURN                           R0 0
       27 GETUPVAL                         R1 0
       28 DUPTABLE                         R3 K10 [{"jumpToTopic"}]
       29 SETTABLEKS                       R0 R3 K6 ["jumpToTopic"]
       31 NAMECALL                         R1 R1 K9 ["setState"]
       33 CALL                             R1 2 0
       34 RETURN                           R0 0

PROTO_2:
        0 JUMPIFNOTEQKS                    R0 K0 ["accept"] ; [+24]
        2 GETUPVAL                         R1 0
        3 GETTABLEKS                       R1 R1 K1 ["state"]
        5 GETTABLEKS                       R1 R1 K2 ["jumpToTopic"]
        7 GETUPVAL                         R2 0
        8 GETTABLEKS                       R2 R2 K3 ["props"]
       10 GETTABLEKS                       R2 R2 K4 ["OnSelectTopic"]
       12 MOVE                             R3 R1
       13 CALL                             R2 1 0
       14 GETUPVAL                         R2 0
       15 DUPTABLE                         R4 K7 [{["showTopics"] = False, ["jumpToTopic"]}]
       16 GETUPVAL                         R5 1
       17 GETTABLEKS                       R5 R5 K8 ["None"]
       19 SETTABLEKS                       R5 R4 K2 ["jumpToTopic"]
       21 NAMECALL                         R2 R2 K9 ["setState"]
       23 CALL                             R2 2 0
       24 RETURN                           R0 0
       25 GETUPVAL                         R1 0
       26 DUPTABLE                         R3 K10 [{"jumpToTopic"}]
       27 GETUPVAL                         R4 1
       28 GETTABLEKS                       R4 R4 K8 ["None"]
       30 SETTABLEKS                       R4 R3 K2 ["jumpToTopic"]
       32 NAMECALL                         R1 R1 K9 ["setState"]
       34 CALL                             R1 2 0
       35 RETURN                           R0 0

PROTO_3:
        0 LOADNIL                          R0
        1 LOADN                            R1 0
        2 GETUPVAL                         R2 0
        3 GETTABLEKS                       R2 R2 K0 ["complimentRef"]
        5 GETTABLEKS                       R2 R2 K1 ["current"]
        7 JUMPIFEQKNIL                     R2 ; [+5]
        9 GETUPVAL                         R2 0
       10 GETTABLEKS                       R0 R2 K0 ["complimentRef"]
       12 JUMP                             ; [+4]
       13 GETUPVAL                         R2 0
       14 GETTABLEKS                       R0 R2 K2 ["windowRef"]
       16 LOADN                            R1 275
       17 GETTABLEKS                       R2 R0 K1 ["current"]
       19 JUMPIF                           R2 ; [+1]
       20 RETURN                           R0 0
       21 GETUPVAL                         R2 0
       22 GETTABLEKS                       R2 R2 K3 ["lastSize"]
       24 GETTABLEKS                       R3 R0 K1 ["current"]
       26 GETTABLEKS                       R3 R3 K4 ["AbsoluteSize"]
       28 JUMPIFEQ                         R2 R3 ; [+46]
       30 GETTABLEKS                       R2 R0 K1 ["current"]
       32 GETTABLEKS                       R2 R2 K4 ["AbsoluteSize"]
       34 GETIMPORT                        R3 K7 [Vector2.new]
       36 GETTABLEKS                       R6 R2 K8 ["X"]
       38 FASTCALL2                        MATH_MAX R1 R6 ; [+4]
       40 MOVE                             R5 R1
       41 GETIMPORT                        R4 K11 [math.max]
       43 CALL                             R4 2 1
       44 GETTABLEKS                       R5 R2 K12 ["Y"]
       46 CALL                             R3 2 1
       47 MOVE                             R2 R3
       48 GETUPVAL                         R3 0
       49 GETTABLEKS                       R3 R3 K13 ["props"]
       51 GETTABLEKS                       R4 R3 K14 ["Plugin"]
       53 NAMECALL                         R5 R4 K15 ["GetUri"]
       55 CALL                             R5 1 1
       56 GETTABLEKS                       R6 R3 K16 ["Widget"]
       58 GETUPVAL                         R7 1
       59 MOVE                             R8 R5
       60 DUPTABLE                         R9 K20 [{["Category"] = "Panels", ["ItemId"]}]
       61 GETTABLEKS                       R10 R6 K21 ["Name"]
       63 SETTABLEKS                       R10 R9 K19 ["ItemId"]
       65 CALL                             R7 2 1
       66 LOADK                            R10 K18 ["Panels"]
       67 NAMECALL                         R8 R4 K22 ["GetPluginComponent"]
       69 CALL                             R8 2 1
       70 MOVE                             R11 R7
       71 MOVE                             R12 R2
       72 NAMECALL                         R9 R8 K23 ["SetSizeAsync"]
       74 CALL                             R9 3 0
       75 RETURN                           R0 0

PROTO_4:
        0 DUPTABLE                         R1 K4 [{[1] = False, ["jumpToTopic"] = }]
        1 SETTABLEKS                       R1 R0 K5 ["state"]
        3 GETUPVAL                         R1 0
        4 GETTABLEKS                       R1 R1 K6 ["createRef"]
        6 CALL                             R1 0 1
        7 SETTABLEKS                       R1 R0 K7 ["windowRef"]
        9 GETUPVAL                         R1 0
       10 GETTABLEKS                       R1 R1 K6 ["createRef"]
       12 CALL                             R1 0 1
       13 SETTABLEKS                       R1 R0 K8 ["complimentRef"]
       15 LOADNIL                          R1
       16 SETTABLEKS                       R1 R0 K9 ["lastSize"]
       18 NEWCLOSURE                       R1 P0
       19 CAPTURE                          VAL R0
       20 SETTABLEKS                       R1 R0 K10 ["onToggleTopics"]
       22 NEWCLOSURE                       R1 P1
       23 CAPTURE                          VAL R0
       24 CAPTURE                          UPVAL U0
       25 SETTABLEKS                       R1 R0 K11 ["onSelectTopic"]
       27 NEWCLOSURE                       R1 P2
       28 CAPTURE                          VAL R0
       29 CAPTURE                          UPVAL U0
       30 SETTABLEKS                       R1 R0 K12 ["onJumpDialogAction"]
       32 NEWCLOSURE                       R1 P3
       33 CAPTURE                          VAL R0
       34 CAPTURE                          UPVAL U1
       35 SETTABLEKS                       R1 R0 K13 ["onAbsoluteSizeChanged"]
       37 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["onSelectTopic"]
        3 GETUPVAL                         R1 1
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_6:
        0 GETTABLEKS                       R2 R0 K0 ["props"]
        2 GETTABLEKS                       R3 R2 K1 ["Localization"]
        4 GETTABLEKS                       R4 R2 K2 ["Stylizer"]
        6 NEWTABLE                         R5 0 0
        8 GETUPVAL                         R6 0
        9 CALL                             R6 0 1
       10 GETTABLEKS                       R7 R2 K3 ["StepData"]
       12 GETTABLEKS                       R8 R7 K4 ["topics"]
       14 LOADNIL                          R9
       15 LOADNIL                          R10
       16 FORGPREP                         R8
       17 JUMPIFEQ                         R11 R1 ; [+2]
       19 LOADB                            R13 0 +1
       20 LOADB                            R13 1
       21 JUMPIFNOT                        R13 ; [+3]
       22 GETTABLEKS                       R14 R4 K5 ["SelectedTopicTextColor"]
       24 JUMP                             ; [+2]
       25 GETTABLEKS                       R14 R4 K6 ["TopicTextColor"]
       27 MOVE                             R16 R5
       28 GETUPVAL                         R17 1
       29 GETTABLEKS                       R17 R17 K7 ["createElement"]
       31 GETUPVAL                         R18 2
       32 DUPTABLE                         R19 K12 [{"Layout", "HorizontalAlignment", "Spacing", "Size"}]
       33 GETIMPORT                        R20 K16 [Enum.FillDirection.Horizontal]
       35 SETTABLEKS                       R20 R19 K8 ["Layout"]
       37 GETIMPORT                        R20 K18 [Enum.HorizontalAlignment.Left]
       39 SETTABLEKS                       R20 R19 K9 ["HorizontalAlignment"]
       41 GETTABLEKS                       R20 R4 K19 ["PaddingSmall"]
       43 SETTABLEKS                       R20 R19 K10 ["Spacing"]
       45 GETIMPORT                        R20 K22 [UDim2.new]
       47 LOADN                            R21 1
       48 LOADN                            R22 0
       49 LOADN                            R23 0
       50 GETTABLEKS                       R25 R4 K23 ["CircleSize"]
       52 GETTABLEKS                       R26 R4 K19 ["PaddingSmall"]
       54 ADD                              R24 R25 R26
       55 CALL                             R20 4 1
       56 SETTABLEKS                       R20 R19 K11 ["Size"]
       58 DUPTABLE                         R20 K26 [{"Number", "Title"}]
       59 GETUPVAL                         R21 1
       60 GETTABLEKS                       R21 R21 K7 ["createElement"]
       62 GETUPVAL                         R22 2
       63 DUPTABLE                         R23 K29 [{"BackgroundColor3", "Padding", "Size"}]
       64 GETTABLEKS                       R24 R4 K30 ["CircleColor"]
       66 SETTABLEKS                       R24 R23 K27 ["BackgroundColor3"]
       68 GETTABLEKS                       R24 R4 K19 ["PaddingSmall"]
       70 SETTABLEKS                       R24 R23 K28 ["Padding"]
       72 GETIMPORT                        R24 K32 [UDim2.fromOffset]
       74 GETTABLEKS                       R25 R4 K23 ["CircleSize"]
       76 GETTABLEKS                       R26 R4 K23 ["CircleSize"]
       78 CALL                             R24 2 1
       79 SETTABLEKS                       R24 R23 K11 ["Size"]
       81 DUPTABLE                         R24 K35 [{"Corner", "Text"}]
       82 GETUPVAL                         R25 1
       83 GETTABLEKS                       R25 R25 K7 ["createElement"]
       85 LOADK                            R26 K36 ["UICorner"]
       86 DUPTABLE                         R27 K38 [{"CornerRadius"}]
       87 GETIMPORT                        R28 K40 [UDim.new]
       89 LOADN                            R29 0
       90 GETTABLEKS                       R30 R4 K23 ["CircleSize"]
       92 CALL                             R28 2 1
       93 SETTABLEKS                       R28 R27 K37 ["CornerRadius"]
       95 CALL                             R25 2 1
       96 SETTABLEKS                       R25 R24 K33 ["Corner"]
       98 GETUPVAL                         R25 1
       99 GETTABLEKS                       R25 R25 K7 ["createElement"]
      101 GETUPVAL                         R26 3
      102 DUPTABLE                         R27 K46 [{"AnchorPoint", "AutomaticSize", "Font", "Position", "Text", "TextColor"}]
      103 GETIMPORT                        R28 K48 [Vector2.new]
      105 LOADK                            R29 K49 [0.5]
      106 LOADK                            R30 K49 [0.5]
      107 CALL                             R28 2 1
      108 SETTABLEKS                       R28 R27 K41 ["AnchorPoint"]
      110 GETIMPORT                        R28 K51 [Enum.AutomaticSize.XY]
      112 SETTABLEKS                       R28 R27 K42 ["AutomaticSize"]
      114 GETIMPORT                        R28 K53 [Enum.Font.SourceSansBold]
      116 SETTABLEKS                       R28 R27 K43 ["Font"]
      118 GETIMPORT                        R28 K55 [UDim2.fromScale]
      120 LOADK                            R29 K49 [0.5]
      121 LOADK                            R30 K49 [0.5]
      122 CALL                             R28 2 1
      123 SETTABLEKS                       R28 R27 K44 ["Position"]
      125 LOADK                            R28 K56 ["%d"]
      126 MOVE                             R30 R11
      127 NAMECALL                         R28 R28 K57 ["format"]
      129 CALL                             R28 2 1
      130 SETTABLEKS                       R28 R27 K34 ["Text"]
      132 SETTABLEKS                       R14 R27 K45 ["TextColor"]
      134 CALL                             R25 2 1
      135 SETTABLEKS                       R25 R24 K34 ["Text"]
      137 CALL                             R21 3 1
      138 SETTABLEKS                       R21 R20 K24 ["Number"]
      140 GETUPVAL                         R21 1
      141 GETTABLEKS                       R21 R21 K7 ["createElement"]
      143 GETUPVAL                         R22 4
      144 DUPTABLE                         R23 K65 [{["AutomaticSize"], ["Cursor"], ["Disabled"], ["DisabledTextColor"], ["OnClick"], ["LayoutOrder"], ["Style"] = "IconOnly", ["Text"], ["TextColor"]}]
      145 GETIMPORT                        R24 K51 [Enum.AutomaticSize.XY]
      147 SETTABLEKS                       R24 R23 K42 ["AutomaticSize"]
      149 JUMPIFNOT                        R13 ; [+2]
      150 LOADNIL                          R24
      151 JUMP                             ; [+1]
      152 LOADK                            R24 K66 ["PointingHand"]
      153 SETTABLEKS                       R24 R23 K58 ["Cursor"]
      155 SETTABLEKS                       R13 R23 K59 ["Disabled"]
      157 SETTABLEKS                       R14 R23 K60 ["DisabledTextColor"]
      159 NEWCLOSURE                       R24 P0
      160 CAPTURE                          VAL R0
      161 CAPTURE                          VAL R11
      162 SETTABLEKS                       R24 R23 K61 ["OnClick"]
      164 MOVE                             R24 R6
      165 CALL                             R24 0 1
      166 SETTABLEKS                       R24 R23 K62 ["LayoutOrder"]
      168 GETTABLEKS                       R26 R7 K67 ["id"]
      170 LOADK                            R28 K68 ["topic_"]
      171 MOVE                             R29 R12
      172 CONCAT                           R27 R28 R29
      173 NAMECALL                         R24 R3 K69 ["getText"]
      175 CALL                             R24 3 1
      176 SETTABLEKS                       R24 R23 K34 ["Text"]
      178 SETTABLEKS                       R14 R23 K45 ["TextColor"]
      180 CALL                             R21 2 1
      181 SETTABLEKS                       R21 R20 K25 ["Title"]
      183 CALL                             R17 3 -1
      184 FASTCALL                         TABLE_INSERT ; [+1]
      185 GETUPVAL                         R15 5
      186 CALL                             R15 -1 0
      187 FORGLOOP                         R8 2 ; [-171]
      189 RETURN                           R5 1

PROTO_7:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["onJumpDialogAction"]
        3 LOADK                            R1 K1 ["accept"]
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["onJumpDialogAction"]
        3 LOADK                            R1 K1 ["cancel"]
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_9:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R0 K1 ["state"]
        4 GETUPVAL                         R3 0
        5 CALL                             R3 0 1
        6 GETTABLEKS                       R4 R1 K2 ["Stylizer"]
        8 GETTABLEKS                       R5 R1 K3 ["Localization"]
       10 GETTABLEKS                       R6 R1 K4 ["StepData"]
       12 JUMPIF                           R6 ; [+7]
       13 GETTABLEKS                       R7 R1 K5 ["Widget"]
       15 LOADB                            R8 0
       16 SETTABLEKS                       R8 R7 K6 ["Enabled"]
       18 LOADNIL                          R7
       19 RETURN                           R7 1
       20 GETTABLEKS                       R7 R6 K7 ["step"]
       22 JUMPIF                           R7 ; [+7]
       23 GETTABLEKS                       R8 R1 K5 ["Widget"]
       25 LOADB                            R9 0
       26 SETTABLEKS                       R9 R8 K6 ["Enabled"]
       28 LOADNIL                          R8
       29 RETURN                           R8 1
       30 GETTABLEKS                       R9 R7 K8 ["kind"]
       32 JUMPIFEQKS                       R9 K9 ["Completed"] ; [+2]
       34 LOADB                            R8 0 +1
       35 LOADB                            R8 1
       36 GETTABLEKS                       R10 R7 K8 ["kind"]
       38 JUMPIFEQKS                       R10 K10 ["Skipped"] ; [+2]
       40 LOADB                            R9 0 +1
       41 LOADB                            R9 1
       42 OR                               R10 R8 R9
       43 GETUPVAL                         R11 1
       44 GETTABLEKS                       R11 R11 K11 ["createElement"]
       46 GETUPVAL                         R12 2
       47 DUPTABLE                         R13 K16 [{["HorizontalAlignment"], ["Layout"], ["Spacing"] = 20}]
       48 GETIMPORT                        R14 K19 [Enum.HorizontalAlignment.Left]
       50 SETTABLEKS                       R14 R13 K12 ["HorizontalAlignment"]
       52 GETIMPORT                        R14 K22 [Enum.FillDirection.Vertical]
       54 SETTABLEKS                       R14 R13 K13 ["Layout"]
       56 DUPTABLE                         R14 K25 [{"Title", "Text"}]
       57 GETUPVAL                         R15 1
       58 GETTABLEKS                       R15 R15 K11 ["createElement"]
       60 GETUPVAL                         R16 3
       61 DUPTABLE                         R17 K30 [{["AutomaticSize"], ["LayoutOrder"], ["Style"] = "Title", ["Text"], ["TextXAlignment"]}]
       62 GETIMPORT                        R18 K32 [Enum.AutomaticSize.XY]
       64 SETTABLEKS                       R18 R17 K26 ["AutomaticSize"]
       66 MOVE                             R18 R3
       67 CALL                             R18 0 1
       68 SETTABLEKS                       R18 R17 K27 ["LayoutOrder"]
       70 LOADK                            R20 K33 ["SkipDialog"]
       71 LOADK                            R21 K23 ["Title"]
       72 NAMECALL                         R18 R5 K34 ["getText"]
       74 CALL                             R18 3 1
       75 SETTABLEKS                       R18 R17 K24 ["Text"]
       77 GETIMPORT                        R18 K35 [Enum.TextXAlignment.Left]
       79 SETTABLEKS                       R18 R17 K29 ["TextXAlignment"]
       81 CALL                             R15 2 1
       82 SETTABLEKS                       R15 R14 K23 ["Title"]
       84 GETUPVAL                         R15 1
       85 GETTABLEKS                       R15 R15 K11 ["createElement"]
       87 GETUPVAL                         R16 3
       88 DUPTABLE                         R17 K39 [{["AutomaticSize"], ["LayoutOrder"], ["Size"], ["Text"], ["TextWrapped"] = True, ["TextXAlignment"]}]
       89 GETIMPORT                        R18 K41 [Enum.AutomaticSize.Y]
       91 SETTABLEKS                       R18 R17 K26 ["AutomaticSize"]
       93 MOVE                             R18 R3
       94 CALL                             R18 0 1
       95 SETTABLEKS                       R18 R17 K27 ["LayoutOrder"]
       97 GETIMPORT                        R18 K44 [UDim2.fromScale]
       99 LOADN                            R19 1
      100 LOADN                            R20 0
      101 CALL                             R18 2 1
      102 SETTABLEKS                       R18 R17 K36 ["Size"]
      104 LOADK                            R20 K33 ["SkipDialog"]
      105 LOADK                            R21 K24 ["Text"]
      106 NAMECALL                         R18 R5 K34 ["getText"]
      108 CALL                             R18 3 1
      109 SETTABLEKS                       R18 R17 K24 ["Text"]
      111 GETIMPORT                        R18 K35 [Enum.TextXAlignment.Left]
      113 SETTABLEKS                       R18 R17 K29 ["TextXAlignment"]
      115 CALL                             R15 2 1
      116 SETTABLEKS                       R15 R14 K24 ["Text"]
      118 CALL                             R11 3 1
      119 LOADNIL                          R12
      120 GETUPVAL                         R13 4
      121 JUMPIFNOT                        R13 ; [+86]
      122 GETTABLEKS                       R13 R2 K45 ["jumpToTopic"]
      124 JUMPIFEQKNIL                     R13 ; [+153]
      126 GETUPVAL                         R13 1
      127 GETTABLEKS                       R13 R13 K11 ["createElement"]
      129 GETUPVAL                         R14 5
      130 DUPTABLE                         R15 K58 [{["uri"], ["type"] = "Default", ["title"] = , ["windowTitle"], ["modal"] = True, ["width"] = 490, ["primaryAction"], ["secondaryAction"], ["escapeAction"]}]
      131 GETUPVAL                         R16 6
      132 SETTABLEKS                       R16 R15 K46 ["uri"]
      134 GETTABLEKS                       R18 R6 K59 ["id"]
      136 LOADK                            R19 K23 ["Title"]
      137 NAMECALL                         R16 R5 K34 ["getText"]
      139 CALL                             R16 3 1
      140 SETTABLEKS                       R16 R15 K51 ["windowTitle"]
      142 DUPTABLE                         R16 K62 [{"uri", "text", "onActivated"}]
      143 GETUPVAL                         R17 7
      144 SETTABLEKS                       R17 R16 K46 ["uri"]
      146 LOADK                            R19 K63 ["Tutorial"]
      147 LOADK                            R20 K64 ["Skip"]
      148 NAMECALL                         R17 R5 K34 ["getText"]
      150 CALL                             R17 3 1
      151 SETTABLEKS                       R17 R16 K60 ["text"]
      153 NEWCLOSURE                       R17 P0
      154 CAPTURE                          VAL R0
      155 SETTABLEKS                       R17 R16 K61 ["onActivated"]
      157 SETTABLEKS                       R16 R15 K55 ["primaryAction"]
      159 DUPTABLE                         R16 K62 [{"uri", "text", "onActivated"}]
      160 GETUPVAL                         R17 8
      161 SETTABLEKS                       R17 R16 K46 ["uri"]
      163 LOADK                            R19 K63 ["Tutorial"]
      164 LOADK                            R20 K65 ["Back"]
      165 NAMECALL                         R17 R5 K34 ["getText"]
      167 CALL                             R17 3 1
      168 SETTABLEKS                       R17 R16 K60 ["text"]
      170 NEWCLOSURE                       R17 P1
      171 CAPTURE                          VAL R0
      172 SETTABLEKS                       R17 R16 K61 ["onActivated"]
      174 SETTABLEKS                       R16 R15 K56 ["secondaryAction"]
      176 DUPTABLE                         R16 K67 [{"uri", "onClose"}]
      177 GETUPVAL                         R17 9
      178 SETTABLEKS                       R17 R16 K46 ["uri"]
      180 GETTABLEKS                       R17 R0 K68 ["onJumpDialogAction"]
      182 SETTABLEKS                       R17 R16 K66 ["onClose"]
      184 SETTABLEKS                       R16 R15 K57 ["escapeAction"]
      186 DUPTABLE                         R16 K70 [{"Content"}]
      187 GETUPVAL                         R17 1
      188 GETTABLEKS                       R17 R17 K11 ["createElement"]
      190 LOADK                            R18 K71 ["Frame"]
      191 DUPTABLE                         R19 K74 [{["BackgroundTransparency"] = 1, ["Size"]}]
      192 GETIMPORT                        R20 K76 [UDim2.new]
      194 LOADN                            R21 1
      195 LOADN                            R22 0
      196 LOADN                            R23 0
      197 LOADN                            R24 100
      198 CALL                             R20 4 1
      199 SETTABLEKS                       R20 R19 K36 ["Size"]
      201 MOVE                             R20 R11
      202 CALL                             R17 3 1
      203 SETTABLEKS                       R17 R16 K69 ["Content"]
      205 CALL                             R13 3 1
      206 MOVE                             R12 R13
      207 JUMP                             ; [+70]
      208 GETUPVAL                         R13 1
      209 GETTABLEKS                       R13 R13 K11 ["createElement"]
      211 GETUPVAL                         R14 10
      212 DUPTABLE                         R15 K83 [{["Buttons"], ["Enabled"], ["MinContentSize"], ["Modal"] = True, ["OnClose"], ["OnButtonPressed"], ["Size"], ["Style"] = "AcceptCancel", ["Title"]}]
      213 NEWTABLE                         R16 0 2
      215 DUPTABLE                         R17 K86 [{["Key"] = "accept", ["Text"]}]
      216 LOADK                            R20 K63 ["Tutorial"]
      217 LOADK                            R21 K64 ["Skip"]
      218 NAMECALL                         R18 R5 K34 ["getText"]
      220 CALL                             R18 3 1
      221 SETTABLEKS                       R18 R17 K24 ["Text"]
      223 DUPTABLE                         R18 K88 [{["Key"] = "cancel", ["Text"]}]
      224 LOADK                            R21 K63 ["Tutorial"]
      225 LOADK                            R22 K65 ["Back"]
      226 NAMECALL                         R19 R5 K34 ["getText"]
      228 CALL                             R19 3 1
      229 SETTABLEKS                       R19 R18 K24 ["Text"]
      231 SETLIST                          R16 R17 2 [1]
      233 SETTABLEKS                       R16 R15 K77 ["Buttons"]
      235 GETTABLEKS                       R17 R2 K45 ["jumpToTopic"]
      237 JUMPIFNOTEQKNIL                  R17 ; [+2]
      239 LOADB                            R16 0 +1
      240 LOADB                            R16 1
      241 SETTABLEKS                       R16 R15 K6 ["Enabled"]
      243 GETIMPORT                        R16 K90 [Vector2.new]
      245 LOADN                            R17 450
      246 LOADN                            R18 100
      247 CALL                             R16 2 1
      248 SETTABLEKS                       R16 R15 K78 ["MinContentSize"]
      250 GETTABLEKS                       R16 R0 K68 ["onJumpDialogAction"]
      252 SETTABLEKS                       R16 R15 K80 ["OnClose"]
      254 GETTABLEKS                       R16 R0 K68 ["onJumpDialogAction"]
      256 SETTABLEKS                       R16 R15 K81 ["OnButtonPressed"]
      258 GETIMPORT                        R16 K92 [UDim2.fromOffset]
      260 LOADN                            R17 450
      261 LOADN                            R18 100
      262 CALL                             R16 2 1
      263 SETTABLEKS                       R16 R15 K36 ["Size"]
      265 GETTABLEKS                       R18 R6 K59 ["id"]
      267 LOADK                            R19 K23 ["Title"]
      268 NAMECALL                         R16 R5 K34 ["getText"]
      270 CALL                             R16 3 1
      271 SETTABLEKS                       R16 R15 K23 ["Title"]
      273 DUPTABLE                         R16 K70 [{"Content"}]
      274 SETTABLEKS                       R11 R16 K69 ["Content"]
      276 CALL                             R13 3 1
      277 MOVE                             R12 R13
      278 GETUPVAL                         R13 1
      279 GETTABLEKS                       R13 R13 K11 ["createElement"]
      281 GETUPVAL                         R14 11
      282 DUPTABLE                         R15 K94 [{["ShouldRestore"] = True, ["Enabled"] = True, ["Title"], ["Widget"]}]
      283 GETTABLEKS                       R16 R1 K5 ["Widget"]
      285 GETTABLEKS                       R16 R16 K95 ["Name"]
      287 SETTABLEKS                       R16 R15 K23 ["Title"]
      289 GETTABLEKS                       R16 R1 K5 ["Widget"]
      291 SETTABLEKS                       R16 R15 K5 ["Widget"]
      293 DUPTABLE                         R16 K98 [{"Window", "Dialog"}]
      294 JUMPIFNOT                        R10 ; [+49]
      295 GETUPVAL                         R17 1
      296 GETTABLEKS                       R17 R17 K11 ["createElement"]
      298 GETUPVAL                         R18 12
      299 NEWTABLE                         R19 8 0
      301 GETTABLEKS                       R20 R4 K99 ["IconSize"]
      303 SETTABLEKS                       R20 R19 K99 ["IconSize"]
      305 GETTABLEKS                       R20 R4 K100 ["CheckmarkImage"]
      307 SETTABLEKS                       R20 R19 K101 ["Image"]
      309 MOVE                             R20 R3
      310 CALL                             R20 0 1
      311 SETTABLEKS                       R20 R19 K27 ["LayoutOrder"]
      313 JUMPIFNOT                        R9 ; [+3]
      314 GETTABLEKS                       R20 R7 K102 ["description"]
      316 JUMP                             ; [+11]
      317 GETTABLEKS                       R22 R6 K59 ["id"]
      319 LOADK                            R23 K103 ["%s_Compliment"]
      320 GETTABLEKS                       R25 R7 K59 ["id"]
      322 NAMECALL                         R23 R23 K104 ["format"]
      324 CALL                             R23 2 -1
      325 NAMECALL                         R20 R5 K34 ["getText"]
      327 CALL                             R20 -1 1
      328 SETTABLEKS                       R20 R19 K24 ["Text"]
      330 GETTABLEKS                       R20 R0 K105 ["complimentRef"]
      332 SETTABLEKS                       R20 R19 K106 ["PaneRef"]
      334 GETUPVAL                         R20 1
      335 GETTABLEKS                       R20 R20 K107 ["Change"]
      337 GETTABLEKS                       R20 R20 K108 ["AbsoluteSize"]
      339 GETTABLEKS                       R21 R0 K109 ["onAbsoluteSizeChanged"]
      341 SETTABLE                         R21 R19 R20
      342 CALL                             R17 2 1
      343 JUMP                             ; [+3]
      344 NAMECALL                         R17 R0 K110 ["renderWindow"]
      346 CALL                             R17 1 1
      347 SETTABLEKS                       R17 R16 K96 ["Window"]
      349 SETTABLEKS                       R12 R16 K97 ["Dialog"]
      351 CALL                             R13 3 -1
      352 RETURN                           R13 -1

PROTO_10:
        0 RETURN                           R0 0

PROTO_11:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R0 K1 ["state"]
        4 GETUPVAL                         R3 0
        5 CALL                             R3 0 1
        6 GETTABLEKS                       R4 R1 K2 ["StepData"]
        8 GETTABLEKS                       R5 R4 K3 ["step"]
       10 GETTABLEKS                       R6 R1 K4 ["Stylizer"]
       12 GETTABLEKS                       R7 R1 K5 ["Localization"]
       14 GETTABLEKS                       R10 R4 K6 ["id"]
       16 LOADK                            R12 K7 ["topic_"]
       17 GETTABLEKS                       R14 R4 K8 ["topics"]
       19 GETTABLEKS                       R15 R4 K9 ["topic"]
       21 GETTABLE                         R13 R14 R15
       22 CONCAT                           R11 R12 R13
       23 NAMECALL                         R8 R7 K10 ["getText"]
       25 CALL                             R8 3 1
       26 LOADK                            R11 K11 ["Tutorial"]
       27 LOADK                            R12 K12 ["TopicNumber"]
       28 NAMECALL                         R9 R7 K10 ["getText"]
       30 CALL                             R9 3 1
       31 GETTABLEKS                       R11 R4 K9 ["topic"]
       33 GETTABLEKS                       R13 R4 K8 ["topics"]
       35 LENGTH                           R12 R13
       36 NAMECALL                         R9 R9 K13 ["format"]
       38 CALL                             R9 3 1
       39 GETTABLEKS                       R10 R1 K14 ["PressedKeys"]
       41 GETTABLEKS                       R11 R4 K15 ["showNext"]
       43 LOADB                            R12 0
       44 GETTABLEKS                       R13 R4 K9 ["topic"]
       46 GETTABLEKS                       R15 R4 K8 ["topics"]
       48 LENGTH                           R14 R15
       49 JUMPIFNOTEQ                      R13 R14 ; [+9]
       51 GETTABLEKS                       R13 R4 K16 ["topicStep"]
       53 GETTABLEKS                       R14 R4 K17 ["topicStepCount"]
       55 JUMPIFEQ                         R13 R14 ; [+2]
       57 LOADB                            R12 0 +1
       58 LOADB                            R12 1
       59 LOADB                            R13 0
       60 GETTABLEKS                       R14 R4 K9 ["topic"]
       62 JUMPIFNOTEQKN                    R14 K18 [1] ; [+7]
       64 GETTABLEKS                       R14 R4 K16 ["topicStep"]
       66 JUMPIFEQKN                       R14 K18 [1] ; [+2]
       68 LOADB                            R13 0 +1
       69 LOADB                            R13 1
       70 GETUPVAL                         R14 1
       71 GETTABLEKS                       R14 R14 K19 ["createElement"]
       73 GETUPVAL                         R15 2
       74 NEWTABLE                         R16 16 0
       76 GETIMPORT                        R17 K23 [Enum.AutomaticSize.Y]
       78 SETTABLEKS                       R17 R16 K21 ["AutomaticSize"]
       80 GETIMPORT                        R17 K26 [Enum.FillDirection.Vertical]
       82 SETTABLEKS                       R17 R16 K27 ["Layout"]
       84 GETIMPORT                        R17 K30 [Enum.HorizontalAlignment.Left]
       86 SETTABLEKS                       R17 R16 K28 ["HorizontalAlignment"]
       88 GETIMPORT                        R17 K33 [Enum.VerticalAlignment.Top]
       90 SETTABLEKS                       R17 R16 K31 ["VerticalAlignment"]
       92 GETTABLEKS                       R17 R6 K34 ["Padding"]
       94 SETTABLEKS                       R17 R16 K34 ["Padding"]
       96 GETTABLEKS                       R17 R6 K34 ["Padding"]
       98 SETTABLEKS                       R17 R16 K35 ["Spacing"]
      100 LOADK                            R17 K36 ["Box"]
      101 SETTABLEKS                       R17 R16 K37 ["Style"]
      103 GETTABLEKS                       R17 R0 K38 ["windowRef"]
      105 SETTABLEKS                       R17 R16 K39 ["ref"]
      107 GETUPVAL                         R17 1
      108 GETTABLEKS                       R17 R17 K40 ["Change"]
      110 GETTABLEKS                       R17 R17 K41 ["AbsoluteSize"]
      112 GETTABLEKS                       R18 R0 K42 ["onAbsoluteSizeChanged"]
      114 SETTABLE                         R18 R16 R17
      115 DUPTABLE                         R17 K47 [{"Header", "Separator", "Scroller", "NavigationRow"}]
      116 GETUPVAL                         R18 1
      117 GETTABLEKS                       R18 R18 K19 ["createElement"]
      119 GETUPVAL                         R19 2
      120 DUPTABLE                         R20 K49 [{"AutomaticSize", "Layout", "HorizontalAlignment", "VerticalAlignment", "Spacing", "LayoutOrder"}]
      121 GETIMPORT                        R21 K23 [Enum.AutomaticSize.Y]
      123 SETTABLEKS                       R21 R20 K21 ["AutomaticSize"]
      125 GETIMPORT                        R21 K26 [Enum.FillDirection.Vertical]
      127 SETTABLEKS                       R21 R20 K27 ["Layout"]
      129 GETIMPORT                        R21 K30 [Enum.HorizontalAlignment.Left]
      131 SETTABLEKS                       R21 R20 K28 ["HorizontalAlignment"]
      133 GETIMPORT                        R21 K33 [Enum.VerticalAlignment.Top]
      135 SETTABLEKS                       R21 R20 K31 ["VerticalAlignment"]
      137 GETTABLEKS                       R21 R6 K50 ["PaddingSmall"]
      139 SETTABLEKS                       R21 R20 K35 ["Spacing"]
      141 MOVE                             R21 R3
      142 CALL                             R21 0 1
      143 SETTABLEKS                       R21 R20 K48 ["LayoutOrder"]
      145 DUPTABLE                         R21 K53 [{"Topbar", "TopicName"}]
      146 GETUPVAL                         R22 1
      147 GETTABLEKS                       R22 R22 K19 ["createElement"]
      149 GETUPVAL                         R23 2
      150 DUPTABLE                         R24 K54 [{"AutomaticSize", "LayoutOrder"}]
      151 GETIMPORT                        R25 K23 [Enum.AutomaticSize.Y]
      153 SETTABLEKS                       R25 R24 K21 ["AutomaticSize"]
      155 MOVE                             R25 R3
      156 CALL                             R25 0 1
      157 SETTABLEKS                       R25 R24 K48 ["LayoutOrder"]
      159 DUPTABLE                         R25 K56 [{"TopicNumber", "Controls"}]
      160 GETUPVAL                         R26 1
      161 GETTABLEKS                       R26 R26 K19 ["createElement"]
      163 GETUPVAL                         R27 3
      164 DUPTABLE                         R28 K61 [{["AutomaticSize"], ["Size"], ["Text"], ["TextXAlignment"], ["Style"] = "Label"}]
      165 GETIMPORT                        R29 K63 [Enum.AutomaticSize.X]
      167 SETTABLEKS                       R29 R28 K21 ["AutomaticSize"]
      169 GETIMPORT                        R29 K66 [UDim2.fromOffset]
      171 LOADN                            R30 0
      172 GETTABLEKS                       R32 R6 K67 ["IconSize"]
      174 GETTABLEKS                       R32 R32 K22 ["Y"]
      176 GETTABLEKS                       R32 R32 K68 ["Offset"]
      178 GETTABLEKS                       R33 R6 K50 ["PaddingSmall"]
      180 ADD                              R31 R32 R33
      181 CALL                             R29 2 1
      182 SETTABLEKS                       R29 R28 K57 ["Size"]
      184 SETTABLEKS                       R9 R28 K58 ["Text"]
      186 GETIMPORT                        R29 K69 [Enum.TextXAlignment.Left]
      188 SETTABLEKS                       R29 R28 K59 ["TextXAlignment"]
      190 CALL                             R26 2 1
      191 SETTABLEKS                       R26 R25 K12 ["TopicNumber"]
      193 GETUPVAL                         R26 1
      194 GETTABLEKS                       R26 R26 K19 ["createElement"]
      196 GETUPVAL                         R27 2
      197 DUPTABLE                         R28 K72 [{"AutomaticSize", "Size", "Position", "AnchorPoint", "Layout", "HorizontalAlignment", "Spacing"}]
      198 GETIMPORT                        R29 K63 [Enum.AutomaticSize.X]
      200 SETTABLEKS                       R29 R28 K21 ["AutomaticSize"]
      202 GETIMPORT                        R29 K66 [UDim2.fromOffset]
      204 LOADN                            R30 0
      205 GETTABLEKS                       R32 R6 K67 ["IconSize"]
      207 GETTABLEKS                       R32 R32 K22 ["Y"]
      209 GETTABLEKS                       R32 R32 K68 ["Offset"]
      211 GETTABLEKS                       R33 R6 K50 ["PaddingSmall"]
      213 ADD                              R31 R32 R33
      214 CALL                             R29 2 1
      215 SETTABLEKS                       R29 R28 K57 ["Size"]
      217 GETIMPORT                        R29 K74 [UDim2.fromScale]
      219 LOADN                            R30 1
      220 LOADN                            R31 0
      221 CALL                             R29 2 1
      222 SETTABLEKS                       R29 R28 K70 ["Position"]
      224 GETIMPORT                        R29 K77 [Vector2.new]
      226 LOADN                            R30 1
      227 LOADN                            R31 0
      228 CALL                             R29 2 1
      229 SETTABLEKS                       R29 R28 K71 ["AnchorPoint"]
      231 GETIMPORT                        R29 K79 [Enum.FillDirection.Horizontal]
      233 SETTABLEKS                       R29 R28 K27 ["Layout"]
      235 GETIMPORT                        R29 K81 [Enum.HorizontalAlignment.Right]
      237 SETTABLEKS                       R29 R28 K28 ["HorizontalAlignment"]
      239 GETTABLEKS                       R29 R6 K50 ["PaddingSmall"]
      241 SETTABLEKS                       R29 R28 K35 ["Spacing"]
      243 DUPTABLE                         R29 K84 [{"List", "Close"}]
      244 GETUPVAL                         R31 4
      245 NAMECALL                         R31 R31 K85 ["IsEdit"]
      247 CALL                             R31 1 1
      248 JUMPIFNOT                        R31 ; [+29]
      249 GETUPVAL                         R30 1
      250 GETTABLEKS                       R30 R30 K19 ["createElement"]
      252 GETUPVAL                         R31 5
      253 DUPTABLE                         R32 K91 [{["Cursor"] = "PointingHand", ["OnClick"], ["LayoutOrder"], ["LeftIcon"], ["Size"], ["Style"] = "IconOnly"}]
      254 GETTABLEKS                       R33 R0 K92 ["onToggleTopics"]
      256 SETTABLEKS                       R33 R32 K88 ["OnClick"]
      258 MOVE                             R33 R3
      259 CALL                             R33 0 1
      260 SETTABLEKS                       R33 R32 K48 ["LayoutOrder"]
      262 GETTABLEKS                       R34 R2 K93 ["showTopics"]
      264 JUMPIFNOT                        R34 ; [+3]
      265 GETTABLEKS                       R33 R6 K94 ["ListSelectedImage"]
      267 JUMP                             ; [+2]
      268 GETTABLEKS                       R33 R6 K95 ["ListImage"]
      270 SETTABLEKS                       R33 R32 K89 ["LeftIcon"]
      272 GETTABLEKS                       R33 R6 K67 ["IconSize"]
      274 SETTABLEKS                       R33 R32 K57 ["Size"]
      276 CALL                             R30 2 1
      277 JUMP                             ; [+1]
      278 LOADNIL                          R30
      279 SETTABLEKS                       R30 R29 K82 ["List"]
      281 GETUPVAL                         R30 1
      282 GETTABLEKS                       R30 R30 K19 ["createElement"]
      284 GETUPVAL                         R31 5
      285 DUPTABLE                         R32 K91 [{["Cursor"] = "PointingHand", ["OnClick"], ["LayoutOrder"], ["LeftIcon"], ["Size"], ["Style"] = "IconOnly"}]
      286 GETTABLEKS                       R33 R0 K0 ["props"]
      288 GETTABLEKS                       R33 R33 K96 ["OnQuit"]
      290 SETTABLEKS                       R33 R32 K88 ["OnClick"]
      292 MOVE                             R33 R3
      293 CALL                             R33 0 1
      294 SETTABLEKS                       R33 R32 K48 ["LayoutOrder"]
      296 GETTABLEKS                       R33 R6 K97 ["CloseImage"]
      298 SETTABLEKS                       R33 R32 K89 ["LeftIcon"]
      300 GETTABLEKS                       R33 R6 K67 ["IconSize"]
      302 SETTABLEKS                       R33 R32 K57 ["Size"]
      304 CALL                             R30 2 1
      305 SETTABLEKS                       R30 R29 K83 ["Close"]
      307 CALL                             R26 3 1
      308 SETTABLEKS                       R26 R25 K55 ["Controls"]
      310 CALL                             R22 3 1
      311 SETTABLEKS                       R22 R21 K51 ["Topbar"]
      313 GETUPVAL                         R22 1
      314 GETTABLEKS                       R22 R22 K19 ["createElement"]
      316 GETUPVAL                         R23 3
      317 DUPTABLE                         R24 K101 [{["AutomaticSize"], ["Size"], ["LayoutOrder"], ["Text"], ["TextXAlignment"], ["TextWrapped"] = True, ["Style"] = "Semibold"}]
      318 GETIMPORT                        R25 K23 [Enum.AutomaticSize.Y]
      320 SETTABLEKS                       R25 R24 K21 ["AutomaticSize"]
      322 GETIMPORT                        R25 K74 [UDim2.fromScale]
      324 LOADN                            R26 1
      325 LOADN                            R27 0
      326 CALL                             R25 2 1
      327 SETTABLEKS                       R25 R24 K57 ["Size"]
      329 MOVE                             R25 R3
      330 CALL                             R25 0 1
      331 SETTABLEKS                       R25 R24 K48 ["LayoutOrder"]
      333 SETTABLEKS                       R8 R24 K58 ["Text"]
      335 GETIMPORT                        R25 K69 [Enum.TextXAlignment.Left]
      337 SETTABLEKS                       R25 R24 K59 ["TextXAlignment"]
      339 CALL                             R22 2 1
      340 SETTABLEKS                       R22 R21 K52 ["TopicName"]
      342 CALL                             R18 3 1
      343 SETTABLEKS                       R18 R17 K43 ["Header"]
      345 GETUPVAL                         R18 1
      346 GETTABLEKS                       R18 R18 K19 ["createElement"]
      348 GETUPVAL                         R19 6
      349 DUPTABLE                         R20 K102 [{"LayoutOrder"}]
      350 MOVE                             R21 R3
      351 CALL                             R21 0 1
      352 SETTABLEKS                       R21 R20 K48 ["LayoutOrder"]
      354 CALL                             R18 2 1
      355 SETTABLEKS                       R18 R17 K44 ["Separator"]
      357 GETUPVAL                         R18 1
      358 GETTABLEKS                       R18 R18 K19 ["createElement"]
      360 GETUPVAL                         R19 2
      361 DUPTABLE                         R20 K104 [{["AutomaticSize"], ["HorizontalAlignment"], ["Layout"], ["LayoutOrder"], ["Padding"] = 0, ["Spacing"]}]
      362 GETIMPORT                        R21 K23 [Enum.AutomaticSize.Y]
      364 SETTABLEKS                       R21 R20 K21 ["AutomaticSize"]
      366 GETIMPORT                        R21 K30 [Enum.HorizontalAlignment.Left]
      368 SETTABLEKS                       R21 R20 K28 ["HorizontalAlignment"]
      370 GETIMPORT                        R21 K26 [Enum.FillDirection.Vertical]
      372 SETTABLEKS                       R21 R20 K27 ["Layout"]
      374 MOVE                             R21 R3
      375 CALL                             R21 0 1
      376 SETTABLEKS                       R21 R20 K48 ["LayoutOrder"]
      378 GETIMPORT                        R21 K106 [UDim.new]
      380 LOADN                            R22 0
      381 GETTABLEKS                       R23 R6 K34 ["Padding"]
      383 CALL                             R21 2 1
      384 SETTABLEKS                       R21 R20 K35 ["Spacing"]
      386 GETTABLEKS                       R22 R2 K93 ["showTopics"]
      388 JUMPIFNOT                        R22 ; [+6]
      389 GETTABLEKS                       R23 R4 K9 ["topic"]
      391 NAMECALL                         R21 R0 K107 ["getTopicList"]
      393 CALL                             R21 2 1
      394 JUMP                             ; [+85]
      395 DUPTABLE                         R21 K111 [{"StepTitle", "StepDescription", "Keys"}]
      396 GETTABLEKS                       R23 R5 K112 ["title"]
      398 JUMPIFNOT                        R23 ; [+30]
      399 GETUPVAL                         R22 1
      400 GETTABLEKS                       R22 R22 K19 ["createElement"]
      402 GETUPVAL                         R23 3
      403 DUPTABLE                         R24 K114 [{["AutomaticSize"], ["TextXAlignment"], ["TextWrapped"] = True, ["Size"], ["LayoutOrder"], ["Style"] = "Title", ["Text"]}]
      404 GETIMPORT                        R25 K23 [Enum.AutomaticSize.Y]
      406 SETTABLEKS                       R25 R24 K21 ["AutomaticSize"]
      408 GETIMPORT                        R25 K69 [Enum.TextXAlignment.Left]
      410 SETTABLEKS                       R25 R24 K59 ["TextXAlignment"]
      412 GETIMPORT                        R25 K74 [UDim2.fromScale]
      414 LOADN                            R26 1
      415 LOADN                            R27 0
      416 CALL                             R25 2 1
      417 SETTABLEKS                       R25 R24 K57 ["Size"]
      419 MOVE                             R25 R3
      420 CALL                             R25 0 1
      421 SETTABLEKS                       R25 R24 K48 ["LayoutOrder"]
      423 GETTABLEKS                       R25 R5 K112 ["title"]
      425 SETTABLEKS                       R25 R24 K58 ["Text"]
      427 CALL                             R22 2 1
      428 JUMP                             ; [+1]
      429 LOADNIL                          R22
      430 SETTABLEKS                       R22 R21 K108 ["StepTitle"]
      432 GETUPVAL                         R22 1
      433 GETTABLEKS                       R22 R22 K19 ["createElement"]
      435 GETUPVAL                         R23 3
      436 DUPTABLE                         R24 K116 [{["AutomaticSize"], ["LayoutOrder"], ["RichText"] = True, ["Size"], ["Text"], ["TextWrapped"] = True, ["TextXAlignment"]}]
      437 GETIMPORT                        R25 K23 [Enum.AutomaticSize.Y]
      439 SETTABLEKS                       R25 R24 K21 ["AutomaticSize"]
      441 MOVE                             R25 R3
      442 CALL                             R25 0 1
      443 SETTABLEKS                       R25 R24 K48 ["LayoutOrder"]
      445 GETIMPORT                        R25 K74 [UDim2.fromScale]
      447 LOADN                            R26 1
      448 LOADN                            R27 0
      449 CALL                             R25 2 1
      450 SETTABLEKS                       R25 R24 K57 ["Size"]
      452 GETTABLEKS                       R25 R5 K117 ["description"]
      454 SETTABLEKS                       R25 R24 K58 ["Text"]
      456 GETIMPORT                        R25 K69 [Enum.TextXAlignment.Left]
      458 SETTABLEKS                       R25 R24 K59 ["TextXAlignment"]
      460 CALL                             R22 2 1
      461 SETTABLEKS                       R22 R21 K109 ["StepDescription"]
      463 JUMPIFNOT                        R10 ; [+13]
      464 GETUPVAL                         R22 1
      465 GETTABLEKS                       R22 R22 K19 ["createElement"]
      467 GETUPVAL                         R23 7
      468 DUPTABLE                         R24 K118 [{"LayoutOrder", "PressedKeys"}]
      469 MOVE                             R25 R3
      470 CALL                             R25 0 1
      471 SETTABLEKS                       R25 R24 K48 ["LayoutOrder"]
      473 SETTABLEKS                       R10 R24 K14 ["PressedKeys"]
      475 CALL                             R22 2 1
      476 JUMP                             ; [+1]
      477 LOADNIL                          R22
      478 SETTABLEKS                       R22 R21 K110 ["Keys"]
      480 CALL                             R18 3 1
      481 SETTABLEKS                       R18 R17 K45 ["Scroller"]
      483 GETUPVAL                         R19 4
      484 NAMECALL                         R19 R19 K85 ["IsEdit"]
      486 CALL                             R19 1 1
      487 JUMPIFNOT                        R19 ; [+162]
      488 GETUPVAL                         R18 1
      489 GETTABLEKS                       R18 R18 K19 ["createElement"]
      491 GETUPVAL                         R19 2
      492 DUPTABLE                         R20 K54 [{"AutomaticSize", "LayoutOrder"}]
      493 GETIMPORT                        R21 K23 [Enum.AutomaticSize.Y]
      495 SETTABLEKS                       R21 R20 K21 ["AutomaticSize"]
      497 MOVE                             R21 R3
      498 CALL                             R21 0 1
      499 SETTABLEKS                       R21 R20 K48 ["LayoutOrder"]
      501 DUPTABLE                         R21 K122 [{"Back", "PaginationDots", "Next"}]
      502 JUMPIF                           R13 ; [+26]
      503 GETUPVAL                         R22 1
      504 GETTABLEKS                       R22 R22 K19 ["createElement"]
      506 GETUPVAL                         R23 5
      507 DUPTABLE                         R24 K124 [{["AutomaticSize"], ["Cursor"] = "PointingHand", ["OnClick"], ["LayoutOrder"], ["Style"] = "Link", ["Text"]}]
      508 GETIMPORT                        R25 K126 [Enum.AutomaticSize.XY]
      510 SETTABLEKS                       R25 R24 K21 ["AutomaticSize"]
      512 GETTABLEKS                       R25 R1 K127 ["OnBack"]
      514 SETTABLEKS                       R25 R24 K88 ["OnClick"]
      516 MOVE                             R25 R3
      517 CALL                             R25 0 1
      518 SETTABLEKS                       R25 R24 K48 ["LayoutOrder"]
      520 LOADK                            R27 K11 ["Tutorial"]
      521 LOADK                            R28 K119 ["Back"]
      522 NAMECALL                         R25 R7 K10 ["getText"]
      524 CALL                             R25 3 1
      525 SETTABLEKS                       R25 R24 K58 ["Text"]
      527 CALL                             R22 2 1
      528 JUMP                             ; [+1]
      529 LOADNIL                          R22
      530 SETTABLEKS                       R22 R21 K119 ["Back"]
      532 GETUPVAL                         R22 1
      533 GETTABLEKS                       R22 R22 K19 ["createElement"]
      535 GETUPVAL                         R23 2
      536 DUPTABLE                         R24 K128 [{"AnchorPoint", "HorizontalAlignment", "Layout", "Position", "VerticalAlignment"}]
      537 GETIMPORT                        R25 K77 [Vector2.new]
      539 LOADK                            R26 K129 [0.5]
      540 LOADK                            R27 K129 [0.5]
      541 CALL                             R25 2 1
      542 SETTABLEKS                       R25 R24 K71 ["AnchorPoint"]
      544 GETIMPORT                        R25 K131 [Enum.HorizontalAlignment.Center]
      546 SETTABLEKS                       R25 R24 K28 ["HorizontalAlignment"]
      548 GETIMPORT                        R25 K79 [Enum.FillDirection.Horizontal]
      550 SETTABLEKS                       R25 R24 K27 ["Layout"]
      552 GETIMPORT                        R25 K74 [UDim2.fromScale]
      554 LOADK                            R26 K129 [0.5]
      555 LOADK                            R27 K129 [0.5]
      556 CALL                             R25 2 1
      557 SETTABLEKS                       R25 R24 K70 ["Position"]
      559 GETIMPORT                        R25 K132 [Enum.VerticalAlignment.Center]
      561 SETTABLEKS                       R25 R24 K31 ["VerticalAlignment"]
      563 DUPTABLE                         R25 K134 [{"Child"}]
      564 GETUPVAL                         R26 1
      565 GETTABLEKS                       R26 R26 K19 ["createElement"]
      567 GETUPVAL                         R27 8
      568 DUPTABLE                         R28 K138 [{"Count", "OnSelected", "SelectedIndex"}]
      569 GETTABLEKS                       R29 R4 K17 ["topicStepCount"]
      571 SETTABLEKS                       R29 R28 K135 ["Count"]
      573 DUPCLOSURE                       R29 K139 [PROTO_10]
      574 SETTABLEKS                       R29 R28 K136 ["OnSelected"]
      576 GETTABLEKS                       R29 R4 K16 ["topicStep"]
      578 SETTABLEKS                       R29 R28 K137 ["SelectedIndex"]
      580 CALL                             R26 2 1
      581 SETTABLEKS                       R26 R25 K133 ["Child"]
      583 CALL                             R22 3 1
      584 SETTABLEKS                       R22 R21 K120 ["PaginationDots"]
      586 GETUPVAL                         R22 1
      587 GETTABLEKS                       R22 R22 K19 ["createElement"]
      589 GETUPVAL                         R23 5
      590 DUPTABLE                         R24 K140 [{["AnchorPoint"], ["AutomaticSize"], ["Cursor"] = "PointingHand", ["LayoutOrder"], ["OnClick"], ["Position"], ["Style"], ["Text"]}]
      591 GETIMPORT                        R25 K77 [Vector2.new]
      593 LOADN                            R26 1
      594 LOADN                            R27 0
      595 CALL                             R25 2 1
      596 SETTABLEKS                       R25 R24 K71 ["AnchorPoint"]
      598 GETIMPORT                        R25 K126 [Enum.AutomaticSize.XY]
      600 SETTABLEKS                       R25 R24 K21 ["AutomaticSize"]
      602 MOVE                             R25 R3
      603 CALL                             R25 0 1
      604 SETTABLEKS                       R25 R24 K48 ["LayoutOrder"]
      606 GETTABLEKS                       R25 R1 K141 ["OnNext"]
      608 SETTABLEKS                       R25 R24 K88 ["OnClick"]
      610 GETIMPORT                        R25 K74 [UDim2.fromScale]
      612 LOADN                            R26 1
      613 LOADN                            R27 0
      614 CALL                             R25 2 1
      615 SETTABLEKS                       R25 R24 K70 ["Position"]
      617 JUMPIF                           R12 ; [+1]
      618 JUMPIFNOT                        R11 ; [+2]
      619 LOADK                            R25 K142 ["Primary"]
      620 JUMP                             ; [+1]
      621 LOADK                            R25 K123 ["Link"]
      622 SETTABLEKS                       R25 R24 K37 ["Style"]
      624 JUMPIFNOT                        R12 ; [+6]
      625 LOADK                            R27 K143 ["Plugin"]
      626 LOADK                            R28 K144 ["Finish"]
      627 NAMECALL                         R25 R7 K10 ["getText"]
      629 CALL                             R25 3 1
      630 JUMP                             ; [+12]
      631 JUMPIFNOT                        R11 ; [+6]
      632 LOADK                            R27 K143 ["Plugin"]
      633 LOADK                            R28 K121 ["Next"]
      634 NAMECALL                         R25 R7 K10 ["getText"]
      636 CALL                             R25 3 1
      637 JUMP                             ; [+5]
      638 LOADK                            R27 K11 ["Tutorial"]
      639 LOADK                            R28 K145 ["Skip"]
      640 NAMECALL                         R25 R7 K10 ["getText"]
      642 CALL                             R25 3 1
      643 SETTABLEKS                       R25 R24 K58 ["Text"]
      645 CALL                             R22 2 1
      646 SETTABLEKS                       R22 R21 K121 ["Next"]
      648 CALL                             R18 3 1
      649 JUMP                             ; [+1]
      650 LOADNIL                          R18
      651 SETTABLEKS                       R18 R17 K46 ["NavigationRow"]
      653 CALL                             R14 3 -1
      654 RETURN                           R14 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["RunService"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [script]
        9 GETTABLEKS                       R1 R1 K6 ["Parent"]
       11 GETTABLEKS                       R1 R1 K6 ["Parent"]
       13 GETTABLEKS                       R1 R1 K6 ["Parent"]
       15 GETIMPORT                        R2 K8 [require]
       17 GETTABLEKS                       R3 R1 K9 ["Packages"]
       19 GETTABLEKS                       R3 R3 K10 ["React"]
       21 CALL                             R2 1 1
       22 GETIMPORT                        R3 K8 [require]
       24 GETTABLEKS                       R4 R1 K9 ["Packages"]
       26 GETTABLEKS                       R4 R4 K11 ["Framework"]
       28 CALL                             R3 1 1
       29 GETIMPORT                        R4 K8 [require]
       31 GETTABLEKS                       R5 R1 K9 ["Packages"]
       33 GETTABLEKS                       R5 R5 K12 ["StudioFoundation"]
       35 CALL                             R4 1 1
       36 GETTABLEKS                       R5 R4 K13 ["Components"]
       38 GETTABLEKS                       R5 R5 K14 ["Dialog"]
       40 GETTABLEKS                       R6 R4 K15 ["Util"]
       42 GETTABLEKS                       R6 R6 K16 ["StudioUri"]
       44 GETTABLEKS                       R7 R3 K17 ["ContextServices"]
       46 GETTABLEKS                       R8 R7 K18 ["withContext"]
       48 GETTABLEKS                       R9 R7 K19 ["Stylizer"]
       50 GETTABLEKS                       R10 R7 K20 ["Localization"]
       52 GETIMPORT                        R11 K8 [require]
       54 GETTABLEKS                       R12 R1 K21 ["Src"]
       56 GETTABLEKS                       R12 R12 K15 ["Util"]
       58 GETTABLEKS                       R12 R12 K22 ["TutorialTypes"]
       60 CALL                             R11 1 1
       61 GETTABLEKS                       R12 R3 K23 ["UI"]
       63 GETTABLEKS                       R13 R12 K24 ["DockWidget"]
       65 GETTABLEKS                       R14 R12 K25 ["IconButton"]
       67 GETTABLEKS                       R15 R12 K26 ["PaginationDots"]
       69 GETTABLEKS                       R16 R12 K27 ["Pane"]
       71 GETTABLEKS                       R17 R12 K28 ["StyledDialog"]
       73 GETTABLEKS                       R18 R12 K29 ["Separator"]
       75 GETTABLEKS                       R19 R12 K30 ["TextLabel"]
       77 GETIMPORT                        R20 K8 [require]
       79 GETTABLEKS                       R21 R1 K21 ["Src"]
       81 GETTABLEKS                       R21 R21 K13 ["Components"]
       83 GETTABLEKS                       R21 R21 K31 ["Compliment"]
       85 CALL                             R20 1 1
       86 GETIMPORT                        R21 K8 [require]
       88 GETTABLEKS                       R22 R1 K21 ["Src"]
       90 GETTABLEKS                       R22 R22 K13 ["Components"]
       92 GETTABLEKS                       R22 R22 K32 ["HintKeys"]
       94 CALL                             R21 1 1
       95 GETIMPORT                        R22 K8 [require]
       97 GETTABLEKS                       R23 R1 K21 ["Src"]
       99 GETTABLEKS                       R23 R23 K15 ["Util"]
      101 GETTABLEKS                       R23 R23 K33 ["counter"]
      103 CALL                             R22 1 1
      104 GETIMPORT                        R23 K8 [require]
      106 GETTABLEKS                       R24 R1 K9 ["Packages"]
      108 GETTABLEKS                       R24 R24 K34 ["Dash"]
      110 CALL                             R23 1 1
      111 GETTABLEKS                       R24 R23 K35 ["join"]
      113 GETIMPORT                        R25 K8 [require]
      115 GETTABLEKS                       R26 R1 K21 ["Src"]
      117 GETTABLEKS                       R26 R26 K36 ["Flags"]
      119 GETTABLEKS                       R26 R26 K37 ["getFFlagTutorialsMigrateStyledDialog"]
      121 CALL                             R25 1 1
      122 CALL                             R25 0 1
      123 GETTABLEKS                       R26 R6 K38 ["fromWidget"]
      125 LOADK                            R27 K39 ["Tutorials"]
      126 LOADK                            R28 K40 ["JumpToTopic"]
      127 CALL                             R26 2 1
      128 GETTABLEKS                       R27 R6 K41 ["child"]
      130 MOVE                             R28 R26
      131 LOADK                            R29 K42 ["accept"]
      132 CALL                             R27 2 1
      133 GETTABLEKS                       R28 R6 K41 ["child"]
      135 MOVE                             R29 R26
      136 LOADK                            R30 K43 ["cancel"]
      137 CALL                             R28 2 1
      138 GETTABLEKS                       R29 R6 K41 ["child"]
      140 MOVE                             R30 R26
      141 LOADK                            R31 K44 ["Escape"]
      142 CALL                             R29 2 1
      143 GETIMPORT                        R30 K47 [table.insert]
      145 GETTABLEKS                       R31 R2 K48 ["PureComponent"]
      147 LOADK                            R33 K49 ["TourWidget"]
      148 NAMECALL                         R31 R31 K50 ["extend"]
      150 CALL                             R31 2 1
      151 DUPCLOSURE                       R32 K51 [PROTO_4]
      152 CAPTURE                          VAL R2
      153 CAPTURE                          VAL R24
      154 SETTABLEKS                       R32 R31 K52 ["init"]
      156 DUPCLOSURE                       R32 K53 [PROTO_6]
      157 CAPTURE                          VAL R22
      158 CAPTURE                          VAL R2
      159 CAPTURE                          VAL R16
      160 CAPTURE                          VAL R19
      161 CAPTURE                          VAL R14
      162 CAPTURE                          VAL R30
      163 SETTABLEKS                       R32 R31 K54 ["getTopicList"]
      165 DUPCLOSURE                       R32 K55 [PROTO_9]
      166 CAPTURE                          VAL R22
      167 CAPTURE                          VAL R2
      168 CAPTURE                          VAL R16
      169 CAPTURE                          VAL R19
      170 CAPTURE                          VAL R25
      171 CAPTURE                          VAL R5
      172 CAPTURE                          VAL R26
      173 CAPTURE                          VAL R27
      174 CAPTURE                          VAL R28
      175 CAPTURE                          VAL R29
      176 CAPTURE                          VAL R17
      177 CAPTURE                          VAL R13
      178 CAPTURE                          VAL R20
      179 SETTABLEKS                       R32 R31 K56 ["render"]
      181 DUPCLOSURE                       R32 K57 [PROTO_11]
      182 CAPTURE                          VAL R22
      183 CAPTURE                          VAL R2
      184 CAPTURE                          VAL R16
      185 CAPTURE                          VAL R19
      186 CAPTURE                          VAL R0
      187 CAPTURE                          VAL R14
      188 CAPTURE                          VAL R18
      189 CAPTURE                          VAL R21
      190 CAPTURE                          VAL R15
      191 SETTABLEKS                       R32 R31 K58 ["renderWindow"]
      193 MOVE                             R32 R8
      194 DUPTABLE                         R33 K59 [{"Localization", "Stylizer"}]
      195 SETTABLEKS                       R10 R33 K20 ["Localization"]
      197 SETTABLEKS                       R9 R33 K19 ["Stylizer"]
      199 CALL                             R32 1 1
      200 MOVE                             R33 R31
      201 CALL                             R32 1 1
      202 MOVE                             R31 R32
      203 RETURN                           R31 1
