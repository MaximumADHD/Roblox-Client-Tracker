PROTO_0:
        0 JUMPIFNOTEQKB                    R0 TRUE ; [+6]
        2 GETUPVAL                         R1 0
        3 JUMPIFNOT                        R1 ; [+5]
        4 GETUPVAL                         R1 1
        5 CALL                             R1 0 0
        6 RETURN                           R0 0
        7 GETUPVAL                         R1 2
        8 CALL                             R1 0 0
        9 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 JUMPIFNOT                        R1 ; [+16]
        3 DUPTABLE                         R0 K2 [{"DialogComponent", "DialogUri"}]
        4 GETUPVAL                         R1 1
        5 SETTABLEKS                       R1 R0 K0 ["DialogComponent"]
        7 GETUPVAL                         R1 2
        8 GETTABLEKS                       R1 R1 K3 ["join"]
       10 GETUPVAL                         R2 3
       11 NAMECALL                         R2 R2 K4 ["GetUri"]
       13 CALL                             R2 1 1
       14 DUPTABLE                         R3 K9 [{["Category"] = "Widget", ["ItemId"] = "Dialog/AvatarItemDialog"}]
       15 CALL                             R1 2 1
       16 SETTABLEKS                       R1 R0 K1 ["DialogUri"]
       18 RETURN                           R0 1
       19 LOADNIL                          R0
       20 RETURN                           R0 1

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["Plugin"]
        3 NAMECALL                         R1 R1 K1 ["use"]
        5 CALL                             R1 1 1
        6 NAMECALL                         R1 R1 K2 ["get"]
        8 CALL                             R1 1 1
        9 GETTABLEKS                       R2 R0 K3 ["AcceptText"]
       11 GETTABLEKS                       R3 R0 K4 ["CancelText"]
       13 GETTABLEKS                       R4 R0 K5 ["DescriptionText"]
       15 GETTABLEKS                       R5 R0 K6 ["DialogEnabled"]
       17 GETTABLEKS                       R6 R0 K7 ["HeadingText"]
       19 GETTABLEKS                       R7 R0 K8 ["OnAccepted"]
       21 GETTABLEKS                       R8 R0 K9 ["OnCanceled"]
       23 GETTABLEKS                       R9 R0 K10 ["TitleText"]
       25 GETTABLEKS                       R10 R0 K11 ["AcceptButtonEnabled"]
       27 JUMPIFNOT                        R10 ; [+2]
       28 LOADK                            R11 K12 ["RoundPrimary"]
       29 JUMP                             ; [+1]
       30 LOADNIL                          R11
       31 JUMPIFNOT                        R10 ; [+2]
       32 LOADNIL                          R12
       33 JUMP                             ; [+3]
       34 GETUPVAL                         R12 1
       35 GETTABLEKS                       R12 R12 K13 ["Disabled"]
       37 GETUPVAL                         R13 2
       38 GETTABLEKS                       R13 R13 K14 ["useCallback"]
       40 NEWCLOSURE                       R14 P0
       41 CAPTURE                          VAL R10
       42 CAPTURE                          VAL R7
       43 CAPTURE                          VAL R8
       44 NEWTABLE                         R15 0 3
       46 MOVE                             R16 R10
       47 MOVE                             R17 R7
       48 MOVE                             R18 R8
       49 SETLIST                          R15 R16 3 [1]
       51 CALL                             R13 2 1
       52 GETUPVAL                         R14 2
       53 GETTABLEKS                       R14 R14 K15 ["useMemo"]
       55 NEWCLOSURE                       R15 P1
       56 CAPTURE                          UPVAL U3
       57 CAPTURE                          UPVAL U4
       58 CAPTURE                          UPVAL U5
       59 CAPTURE                          VAL R1
       60 NEWTABLE                         R16 0 1
       62 MOVE                             R17 R1
       63 SETLIST                          R16 R17 1 [1]
       65 CALL                             R14 2 1
       66 GETUPVAL                         R15 6
       67 GETTABLEKS                       R15 R15 K16 ["new"]
       69 CALL                             R15 0 1
       70 GETUPVAL                         R16 2
       71 GETTABLEKS                       R16 R16 K17 ["createElement"]
       73 GETUPVAL                         R17 7
       74 DUPTABLE                         R18 K29 [{["Buttons"], ["Enabled"], ["MigrateToStudioFoundation"], ["MinContentSize"], ["Modal"] = True, ["OnButtonPressed"], ["OnClose"], ["Style"] = "AssetConfigWarningDialog", ["Title"]}]
       75 NEWTABLE                         R19 0 2
       77 DUPTABLE                         R20 K33 [{["Key"] = False, ["Text"]}]
       78 SETTABLEKS                       R3 R20 K32 ["Text"]
       80 DUPTABLE                         R21 K35 [{["Key"] = True, ["Text"], ["Style"], ["StyleModifier"]}]
       81 SETTABLEKS                       R2 R21 K32 ["Text"]
       83 SETTABLEKS                       R11 R21 K26 ["Style"]
       85 SETTABLEKS                       R12 R21 K34 ["StyleModifier"]
       87 SETLIST                          R19 R20 2 [1]
       89 SETTABLEKS                       R19 R18 K18 ["Buttons"]
       91 JUMPIFEQKB                       R5 TRUE ; [+2]
       93 LOADB                            R19 0 +1
       94 LOADB                            R19 1
       95 SETTABLEKS                       R19 R18 K19 ["Enabled"]
       97 SETTABLEKS                       R14 R18 K20 ["MigrateToStudioFoundation"]
       99 GETUPVAL                         R19 8
      100 SETTABLEKS                       R19 R18 K21 ["MinContentSize"]
      102 SETTABLEKS                       R13 R18 K24 ["OnButtonPressed"]
      104 SETTABLEKS                       R8 R18 K25 ["OnClose"]
      106 SETTABLEKS                       R9 R18 K28 ["Title"]
      108 DUPTABLE                         R19 K37 [{"Contents"}]
      109 GETUPVAL                         R20 2
      110 GETTABLEKS                       R20 R20 K17 ["createElement"]
      112 GETUPVAL                         R21 9
      113 DUPTABLE                         R22 K43 [{["HorizontalAlignment"], ["Layout"], ["Spacing"] = 20, ["Size"]}]
      114 GETIMPORT                        R23 K46 [Enum.HorizontalAlignment.Center]
      116 SETTABLEKS                       R23 R22 K38 ["HorizontalAlignment"]
      118 GETIMPORT                        R23 K49 [Enum.FillDirection.Vertical]
      120 SETTABLEKS                       R23 R22 K39 ["Layout"]
      122 GETIMPORT                        R23 K52 [UDim2.fromScale]
      124 LOADN                            R24 1
      125 LOADN                            R25 1
      126 CALL                             R23 2 1
      127 SETTABLEKS                       R23 R22 K42 ["Size"]
      129 DUPTABLE                         R23 K55 [{"Heading", "Description"}]
      130 GETUPVAL                         R24 2
      131 GETTABLEKS                       R24 R24 K17 ["createElement"]
      133 GETUPVAL                         R25 10
      134 DUPTABLE                         R26 K61 [{["AutomaticSize"], ["LayoutOrder"], ["Size"], ["Font"], ["Text"], ["TextWrapped"] = True, ["TextXAlignment"]}]
      135 GETIMPORT                        R27 K63 [Enum.AutomaticSize.Y]
      137 SETTABLEKS                       R27 R26 K56 ["AutomaticSize"]
      139 NAMECALL                         R27 R15 K64 ["getNextOrder"]
      141 CALL                             R27 1 1
      142 SETTABLEKS                       R27 R26 K57 ["LayoutOrder"]
      144 GETIMPORT                        R27 K52 [UDim2.fromScale]
      146 LOADN                            R28 1
      147 LOADN                            R29 0
      148 CALL                             R27 2 1
      149 SETTABLEKS                       R27 R26 K42 ["Size"]
      151 GETUPVAL                         R27 11
      152 GETTABLEKS                       R27 R27 K65 ["FONT_BOLD"]
      154 SETTABLEKS                       R27 R26 K58 ["Font"]
      156 SETTABLEKS                       R6 R26 K32 ["Text"]
      158 GETIMPORT                        R27 K66 [Enum.TextXAlignment.Center]
      160 SETTABLEKS                       R27 R26 K60 ["TextXAlignment"]
      162 CALL                             R24 2 1
      163 SETTABLEKS                       R24 R23 K53 ["Heading"]
      165 GETUPVAL                         R24 2
      166 GETTABLEKS                       R24 R24 K17 ["createElement"]
      168 GETUPVAL                         R25 10
      169 DUPTABLE                         R26 K67 [{["AutomaticSize"], ["LayoutOrder"], ["Size"], ["Text"], ["TextWrapped"] = True, ["TextXAlignment"]}]
      170 GETIMPORT                        R27 K63 [Enum.AutomaticSize.Y]
      172 SETTABLEKS                       R27 R26 K56 ["AutomaticSize"]
      174 NAMECALL                         R27 R15 K64 ["getNextOrder"]
      176 CALL                             R27 1 1
      177 SETTABLEKS                       R27 R26 K57 ["LayoutOrder"]
      179 GETIMPORT                        R27 K52 [UDim2.fromScale]
      181 LOADN                            R28 1
      182 LOADN                            R29 0
      183 CALL                             R27 2 1
      184 SETTABLEKS                       R27 R26 K42 ["Size"]
      186 SETTABLEKS                       R4 R26 K32 ["Text"]
      188 GETIMPORT                        R27 K66 [Enum.TextXAlignment.Center]
      190 SETTABLEKS                       R27 R26 K60 ["TextXAlignment"]
      192 CALL                             R24 2 1
      193 SETTABLEKS                       R24 R23 K54 ["Description"]
      195 CALL                             R20 3 1
      196 SETTABLEKS                       R20 R19 K36 ["Contents"]
      198 CALL                             R16 3 -1
      199 RETURN                           R16 -1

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
       16 GETTABLEKS                       R4 R1 K8 ["React"]
       18 CALL                             R3 1 1
       19 GETIMPORT                        R4 K6 [require]
       21 GETTABLEKS                       R5 R1 K9 ["StudioFoundation"]
       23 CALL                             R4 1 1
       24 GETTABLEKS                       R5 R2 K10 ["ContextServices"]
       26 GETTABLEKS                       R6 R2 K11 ["Util"]
       28 GETTABLEKS                       R6 R6 K12 ["LayoutOrderIterator"]
       30 GETTABLEKS                       R7 R2 K13 ["UI"]
       32 GETTABLEKS                       R8 R7 K14 ["Pane"]
       34 GETIMPORT                        R9 K6 [require]
       36 GETTABLEKS                       R10 R0 K15 ["Src"]
       38 GETTABLEKS                       R10 R10 K16 ["Components"]
       40 GETTABLEKS                       R10 R10 K17 ["ToolboxStyledDialog"]
       42 CALL                             R9 1 1
       43 GETTABLEKS                       R10 R7 K18 ["TextLabel"]
       45 GETTABLEKS                       R11 R2 K11 ["Util"]
       47 GETTABLEKS                       R11 R11 K19 ["StyleModifier"]
       49 GETTABLEKS                       R12 R4 K16 ["Components"]
       51 GETTABLEKS                       R12 R12 K20 ["Dialog"]
       53 GETTABLEKS                       R13 R4 K11 ["Util"]
       55 GETTABLEKS                       R13 R13 K21 ["StudioUri"]
       57 GETIMPORT                        R14 K6 [require]
       59 GETTABLEKS                       R15 R0 K15 ["Src"]
       61 GETTABLEKS                       R15 R15 K11 ["Util"]
       63 GETTABLEKS                       R15 R15 K22 ["Constants"]
       65 CALL                             R14 1 1
       66 GETIMPORT                        R15 K6 [require]
       68 GETTABLEKS                       R16 R0 K15 ["Src"]
       70 GETTABLEKS                       R16 R16 K23 ["Flags"]
       72 GETTABLEKS                       R16 R16 K24 ["getFFlagToolboxMigrateStyledDialog"]
       74 CALL                             R15 1 1
       75 GETIMPORT                        R16 K27 [Vector2.new]
       77 LOADN                            R17 400
       78 LOADN                            R18 70
       79 CALL                             R16 2 1
       80 DUPTABLE                         R17 K32 [{["Accept"] = True, ["Cancel"] = False}]
       81 DUPCLOSURE                       R18 K33 [PROTO_2]
       82 CAPTURE                          VAL R5
       83 CAPTURE                          VAL R11
       84 CAPTURE                          VAL R3
       85 CAPTURE                          VAL R15
       86 CAPTURE                          VAL R12
       87 CAPTURE                          VAL R13
       88 CAPTURE                          VAL R6
       89 CAPTURE                          VAL R9
       90 CAPTURE                          VAL R16
       91 CAPTURE                          VAL R8
       92 CAPTURE                          VAL R10
       93 CAPTURE                          VAL R14
       94 RETURN                           R18 1
