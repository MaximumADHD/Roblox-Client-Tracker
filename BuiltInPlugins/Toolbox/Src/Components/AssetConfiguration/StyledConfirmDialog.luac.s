PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["props"]
        3 JUMPIFNOTEQKB                    R0 TRUE ; [+5]
        5 GETTABLEKS                       R2 R1 K1 ["OnAccepted"]
        7 CALL                             R2 0 0
        8 RETURN                           R0 0
        9 GETTABLEKS                       R2 R1 K2 ["OnCanceled"]
       11 CALL                             R2 0 0
       12 RETURN                           R0 0

PROTO_1:
        0 NEWCLOSURE                       R1 P0
        1 CAPTURE                          VAL R0
        2 SETTABLEKS                       R1 R0 K0 ["onButtonPressed"]
        4 RETURN                           R0 0

PROTO_2:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["AcceptText"]
        4 GETTABLEKS                       R3 R1 K2 ["CancelText"]
        6 GETTABLEKS                       R4 R1 K3 ["Description"]
        8 GETTABLEKS                       R5 R1 K4 ["Enabled"]
       10 GETTABLEKS                       R6 R1 K5 ["Heading"]
       12 GETTABLEKS                       R7 R1 K6 ["OnCanceled"]
       14 GETTABLEKS                       R8 R1 K7 ["Title"]
       16 GETUPVAL                         R9 0
       17 GETTABLEKS                       R9 R9 K8 ["new"]
       19 CALL                             R9 0 1
       20 GETUPVAL                         R11 1
       21 CALL                             R11 0 1
       22 JUMPIFNOT                        R11 ; [+22]
       23 DUPTABLE                         R10 K11 [{"DialogComponent", "DialogUri"}]
       24 GETUPVAL                         R11 2
       25 SETTABLEKS                       R11 R10 K9 ["DialogComponent"]
       27 GETUPVAL                         R11 3
       28 GETTABLEKS                       R11 R11 K12 ["join"]
       30 GETTABLEKS                       R12 R0 K0 ["props"]
       32 GETTABLEKS                       R12 R12 K13 ["Plugin"]
       34 NAMECALL                         R12 R12 K14 ["get"]
       36 CALL                             R12 1 1
       37 NAMECALL                         R12 R12 K15 ["GetUri"]
       39 CALL                             R12 1 1
       40 DUPTABLE                         R13 K20 [{["Category"] = "Widget", ["ItemId"] = "Dialog/StyledConfirmDialog"}]
       41 CALL                             R11 2 1
       42 SETTABLEKS                       R11 R10 K10 ["DialogUri"]
       44 JUMP                             ; [+1]
       45 LOADNIL                          R10
       46 GETUPVAL                         R11 4
       47 GETTABLEKS                       R11 R11 K21 ["createElement"]
       49 GETUPVAL                         R12 5
       50 DUPTABLE                         R13 K31 [{["Buttons"], ["Enabled"], ["MigrateToStudioFoundation"], ["MinContentSize"], ["Modal"] = True, ["OnButtonPressed"], ["OnClose"], ["Style"] = "AssetConfigWarningDialog", ["Title"]}]
       51 NEWTABLE                         R14 0 2
       53 DUPTABLE                         R15 K35 [{["Key"] = False, ["Text"]}]
       54 SETTABLEKS                       R3 R15 K34 ["Text"]
       56 DUPTABLE                         R16 K36 [{["Key"] = True, ["Text"]}]
       57 SETTABLEKS                       R2 R16 K34 ["Text"]
       59 SETLIST                          R14 R15 2 [1]
       61 SETTABLEKS                       R14 R13 K22 ["Buttons"]
       63 JUMPIFEQKB                       R5 TRUE ; [+2]
       65 LOADB                            R14 0 +1
       66 LOADB                            R14 1
       67 SETTABLEKS                       R14 R13 K4 ["Enabled"]
       69 SETTABLEKS                       R10 R13 K23 ["MigrateToStudioFoundation"]
       71 GETUPVAL                         R14 6
       72 SETTABLEKS                       R14 R13 K24 ["MinContentSize"]
       74 GETTABLEKS                       R14 R0 K37 ["onButtonPressed"]
       76 SETTABLEKS                       R14 R13 K27 ["OnButtonPressed"]
       78 SETTABLEKS                       R7 R13 K28 ["OnClose"]
       80 SETTABLEKS                       R8 R13 K7 ["Title"]
       82 DUPTABLE                         R14 K39 [{"Contents"}]
       83 GETUPVAL                         R15 4
       84 GETTABLEKS                       R15 R15 K21 ["createElement"]
       86 GETUPVAL                         R16 7
       87 DUPTABLE                         R17 K45 [{["HorizontalAlignment"], ["Layout"], ["Spacing"] = 20, ["Size"]}]
       88 GETIMPORT                        R18 K48 [Enum.HorizontalAlignment.Center]
       90 SETTABLEKS                       R18 R17 K40 ["HorizontalAlignment"]
       92 GETIMPORT                        R18 K51 [Enum.FillDirection.Vertical]
       94 SETTABLEKS                       R18 R17 K41 ["Layout"]
       96 GETIMPORT                        R18 K54 [UDim2.fromScale]
       98 LOADN                            R19 1
       99 LOADN                            R20 1
      100 CALL                             R18 2 1
      101 SETTABLEKS                       R18 R17 K44 ["Size"]
      103 DUPTABLE                         R18 K55 [{"Heading", "Description"}]
      104 GETUPVAL                         R19 4
      105 GETTABLEKS                       R19 R19 K21 ["createElement"]
      107 GETUPVAL                         R20 8
      108 DUPTABLE                         R21 K61 [{["AutomaticSize"], ["LayoutOrder"], ["Size"], ["Font"], ["Text"], ["TextWrapped"] = True, ["TextXAlignment"]}]
      109 GETIMPORT                        R22 K63 [Enum.AutomaticSize.Y]
      111 SETTABLEKS                       R22 R21 K56 ["AutomaticSize"]
      113 NAMECALL                         R22 R9 K64 ["getNextOrder"]
      115 CALL                             R22 1 1
      116 SETTABLEKS                       R22 R21 K57 ["LayoutOrder"]
      118 GETIMPORT                        R22 K54 [UDim2.fromScale]
      120 LOADN                            R23 1
      121 LOADN                            R24 0
      122 CALL                             R22 2 1
      123 SETTABLEKS                       R22 R21 K44 ["Size"]
      125 GETUPVAL                         R22 9
      126 GETTABLEKS                       R22 R22 K65 ["FONT_BOLD"]
      128 SETTABLEKS                       R22 R21 K58 ["Font"]
      130 SETTABLEKS                       R6 R21 K34 ["Text"]
      132 GETIMPORT                        R22 K66 [Enum.TextXAlignment.Center]
      134 SETTABLEKS                       R22 R21 K60 ["TextXAlignment"]
      136 CALL                             R19 2 1
      137 SETTABLEKS                       R19 R18 K5 ["Heading"]
      139 GETUPVAL                         R19 4
      140 GETTABLEKS                       R19 R19 K21 ["createElement"]
      142 GETUPVAL                         R20 8
      143 DUPTABLE                         R21 K67 [{["AutomaticSize"], ["LayoutOrder"], ["Size"], ["Text"], ["TextWrapped"] = True, ["TextXAlignment"]}]
      144 GETIMPORT                        R22 K63 [Enum.AutomaticSize.Y]
      146 SETTABLEKS                       R22 R21 K56 ["AutomaticSize"]
      148 NAMECALL                         R22 R9 K64 ["getNextOrder"]
      150 CALL                             R22 1 1
      151 SETTABLEKS                       R22 R21 K57 ["LayoutOrder"]
      153 GETIMPORT                        R22 K54 [UDim2.fromScale]
      155 LOADN                            R23 1
      156 LOADN                            R24 0
      157 CALL                             R22 2 1
      158 SETTABLEKS                       R22 R21 K44 ["Size"]
      160 SETTABLEKS                       R4 R21 K34 ["Text"]
      162 GETIMPORT                        R22 K66 [Enum.TextXAlignment.Center]
      164 SETTABLEKS                       R22 R21 K60 ["TextXAlignment"]
      166 CALL                             R19 2 1
      167 SETTABLEKS                       R19 R18 K3 ["Description"]
      169 CALL                             R15 3 1
      170 SETTABLEKS                       R15 R14 K38 ["Contents"]
      172 CALL                             R11 3 -1
      173 RETURN                           R11 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Toolbox"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETTABLEKS                       R1 R0 K4 ["Packages"]
        9 GETIMPORT                        R2 K6 [require]
       11 GETTABLEKS                       R3 R1 K7 ["Framework"]
       13 CALL                             R2 1 1
       14 GETIMPORT                        R3 K6 [require]
       16 GETTABLEKS                       R4 R1 K8 ["Roact"]
       18 CALL                             R3 1 1
       19 GETIMPORT                        R4 K6 [require]
       21 GETTABLEKS                       R5 R1 K9 ["StudioFoundation"]
       23 CALL                             R4 1 1
       24 GETTABLEKS                       R5 R2 K10 ["ContextServices"]
       26 GETTABLEKS                       R6 R5 K11 ["withContext"]
       28 GETTABLEKS                       R7 R2 K12 ["Util"]
       30 GETTABLEKS                       R7 R7 K13 ["LayoutOrderIterator"]
       32 GETTABLEKS                       R8 R2 K14 ["UI"]
       34 GETTABLEKS                       R9 R8 K15 ["Pane"]
       36 GETTABLEKS                       R10 R8 K16 ["Image"]
       38 GETIMPORT                        R11 K6 [require]
       40 GETTABLEKS                       R12 R0 K17 ["Src"]
       42 GETTABLEKS                       R12 R12 K18 ["Components"]
       44 GETTABLEKS                       R12 R12 K19 ["ToolboxStyledDialog"]
       46 CALL                             R11 1 1
       47 GETTABLEKS                       R12 R8 K20 ["TextLabel"]
       49 GETTABLEKS                       R13 R4 K18 ["Components"]
       51 GETTABLEKS                       R13 R13 K21 ["Dialog"]
       53 GETTABLEKS                       R14 R4 K12 ["Util"]
       55 GETTABLEKS                       R14 R14 K22 ["StudioUri"]
       57 GETIMPORT                        R15 K6 [require]
       59 GETTABLEKS                       R16 R0 K17 ["Src"]
       61 GETTABLEKS                       R16 R16 K12 ["Util"]
       63 GETTABLEKS                       R16 R16 K23 ["Constants"]
       65 CALL                             R15 1 1
       66 GETIMPORT                        R16 K6 [require]
       68 GETTABLEKS                       R17 R0 K17 ["Src"]
       70 GETTABLEKS                       R17 R17 K24 ["Flags"]
       72 GETTABLEKS                       R17 R17 K25 ["getFFlagToolboxMigrateStyledDialog"]
       74 CALL                             R16 1 1
       75 GETIMPORT                        R17 K28 [Vector2.new]
       77 LOADN                            R18 400
       78 LOADN                            R19 70
       79 CALL                             R17 2 1
       80 GETTABLEKS                       R18 R3 K29 ["PureComponent"]
       82 LOADK                            R20 K30 ["StyledConfirmDialog"]
       83 NAMECALL                         R18 R18 K31 ["extend"]
       85 CALL                             R18 2 1
       86 DUPTABLE                         R19 K36 [{["Accept"] = True, ["Cancel"] = False}]
       87 DUPCLOSURE                       R20 K37 [PROTO_1]
       88 SETTABLEKS                       R20 R18 K38 ["init"]
       90 DUPCLOSURE                       R20 K39 [PROTO_2]
       91 CAPTURE                          VAL R7
       92 CAPTURE                          VAL R16
       93 CAPTURE                          VAL R13
       94 CAPTURE                          VAL R14
       95 CAPTURE                          VAL R3
       96 CAPTURE                          VAL R11
       97 CAPTURE                          VAL R17
       98 CAPTURE                          VAL R9
       99 CAPTURE                          VAL R12
      100 CAPTURE                          VAL R15
      101 SETTABLEKS                       R20 R18 K40 ["render"]
      103 MOVE                             R20 R6
      104 DUPTABLE                         R21 K43 [{"Stylizer", "Plugin"}]
      105 GETTABLEKS                       R22 R5 K41 ["Stylizer"]
      107 SETTABLEKS                       R22 R21 K41 ["Stylizer"]
      109 GETTABLEKS                       R22 R5 K42 ["Plugin"]
      111 SETTABLEKS                       R22 R21 K42 ["Plugin"]
      113 CALL                             R20 1 1
      114 MOVE                             R21 R18
      115 CALL                             R20 1 1
      116 MOVE                             R18 R20
      117 RETURN                           R18 1
