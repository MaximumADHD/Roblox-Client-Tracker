PROTO_0:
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
       14 DUPTABLE                         R3 K9 [{["Category"] = "Widget", ["ItemId"] = "Dialog/GenericDialog"}]
       15 CALL                             R1 2 1
       16 SETTABLEKS                       R1 R0 K1 ["DialogUri"]
       18 RETURN                           R0 1
       19 LOADNIL                          R0
       20 RETURN                           R0 1

PROTO_1:
        0 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["Localization"]
        3 NAMECALL                         R1 R1 K1 ["use"]
        5 CALL                             R1 1 1
        6 GETUPVAL                         R2 1
        7 NAMECALL                         R2 R2 K1 ["use"]
        9 CALL                             R2 1 1
       10 GETUPVAL                         R3 0
       11 GETTABLEKS                       R3 R3 K2 ["Plugin"]
       13 NAMECALL                         R3 R3 K1 ["use"]
       15 CALL                             R3 1 1
       16 NAMECALL                         R3 R3 K3 ["get"]
       18 CALL                             R3 1 1
       19 GETTABLEKS                       R4 R0 K4 ["Description"]
       21 GETTABLEKS                       R5 R0 K5 ["Header"]
       23 GETTABLEKS                       R6 R0 K6 ["Image"]
       25 GETTABLEKS                       R7 R0 K7 ["OnClose"]
       27 GETTABLEKS                       R9 R0 K8 ["Title"]
       29 JUMPIFNOT                        R9 ; [+3]
       30 GETTABLEKS                       R8 R0 K8 ["Title"]
       32 JUMP                             ; [+5]
       33 LOADK                            R10 K9 ["General"]
       34 LOADK                            R11 K10 ["RobloxStudio"]
       35 NAMECALL                         R8 R1 K11 ["getText"]
       37 CALL                             R8 3 1
       38 GETUPVAL                         R9 2
       39 GETTABLEKS                       R9 R9 K12 ["new"]
       41 CALL                             R9 0 1
       42 GETUPVAL                         R11 3
       43 GETTABLEKS                       R11 R11 K13 ["PROMPT_SIZE"]
       45 GETTABLEKS                       R11 R11 K14 ["Y"]
       47 GETTABLEKS                       R11 R11 K15 ["Offset"]
       49 GETUPVAL                         R12 3
       50 GETTABLEKS                       R12 R12 K16 ["BALANCE_SIZE"]
       52 GETTABLEKS                       R12 R12 K14 ["Y"]
       54 GETTABLEKS                       R12 R12 K15 ["Offset"]
       56 ADD                              R10 R11 R12
       57 GETUPVAL                         R12 3
       58 GETTABLEKS                       R12 R12 K17 ["IMAGE_SIZE"]
       60 GETTABLEKS                       R12 R12 K18 ["X"]
       62 GETTABLEKS                       R12 R12 K15 ["Offset"]
       64 GETUPVAL                         R13 3
       65 GETTABLEKS                       R13 R13 K13 ["PROMPT_SIZE"]
       67 GETTABLEKS                       R13 R13 K18 ["X"]
       69 GETTABLEKS                       R13 R13 K15 ["Offset"]
       71 ADD                              R11 R12 R13
       72 GETUPVAL                         R12 4
       73 GETTABLEKS                       R12 R12 K19 ["useMemo"]
       75 NEWCLOSURE                       R13 P0
       76 CAPTURE                          UPVAL U5
       77 CAPTURE                          UPVAL U6
       78 CAPTURE                          UPVAL U7
       79 CAPTURE                          VAL R3
       80 NEWTABLE                         R14 0 1
       82 MOVE                             R15 R3
       83 SETLIST                          R14 R15 1 [1]
       85 CALL                             R12 2 1
       86 GETUPVAL                         R13 4
       87 GETTABLEKS                       R13 R13 K20 ["createElement"]
       89 GETUPVAL                         R14 8
       90 DUPTABLE                         R15 K26 [{"Buttons", "LayoutOrder", "MigrateToStudioFoundation", "MinContentSize", "OnButtonPressed", "OnClose", "Title"}]
       91 NEWTABLE                         R16 0 1
       93 DUPTABLE                         R17 K32 [{["Key"] = False, ["Style"] = "RoundPrimary", ["Text"]}]
       94 LOADK                            R20 K33 ["Common"]
       95 LOADK                            R21 K34 ["OK"]
       96 NAMECALL                         R18 R1 K11 ["getText"]
       98 CALL                             R18 3 1
       99 SETTABLEKS                       R18 R17 K31 ["Text"]
      101 SETLIST                          R16 R17 1 [1]
      103 SETTABLEKS                       R16 R15 K21 ["Buttons"]
      105 GETTABLEKS                       R16 R0 K22 ["LayoutOrder"]
      107 SETTABLEKS                       R16 R15 K22 ["LayoutOrder"]
      109 SETTABLEKS                       R12 R15 K23 ["MigrateToStudioFoundation"]
      111 GETIMPORT                        R16 K36 [Vector2.new]
      113 MOVE                             R17 R11
      114 MOVE                             R18 R10
      115 CALL                             R16 2 1
      116 SETTABLEKS                       R16 R15 K24 ["MinContentSize"]
      118 SETTABLEKS                       R7 R15 K25 ["OnButtonPressed"]
      120 JUMPIFNOT                        R7 ; [+2]
      121 MOVE                             R16 R7
      122 JUMP                             ; [+1]
      123 DUPCLOSURE                       R16 K37 [PROTO_1]
      124 SETTABLEKS                       R16 R15 K7 ["OnClose"]
      126 SETTABLEKS                       R8 R15 K8 ["Title"]
      128 DUPTABLE                         R16 K39 [{"Container"}]
      129 GETUPVAL                         R17 4
      130 GETTABLEKS                       R17 R17 K20 ["createElement"]
      132 GETUPVAL                         R18 9
      133 DUPTABLE                         R19 K45 [{["AutomaticSize"], ["Layout"], ["LayoutOrder"], ["Spacing"] = 16, ["VerticalAlignment"]}]
      134 GETIMPORT                        R20 K48 [Enum.AutomaticSize.XY]
      136 SETTABLEKS                       R20 R19 K40 ["AutomaticSize"]
      138 GETIMPORT                        R20 K51 [Enum.FillDirection.Horizontal]
      140 SETTABLEKS                       R20 R19 K41 ["Layout"]
      142 NAMECALL                         R20 R9 K52 ["getNextOrder"]
      144 CALL                             R20 1 1
      145 SETTABLEKS                       R20 R19 K22 ["LayoutOrder"]
      147 GETIMPORT                        R20 K54 [Enum.VerticalAlignment.Top]
      149 SETTABLEKS                       R20 R19 K44 ["VerticalAlignment"]
      151 DUPTABLE                         R20 K57 [{"Thumbnail", "TextContainer"}]
      152 JUMPIFNOT                        R6 ; [+19]
      153 GETUPVAL                         R21 4
      154 GETTABLEKS                       R21 R21 K20 ["createElement"]
      156 GETUPVAL                         R22 10
      157 DUPTABLE                         R23 K59 [{"Image", "LayoutOrder", "Size"}]
      158 SETTABLEKS                       R6 R23 K6 ["Image"]
      160 NAMECALL                         R24 R9 K52 ["getNextOrder"]
      162 CALL                             R24 1 1
      163 SETTABLEKS                       R24 R23 K22 ["LayoutOrder"]
      165 GETUPVAL                         R24 3
      166 GETTABLEKS                       R24 R24 K17 ["IMAGE_SIZE"]
      168 SETTABLEKS                       R24 R23 K58 ["Size"]
      170 CALL                             R21 2 1
      171 JUMP                             ; [+1]
      172 LOADNIL                          R21
      173 SETTABLEKS                       R21 R20 K55 ["Thumbnail"]
      175 GETUPVAL                         R21 4
      176 GETTABLEKS                       R21 R21 K20 ["createElement"]
      178 GETUPVAL                         R22 9
      179 DUPTABLE                         R23 K62 [{["AutomaticSize"], ["HorizontalAlignment"], ["Layout"], ["LayoutOrder"], ["Spacing"] = 8, ["Size"], ["VerticalAlignment"]}]
      180 GETUPVAL                         R25 11
      181 CALL                             R25 0 1
      182 JUMPIFNOT                        R25 ; [+3]
      183 GETIMPORT                        R24 K63 [Enum.AutomaticSize.Y]
      185 JUMP                             ; [+2]
      186 GETIMPORT                        R24 K48 [Enum.AutomaticSize.XY]
      188 SETTABLEKS                       R24 R23 K40 ["AutomaticSize"]
      190 GETUPVAL                         R25 11
      191 CALL                             R25 0 1
      192 JUMPIFNOT                        R25 ; [+3]
      193 GETIMPORT                        R24 K65 [Enum.HorizontalAlignment.Left]
      195 JUMP                             ; [+1]
      196 LOADNIL                          R24
      197 SETTABLEKS                       R24 R23 K60 ["HorizontalAlignment"]
      199 GETIMPORT                        R24 K67 [Enum.FillDirection.Vertical]
      201 SETTABLEKS                       R24 R23 K41 ["Layout"]
      203 NAMECALL                         R24 R9 K52 ["getNextOrder"]
      205 CALL                             R24 1 1
      206 SETTABLEKS                       R24 R23 K22 ["LayoutOrder"]
      208 GETUPVAL                         R25 11
      209 CALL                             R25 0 1
      210 JUMPIFNOT                        R25 ; [+17]
      211 JUMPIFNOT                        R6 ; [+16]
      212 GETIMPORT                        R24 K69 [UDim2.new]
      214 LOADN                            R25 1
      215 GETUPVAL                         R28 3
      216 GETTABLEKS                       R28 R28 K17 ["IMAGE_SIZE"]
      218 GETTABLEKS                       R28 R28 K18 ["X"]
      220 GETTABLEKS                       R28 R28 K15 ["Offset"]
      222 MINUS                            R27 R28
      223 SUBK                             R26 R27 K43 [16]
      224 LOADN                            R27 0
      225 LOADN                            R28 0
      226 CALL                             R24 4 1
      227 JUMP                             ; [+5]
      228 GETIMPORT                        R24 K71 [UDim2.fromScale]
      230 LOADN                            R25 1
      231 LOADN                            R26 0
      232 CALL                             R24 2 1
      233 SETTABLEKS                       R24 R23 K58 ["Size"]
      235 GETIMPORT                        R24 K54 [Enum.VerticalAlignment.Top]
      237 SETTABLEKS                       R24 R23 K44 ["VerticalAlignment"]
      239 DUPTABLE                         R24 K73 [{"Header", "Prompt"}]
      240 GETUPVAL                         R25 4
      241 GETTABLEKS                       R25 R25 K20 ["createElement"]
      243 GETUPVAL                         R26 12
      244 DUPTABLE                         R27 K79 [{["AutomaticSize"], ["LayoutOrder"], ["Font"], ["Size"], ["Text"], ["TextColor"], ["TextWrapped"] = True, ["TextXAlignment"]}]
      245 GETIMPORT                        R28 K63 [Enum.AutomaticSize.Y]
      247 SETTABLEKS                       R28 R27 K40 ["AutomaticSize"]
      249 NAMECALL                         R28 R9 K52 ["getNextOrder"]
      251 CALL                             R28 1 1
      252 SETTABLEKS                       R28 R27 K22 ["LayoutOrder"]
      254 GETUPVAL                         R28 13
      255 GETTABLEKS                       R28 R28 K80 ["FONT_BOLD"]
      257 SETTABLEKS                       R28 R27 K74 ["Font"]
      259 GETIMPORT                        R28 K71 [UDim2.fromScale]
      261 LOADN                            R29 1
      262 LOADN                            R30 0
      263 CALL                             R28 2 1
      264 SETTABLEKS                       R28 R27 K58 ["Size"]
      266 SETTABLEKS                       R5 R27 K31 ["Text"]
      268 GETTABLEKS                       R28 R2 K81 ["purchaseDialog"]
      270 GETTABLEKS                       R28 R28 K82 ["promptText"]
      272 SETTABLEKS                       R28 R27 K75 ["TextColor"]
      274 GETIMPORT                        R28 K83 [Enum.TextXAlignment.Left]
      276 SETTABLEKS                       R28 R27 K78 ["TextXAlignment"]
      278 CALL                             R25 2 1
      279 SETTABLEKS                       R25 R24 K5 ["Header"]
      281 GETUPVAL                         R25 4
      282 GETTABLEKS                       R25 R25 K20 ["createElement"]
      284 GETUPVAL                         R26 12
      285 DUPTABLE                         R27 K84 [{["AutomaticSize"], ["LayoutOrder"], ["Size"], ["Text"], ["TextColor"], ["TextWrapped"] = True, ["TextXAlignment"]}]
      286 GETIMPORT                        R28 K63 [Enum.AutomaticSize.Y]
      288 SETTABLEKS                       R28 R27 K40 ["AutomaticSize"]
      290 NAMECALL                         R28 R9 K52 ["getNextOrder"]
      292 CALL                             R28 1 1
      293 SETTABLEKS                       R28 R27 K22 ["LayoutOrder"]
      295 GETIMPORT                        R28 K71 [UDim2.fromScale]
      297 LOADN                            R29 1
      298 LOADN                            R30 0
      299 CALL                             R28 2 1
      300 SETTABLEKS                       R28 R27 K58 ["Size"]
      302 SETTABLEKS                       R4 R27 K31 ["Text"]
      304 GETTABLEKS                       R28 R2 K81 ["purchaseDialog"]
      306 GETTABLEKS                       R28 R28 K82 ["promptText"]
      308 SETTABLEKS                       R28 R27 K75 ["TextColor"]
      310 GETIMPORT                        R28 K83 [Enum.TextXAlignment.Left]
      312 SETTABLEKS                       R28 R27 K78 ["TextXAlignment"]
      314 CALL                             R25 2 1
      315 SETTABLEKS                       R25 R24 K72 ["Prompt"]
      317 CALL                             R21 3 1
      318 SETTABLEKS                       R21 R20 K56 ["TextContainer"]
      320 CALL                             R17 3 1
      321 SETTABLEKS                       R17 R16 K38 ["Container"]
      323 CALL                             R13 3 -1
      324 RETURN                           R13 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Toolbox"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETTABLEKS                       R1 R0 K4 ["Packages"]
        9 GETIMPORT                        R2 K6 [require]
       11 GETTABLEKS                       R3 R1 K7 ["React"]
       13 CALL                             R2 1 1
       14 GETIMPORT                        R3 K6 [require]
       16 GETTABLEKS                       R4 R1 K8 ["Framework"]
       18 CALL                             R3 1 1
       19 GETIMPORT                        R4 K6 [require]
       21 GETTABLEKS                       R5 R1 K9 ["StudioFoundation"]
       23 CALL                             R4 1 1
       24 GETTABLEKS                       R5 R3 K10 ["UI"]
       26 GETTABLEKS                       R6 R5 K11 ["Image"]
       28 GETTABLEKS                       R7 R3 K10 ["UI"]
       30 GETTABLEKS                       R7 R7 K12 ["Pane"]
       32 GETIMPORT                        R8 K6 [require]
       34 GETTABLEKS                       R9 R0 K13 ["Src"]
       36 GETTABLEKS                       R9 R9 K14 ["Components"]
       38 GETTABLEKS                       R9 R9 K15 ["ToolboxStyledDialog"]
       40 CALL                             R8 1 1
       41 GETTABLEKS                       R9 R5 K16 ["TextLabel"]
       43 GETTABLEKS                       R10 R4 K14 ["Components"]
       45 GETTABLEKS                       R10 R10 K17 ["Dialog"]
       47 GETTABLEKS                       R11 R4 K18 ["Util"]
       49 GETTABLEKS                       R11 R11 K19 ["StudioUri"]
       51 GETTABLEKS                       R12 R0 K13 ["Src"]
       53 GETTABLEKS                       R12 R12 K18 ["Util"]
       55 GETIMPORT                        R13 K6 [require]
       57 GETTABLEKS                       R14 R12 K20 ["Constants"]
       59 CALL                             R13 1 1
       60 GETIMPORT                        R14 K6 [require]
       62 GETTABLEKS                       R15 R12 K21 ["LayoutOrderIterator"]
       64 CALL                             R14 1 1
       65 GETTABLEKS                       R15 R13 K17 ["Dialog"]
       67 GETTABLEKS                       R16 R3 K22 ["ContextServices"]
       69 GETTABLEKS                       R16 R16 K23 ["Stylizer"]
       71 GETTABLEKS                       R17 R3 K22 ["ContextServices"]
       73 GETIMPORT                        R18 K6 [require]
       75 GETTABLEKS                       R19 R0 K13 ["Src"]
       77 GETTABLEKS                       R19 R19 K18 ["Util"]
       79 GETTABLEKS                       R19 R19 K24 ["SharedFlags"]
       81 GETTABLEKS                       R19 R19 K25 ["getFFlagToolboxFixGenericDialogSize"]
       83 CALL                             R18 1 1
       84 GETIMPORT                        R19 K6 [require]
       86 GETTABLEKS                       R20 R0 K13 ["Src"]
       88 GETTABLEKS                       R20 R20 K26 ["Flags"]
       90 GETTABLEKS                       R20 R20 K27 ["getFFlagToolboxMigrateStyledDialog"]
       92 CALL                             R19 1 1
       93 DUPCLOSURE                       R20 K28 [PROTO_2]
       94 CAPTURE                          VAL R17
       95 CAPTURE                          VAL R16
       96 CAPTURE                          VAL R14
       97 CAPTURE                          VAL R15
       98 CAPTURE                          VAL R2
       99 CAPTURE                          VAL R19
      100 CAPTURE                          VAL R10
      101 CAPTURE                          VAL R11
      102 CAPTURE                          VAL R8
      103 CAPTURE                          VAL R7
      104 CAPTURE                          VAL R6
      105 CAPTURE                          VAL R18
      106 CAPTURE                          VAL R9
      107 CAPTURE                          VAL R13
      108 RETURN                           R20 1
