PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["props"]
        3 JUMPIFNOTEQKB                    R0 TRUE ; [+8]
        5 GETTABLEKS                       R2 R1 K1 ["ConfirmationKey"]
        7 GETTABLEKS                       R3 R1 K2 ["OnAccepted"]
        9 MOVE                             R4 R2
       10 CALL                             R3 1 0
       11 RETURN                           R0 0
       12 GETTABLEKS                       R2 R1 K3 ["OnCanceled"]
       14 CALL                             R2 0 0
       15 RETURN                           R0 0

PROTO_1:
        0 NEWCLOSURE                       R1 P0
        1 CAPTURE                          VAL R0
        2 SETTABLEKS                       R1 R0 K0 ["onButtonPressed"]
        4 RETURN                           R0 0

PROTO_2:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Stylizer"]
        4 GETTABLEKS                       R3 R2 K2 ["publishAsset"]
        6 GETTABLEKS                       R4 R1 K3 ["AcceptText"]
        8 GETTABLEKS                       R5 R1 K4 ["CancelText"]
       10 GETTABLEKS                       R6 R1 K5 ["Description"]
       12 GETTABLEKS                       R7 R1 K6 ["Enabled"]
       14 GETTABLEKS                       R8 R1 K7 ["Heading"]
       16 GETTABLEKS                       R9 R1 K8 ["OnCanceled"]
       18 GETTABLEKS                       R10 R1 K9 ["Title"]
       20 GETUPVAL                         R11 0
       21 GETTABLEKS                       R11 R11 K10 ["new"]
       23 CALL                             R11 0 1
       24 GETUPVAL                         R13 1
       25 CALL                             R13 0 1
       26 JUMPIFNOT                        R13 ; [+20]
       27 DUPTABLE                         R12 K13 [{"DialogComponent", "DialogUri"}]
       28 GETUPVAL                         R13 2
       29 SETTABLEKS                       R13 R12 K11 ["DialogComponent"]
       31 GETUPVAL                         R13 3
       32 GETTABLEKS                       R13 R13 K14 ["join"]
       34 GETTABLEKS                       R14 R1 K15 ["Plugin"]
       36 NAMECALL                         R14 R14 K16 ["get"]
       38 CALL                             R14 1 1
       39 NAMECALL                         R14 R14 K17 ["GetUri"]
       41 CALL                             R14 1 1
       42 DUPTABLE                         R15 K22 [{["Category"] = "Widget", ["ItemId"] = "Dialog/WarningDialog"}]
       43 CALL                             R13 2 1
       44 SETTABLEKS                       R13 R12 K12 ["DialogUri"]
       46 JUMP                             ; [+1]
       47 LOADNIL                          R12
       48 GETUPVAL                         R13 4
       49 GETTABLEKS                       R13 R13 K23 ["createElement"]
       51 GETUPVAL                         R14 5
       52 DUPTABLE                         R15 K33 [{["Buttons"], ["Enabled"], ["MigrateToStudioFoundation"], ["MinContentSize"], ["Modal"] = True, ["OnButtonPressed"], ["OnClose"], ["Style"] = "AssetConfigWarningDialog", ["Title"]}]
       53 NEWTABLE                         R16 0 2
       55 DUPTABLE                         R17 K37 [{["Key"] = False, ["Text"]}]
       56 SETTABLEKS                       R5 R17 K36 ["Text"]
       58 DUPTABLE                         R18 K38 [{["Key"] = True, ["Text"]}]
       59 SETTABLEKS                       R4 R18 K36 ["Text"]
       61 SETLIST                          R16 R17 2 [1]
       63 SETTABLEKS                       R16 R15 K24 ["Buttons"]
       65 JUMPIFEQKB                       R7 TRUE ; [+2]
       67 LOADB                            R16 0 +1
       68 LOADB                            R16 1
       69 SETTABLEKS                       R16 R15 K6 ["Enabled"]
       71 SETTABLEKS                       R12 R15 K25 ["MigrateToStudioFoundation"]
       73 GETUPVAL                         R16 6
       74 SETTABLEKS                       R16 R15 K26 ["MinContentSize"]
       76 GETTABLEKS                       R16 R0 K39 ["onButtonPressed"]
       78 SETTABLEKS                       R16 R15 K29 ["OnButtonPressed"]
       80 SETTABLEKS                       R9 R15 K30 ["OnClose"]
       82 SETTABLEKS                       R10 R15 K9 ["Title"]
       84 DUPTABLE                         R16 K41 [{"Contents"}]
       85 GETUPVAL                         R17 4
       86 GETTABLEKS                       R17 R17 K23 ["createElement"]
       88 GETUPVAL                         R18 7
       89 DUPTABLE                         R19 K47 [{["HorizontalAlignment"], ["Layout"], ["Spacing"] = 20, ["Size"]}]
       90 GETIMPORT                        R20 K50 [Enum.HorizontalAlignment.Left]
       92 SETTABLEKS                       R20 R19 K42 ["HorizontalAlignment"]
       94 GETIMPORT                        R20 K53 [Enum.FillDirection.Horizontal]
       96 SETTABLEKS                       R20 R19 K43 ["Layout"]
       98 GETIMPORT                        R20 K56 [UDim2.fromScale]
      100 LOADN                            R21 1
      101 LOADN                            R22 1
      102 CALL                             R20 2 1
      103 SETTABLEKS                       R20 R19 K46 ["Size"]
      105 DUPTABLE                         R20 K59 [{"Icon", "RightContents"}]
      106 GETUPVAL                         R21 4
      107 GETTABLEKS                       R21 R21 K23 ["createElement"]
      109 LOADK                            R22 K60 ["ImageLabel"]
      110 DUPTABLE                         R23 K66 [{["LayoutOrder"] = 1, ["BackgroundTransparency"] = 1, ["Image"], ["ImageColor3"], ["Size"]}]
      111 GETUPVAL                         R24 8
      112 GETTABLEKS                       R24 R24 K67 ["WARNING_ICON"]
      114 SETTABLEKS                       R24 R23 K64 ["Image"]
      116 GETTABLEKS                       R24 R3 K68 ["warningIconColor"]
      118 SETTABLEKS                       R24 R23 K65 ["ImageColor3"]
      120 GETIMPORT                        R24 K70 [UDim2.fromOffset]
      122 LOADN                            R25 50
      123 LOADN                            R26 50
      124 CALL                             R24 2 1
      125 SETTABLEKS                       R24 R23 K46 ["Size"]
      127 CALL                             R21 2 1
      128 SETTABLEKS                       R21 R20 K57 ["Icon"]
      130 GETUPVAL                         R21 4
      131 GETTABLEKS                       R21 R21 K23 ["createElement"]
      133 GETUPVAL                         R22 7
      134 DUPTABLE                         R23 K74 [{["Layout"], ["LayoutOrder"] = 2, ["Spacing"] = 5, ["Size"], ["VerticalAlignment"]}]
      135 GETIMPORT                        R24 K76 [Enum.FillDirection.Vertical]
      137 SETTABLEKS                       R24 R23 K43 ["Layout"]
      139 GETIMPORT                        R24 K77 [UDim2.new]
      141 LOADN                            R25 1
      142 LOADN                            R26 -50
      143 LOADN                            R27 1
      144 LOADN                            R28 0
      145 CALL                             R24 4 1
      146 SETTABLEKS                       R24 R23 K46 ["Size"]
      148 GETIMPORT                        R24 K79 [Enum.VerticalAlignment.Top]
      150 SETTABLEKS                       R24 R23 K73 ["VerticalAlignment"]
      152 DUPTABLE                         R24 K80 [{"Heading", "Description"}]
      153 GETUPVAL                         R25 4
      154 GETTABLEKS                       R25 R25 K23 ["createElement"]
      156 GETUPVAL                         R26 9
      157 DUPTABLE                         R27 K85 [{["AutomaticSize"], ["LayoutOrder"], ["Size"], ["Font"], ["Text"], ["TextWrapped"] = True, ["TextXAlignment"]}]
      158 GETIMPORT                        R28 K87 [Enum.AutomaticSize.Y]
      160 SETTABLEKS                       R28 R27 K81 ["AutomaticSize"]
      162 NAMECALL                         R28 R11 K88 ["getNextOrder"]
      164 CALL                             R28 1 1
      165 SETTABLEKS                       R28 R27 K61 ["LayoutOrder"]
      167 GETIMPORT                        R28 K56 [UDim2.fromScale]
      169 LOADN                            R29 1
      170 LOADN                            R30 0
      171 CALL                             R28 2 1
      172 SETTABLEKS                       R28 R27 K46 ["Size"]
      174 GETUPVAL                         R28 10
      175 GETTABLEKS                       R28 R28 K89 ["FONT_BOLD"]
      177 SETTABLEKS                       R28 R27 K82 ["Font"]
      179 SETTABLEKS                       R8 R27 K36 ["Text"]
      181 GETIMPORT                        R28 K90 [Enum.TextXAlignment.Left]
      183 SETTABLEKS                       R28 R27 K84 ["TextXAlignment"]
      185 CALL                             R25 2 1
      186 SETTABLEKS                       R25 R24 K7 ["Heading"]
      188 GETUPVAL                         R25 4
      189 GETTABLEKS                       R25 R25 K23 ["createElement"]
      191 GETUPVAL                         R26 9
      192 DUPTABLE                         R27 K91 [{["AutomaticSize"], ["LayoutOrder"], ["Size"], ["Text"], ["TextWrapped"] = True, ["TextXAlignment"]}]
      193 GETIMPORT                        R28 K87 [Enum.AutomaticSize.Y]
      195 SETTABLEKS                       R28 R27 K81 ["AutomaticSize"]
      197 NAMECALL                         R28 R11 K88 ["getNextOrder"]
      199 CALL                             R28 1 1
      200 SETTABLEKS                       R28 R27 K61 ["LayoutOrder"]
      202 GETIMPORT                        R28 K56 [UDim2.fromScale]
      204 LOADN                            R29 1
      205 LOADN                            R30 0
      206 CALL                             R28 2 1
      207 SETTABLEKS                       R28 R27 K46 ["Size"]
      209 SETTABLEKS                       R6 R27 K36 ["Text"]
      211 GETIMPORT                        R28 K90 [Enum.TextXAlignment.Left]
      213 SETTABLEKS                       R28 R27 K84 ["TextXAlignment"]
      215 CALL                             R25 2 1
      216 SETTABLEKS                       R25 R24 K5 ["Description"]
      218 CALL                             R21 3 1
      219 SETTABLEKS                       R21 R20 K58 ["RightContents"]
      221 CALL                             R17 3 1
      222 SETTABLEKS                       R17 R16 K40 ["Contents"]
      224 CALL                             R13 3 -1
      225 RETURN                           R13 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETTABLEKS                       R0 R0 K2 ["Parent"]
       11 GETTABLEKS                       R1 R0 K3 ["Packages"]
       13 GETIMPORT                        R2 K5 [require]
       15 GETTABLEKS                       R3 R1 K6 ["Framework"]
       17 CALL                             R2 1 1
       18 GETIMPORT                        R3 K5 [require]
       20 GETTABLEKS                       R4 R1 K7 ["Roact"]
       22 CALL                             R3 1 1
       23 GETIMPORT                        R4 K5 [require]
       25 GETTABLEKS                       R5 R1 K8 ["StudioFoundation"]
       27 CALL                             R4 1 1
       28 GETTABLEKS                       R5 R2 K9 ["ContextServices"]
       30 GETTABLEKS                       R6 R5 K10 ["withContext"]
       32 GETTABLEKS                       R7 R2 K11 ["Util"]
       34 GETTABLEKS                       R7 R7 K12 ["LayoutOrderIterator"]
       36 GETTABLEKS                       R8 R2 K13 ["UI"]
       38 GETTABLEKS                       R9 R8 K14 ["Pane"]
       40 GETIMPORT                        R10 K5 [require]
       42 GETTABLEKS                       R11 R0 K15 ["Src"]
       44 GETTABLEKS                       R11 R11 K16 ["Components"]
       46 GETTABLEKS                       R11 R11 K17 ["ToolboxStyledDialog"]
       48 CALL                             R10 1 1
       49 GETTABLEKS                       R11 R8 K18 ["TextLabel"]
       51 GETTABLEKS                       R12 R4 K16 ["Components"]
       53 GETTABLEKS                       R12 R12 K19 ["Dialog"]
       55 GETTABLEKS                       R13 R4 K11 ["Util"]
       57 GETTABLEKS                       R13 R13 K20 ["StudioUri"]
       59 GETTABLEKS                       R14 R0 K15 ["Src"]
       61 GETTABLEKS                       R14 R14 K11 ["Util"]
       63 GETIMPORT                        R15 K5 [require]
       65 GETTABLEKS                       R16 R14 K21 ["Constants"]
       67 CALL                             R15 1 1
       68 GETIMPORT                        R16 K5 [require]
       70 GETTABLEKS                       R17 R0 K15 ["Src"]
       72 GETTABLEKS                       R17 R17 K11 ["Util"]
       74 GETTABLEKS                       R17 R17 K22 ["Images"]
       76 CALL                             R16 1 1
       77 GETIMPORT                        R17 K5 [require]
       79 GETTABLEKS                       R18 R0 K15 ["Src"]
       81 GETTABLEKS                       R18 R18 K23 ["Flags"]
       83 GETTABLEKS                       R18 R18 K24 ["getFFlagToolboxMigrateStyledDialog"]
       85 CALL                             R17 1 1
       86 GETIMPORT                        R18 K27 [Vector2.new]
       88 LOADN                            R19 400
       89 LOADN                            R20 70
       90 CALL                             R18 2 1
       91 GETTABLEKS                       R19 R3 K28 ["PureComponent"]
       93 LOADK                            R21 K29 ["WarningDialog"]
       94 NAMECALL                         R19 R19 K30 ["extend"]
       96 CALL                             R19 2 1
       97 DUPTABLE                         R20 K35 [{["Accept"] = True, ["Cancel"] = False}]
       98 DUPCLOSURE                       R21 K36 [PROTO_1]
       99 SETTABLEKS                       R21 R19 K37 ["init"]
      101 DUPCLOSURE                       R21 K38 [PROTO_2]
      102 CAPTURE                          VAL R7
      103 CAPTURE                          VAL R17
      104 CAPTURE                          VAL R12
      105 CAPTURE                          VAL R13
      106 CAPTURE                          VAL R3
      107 CAPTURE                          VAL R10
      108 CAPTURE                          VAL R18
      109 CAPTURE                          VAL R9
      110 CAPTURE                          VAL R16
      111 CAPTURE                          VAL R11
      112 CAPTURE                          VAL R15
      113 SETTABLEKS                       R21 R19 K39 ["render"]
      115 MOVE                             R21 R6
      116 DUPTABLE                         R22 K42 [{"Stylizer", "Plugin"}]
      117 GETTABLEKS                       R23 R5 K40 ["Stylizer"]
      119 SETTABLEKS                       R23 R22 K40 ["Stylizer"]
      121 GETTABLEKS                       R23 R5 K41 ["Plugin"]
      123 SETTABLEKS                       R23 R22 K41 ["Plugin"]
      125 CALL                             R21 1 1
      126 MOVE                             R22 R19
      127 CALL                             R21 1 1
      128 MOVE                             R19 R21
      129 RETURN                           R19 1
