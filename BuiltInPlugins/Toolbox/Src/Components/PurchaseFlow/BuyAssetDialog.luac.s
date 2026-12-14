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
       14 DUPTABLE                         R3 K9 [{["Category"] = "Widget", ["ItemId"] = "Dialog/BuyAssetDialog"}]
       15 CALL                             R1 2 1
       16 SETTABLEKS                       R1 R0 K1 ["DialogUri"]
       18 RETURN                           R0 1
       19 LOADNIL                          R0
       20 RETURN                           R0 1

PROTO_1:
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
       19 GETTABLEKS                       R4 R0 K4 ["CreatorName"]
       21 GETTABLEKS                       R5 R0 K5 ["Name"]
       23 GETTABLEKS                       R6 R0 K6 ["OnButtonClicked"]
       25 GETTABLEKS                       R7 R0 K7 ["OnClose"]
       27 GETTABLEKS                       R8 R0 K8 ["Price"]
       29 GETTABLEKS                       R9 R0 K9 ["Thumbnail"]
       31 GETUPVAL                         R10 2
       32 GETTABLEKS                       R10 R10 K10 ["new"]
       34 CALL                             R10 0 1
       35 GETUPVAL                         R12 3
       36 GETTABLEKS                       R12 R12 K11 ["IMAGE_SIZE"]
       38 GETTABLEKS                       R12 R12 K12 ["X"]
       40 GETTABLEKS                       R12 R12 K13 ["Offset"]
       42 GETUPVAL                         R13 3
       43 GETTABLEKS                       R13 R13 K14 ["PROMPT_SIZE"]
       45 GETTABLEKS                       R13 R13 K12 ["X"]
       47 GETTABLEKS                       R13 R13 K13 ["Offset"]
       49 ADD                              R11 R12 R13
       50 GETUPVAL                         R13 3
       51 GETTABLEKS                       R13 R13 K14 ["PROMPT_SIZE"]
       53 GETTABLEKS                       R13 R13 K15 ["Y"]
       55 GETTABLEKS                       R13 R13 K13 ["Offset"]
       57 GETUPVAL                         R14 3
       58 GETTABLEKS                       R14 R14 K16 ["BALANCE_SIZE"]
       60 GETTABLEKS                       R14 R14 K15 ["Y"]
       62 GETTABLEKS                       R14 R14 K13 ["Offset"]
       64 ADD                              R12 R13 R14
       65 GETUPVAL                         R13 4
       66 GETTABLEKS                       R13 R13 K17 ["useMemo"]
       68 NEWCLOSURE                       R14 P0
       69 CAPTURE                          UPVAL U5
       70 CAPTURE                          UPVAL U6
       71 CAPTURE                          UPVAL U7
       72 CAPTURE                          VAL R3
       73 NEWTABLE                         R15 0 1
       75 MOVE                             R16 R3
       76 SETLIST                          R15 R16 1 [1]
       78 CALL                             R13 2 1
       79 GETUPVAL                         R14 4
       80 GETTABLEKS                       R14 R14 K18 ["createElement"]
       82 GETUPVAL                         R15 8
       83 DUPTABLE                         R16 K24 [{"Buttons", "MigrateToStudioFoundation", "MinContentSize", "OnButtonPressed", "OnClose", "Title"}]
       84 NEWTABLE                         R17 0 2
       86 DUPTABLE                         R18 K28 [{["Key"] = False, ["Text"]}]
       87 LOADK                            R21 K29 ["Purchase"]
       88 LOADK                            R22 K30 ["Cancel"]
       89 NAMECALL                         R19 R1 K31 ["getText"]
       91 CALL                             R19 3 1
       92 SETTABLEKS                       R19 R18 K27 ["Text"]
       94 DUPTABLE                         R19 K35 [{["Key"] = True, ["Style"] = "RoundPrimary", ["Text"]}]
       95 LOADK                            R22 K29 ["Purchase"]
       96 LOADK                            R23 K36 ["Buy"]
       97 NAMECALL                         R20 R1 K31 ["getText"]
       99 CALL                             R20 3 1
      100 SETTABLEKS                       R20 R19 K27 ["Text"]
      102 SETLIST                          R17 R18 2 [1]
      104 SETTABLEKS                       R17 R16 K19 ["Buttons"]
      106 SETTABLEKS                       R13 R16 K20 ["MigrateToStudioFoundation"]
      108 GETIMPORT                        R17 K38 [Vector2.new]
      110 MOVE                             R18 R11
      111 MOVE                             R19 R12
      112 CALL                             R17 2 1
      113 SETTABLEKS                       R17 R16 K21 ["MinContentSize"]
      115 SETTABLEKS                       R6 R16 K22 ["OnButtonPressed"]
      117 SETTABLEKS                       R7 R16 K7 ["OnClose"]
      119 LOADK                            R19 K29 ["Purchase"]
      120 LOADK                            R20 K39 ["BuyTitle"]
      121 NAMECALL                         R17 R1 K31 ["getText"]
      123 CALL                             R17 3 1
      124 SETTABLEKS                       R17 R16 K23 ["Title"]
      126 DUPTABLE                         R17 K41 [{"Container"}]
      127 GETUPVAL                         R18 4
      128 GETTABLEKS                       R18 R18 K18 ["createElement"]
      130 GETUPVAL                         R19 9
      131 DUPTABLE                         R20 K48 [{["AutomaticSize"], ["Layout"], ["LayoutOrder"], ["Spacing"] = 12, ["VerticalAlignment"]}]
      132 GETIMPORT                        R21 K51 [Enum.AutomaticSize.XY]
      134 SETTABLEKS                       R21 R20 K42 ["AutomaticSize"]
      136 GETIMPORT                        R21 K54 [Enum.FillDirection.Horizontal]
      138 SETTABLEKS                       R21 R20 K43 ["Layout"]
      140 GETTABLEKS                       R21 R0 K44 ["LayoutOrder"]
      142 SETTABLEKS                       R21 R20 K44 ["LayoutOrder"]
      144 GETIMPORT                        R21 K56 [Enum.VerticalAlignment.Top]
      146 SETTABLEKS                       R21 R20 K47 ["VerticalAlignment"]
      148 DUPTABLE                         R21 K58 [{"Thumbnail", "Prompt"}]
      149 GETUPVAL                         R22 4
      150 GETTABLEKS                       R22 R22 K18 ["createElement"]
      152 LOADK                            R23 K59 ["ImageLabel"]
      153 DUPTABLE                         R24 K64 [{["BackgroundTransparency"] = 1, ["Image"], ["LayoutOrder"], ["Size"]}]
      154 SETTABLEKS                       R9 R24 K62 ["Image"]
      156 NAMECALL                         R25 R10 K65 ["getNextOrder"]
      158 CALL                             R25 1 1
      159 SETTABLEKS                       R25 R24 K44 ["LayoutOrder"]
      161 GETUPVAL                         R25 3
      162 GETTABLEKS                       R25 R25 K11 ["IMAGE_SIZE"]
      164 SETTABLEKS                       R25 R24 K63 ["Size"]
      166 CALL                             R22 2 1
      167 SETTABLEKS                       R22 R21 K9 ["Thumbnail"]
      169 GETUPVAL                         R22 4
      170 GETTABLEKS                       R22 R22 K18 ["createElement"]
      172 GETUPVAL                         R23 10
      173 DUPTABLE                         R24 K70 [{["AutomaticSize"], ["Size"], ["LayoutOrder"], ["Text"], ["TextColor"], ["TextWrapped"] = True, ["TextXAlignment"], ["TextYAlignment"]}]
      174 GETIMPORT                        R25 K71 [Enum.AutomaticSize.Y]
      176 SETTABLEKS                       R25 R24 K42 ["AutomaticSize"]
      178 GETIMPORT                        R25 K74 [UDim2.fromOffset]
      180 GETUPVAL                         R26 3
      181 GETTABLEKS                       R26 R26 K14 ["PROMPT_SIZE"]
      183 GETTABLEKS                       R26 R26 K12 ["X"]
      185 GETTABLEKS                       R26 R26 K13 ["Offset"]
      187 LOADN                            R27 0
      188 CALL                             R25 2 1
      189 SETTABLEKS                       R25 R24 K63 ["Size"]
      191 NAMECALL                         R25 R10 K65 ["getNextOrder"]
      193 CALL                             R25 1 1
      194 SETTABLEKS                       R25 R24 K44 ["LayoutOrder"]
      196 LOADK                            R27 K29 ["Purchase"]
      197 LOADK                            R28 K75 ["FiatBuyPrompt"]
      198 DUPTABLE                         R29 K79 [{"name", "creator", "price"}]
      199 SETTABLEKS                       R5 R29 K76 ["name"]
      201 SETTABLEKS                       R4 R29 K77 ["creator"]
      203 SETTABLEKS                       R8 R29 K78 ["price"]
      205 NAMECALL                         R25 R1 K31 ["getText"]
      207 CALL                             R25 4 1
      208 SETTABLEKS                       R25 R24 K27 ["Text"]
      210 GETTABLEKS                       R25 R2 K80 ["purchaseDialog"]
      212 GETTABLEKS                       R25 R25 K81 ["promptText"]
      214 SETTABLEKS                       R25 R24 K66 ["TextColor"]
      216 GETIMPORT                        R25 K83 [Enum.TextXAlignment.Left]
      218 SETTABLEKS                       R25 R24 K68 ["TextXAlignment"]
      220 GETIMPORT                        R25 K84 [Enum.TextYAlignment.Top]
      222 SETTABLEKS                       R25 R24 K69 ["TextYAlignment"]
      224 CALL                             R22 2 1
      225 SETTABLEKS                       R22 R21 K57 ["Prompt"]
      227 CALL                             R18 3 1
      228 SETTABLEKS                       R18 R17 K40 ["Container"]
      230 CALL                             R14 3 -1
      231 RETURN                           R14 -1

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
       26 GETTABLEKS                       R6 R3 K10 ["UI"]
       28 GETTABLEKS                       R6 R6 K11 ["Pane"]
       30 GETIMPORT                        R7 K6 [require]
       32 GETTABLEKS                       R8 R0 K12 ["Src"]
       34 GETTABLEKS                       R8 R8 K13 ["Components"]
       36 GETTABLEKS                       R8 R8 K14 ["ToolboxStyledDialog"]
       38 CALL                             R7 1 1
       39 GETTABLEKS                       R8 R5 K15 ["TextLabel"]
       41 GETTABLEKS                       R9 R4 K13 ["Components"]
       43 GETTABLEKS                       R9 R9 K16 ["Dialog"]
       45 GETTABLEKS                       R10 R4 K17 ["Util"]
       47 GETTABLEKS                       R10 R10 K18 ["StudioUri"]
       49 GETIMPORT                        R11 K6 [require]
       51 GETTABLEKS                       R12 R0 K12 ["Src"]
       53 GETTABLEKS                       R12 R12 K13 ["Components"]
       55 GETTABLEKS                       R12 R12 K19 ["PurchaseFlow"]
       57 GETTABLEKS                       R12 R12 K20 ["PurchaseDialog"]
       59 CALL                             R11 1 1
       60 GETTABLEKS                       R12 R0 K12 ["Src"]
       62 GETTABLEKS                       R12 R12 K17 ["Util"]
       64 GETIMPORT                        R13 K6 [require]
       66 GETTABLEKS                       R14 R12 K21 ["Constants"]
       68 CALL                             R13 1 1
       69 GETIMPORT                        R14 K6 [require]
       71 GETTABLEKS                       R15 R12 K22 ["LayoutOrderIterator"]
       73 CALL                             R14 1 1
       74 GETTABLEKS                       R15 R13 K16 ["Dialog"]
       76 GETTABLEKS                       R16 R3 K23 ["ContextServices"]
       78 GETTABLEKS                       R16 R16 K24 ["Stylizer"]
       80 GETTABLEKS                       R17 R3 K23 ["ContextServices"]
       82 GETTABLEKS                       R18 R17 K25 ["withContext"]
       84 GETIMPORT                        R19 K6 [require]
       86 GETTABLEKS                       R20 R0 K12 ["Src"]
       88 GETTABLEKS                       R20 R20 K26 ["Types"]
       90 GETTABLEKS                       R20 R20 K27 ["MarketplaceFiatServiceTypes"]
       92 CALL                             R19 1 1
       93 GETIMPORT                        R20 K6 [require]
       95 GETTABLEKS                       R21 R0 K12 ["Src"]
       97 GETTABLEKS                       R21 R21 K28 ["Flags"]
       99 GETTABLEKS                       R21 R21 K29 ["getFFlagToolboxMigrateStyledDialog"]
      101 CALL                             R20 1 1
      102 DUPCLOSURE                       R21 K30 [PROTO_1]
      103 CAPTURE                          VAL R17
      104 CAPTURE                          VAL R16
      105 CAPTURE                          VAL R14
      106 CAPTURE                          VAL R15
      107 CAPTURE                          VAL R2
      108 CAPTURE                          VAL R20
      109 CAPTURE                          VAL R9
      110 CAPTURE                          VAL R10
      111 CAPTURE                          VAL R7
      112 CAPTURE                          VAL R6
      113 CAPTURE                          VAL R8
      114 RETURN                           R21 1
