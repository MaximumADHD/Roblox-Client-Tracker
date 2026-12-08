PROTO_0:
        0 MOVE                             R2 R1
        1 JUMPIF                           R2 ; [+5]
        2 GETIMPORT                        R2 K1 [next]
        4 GETTABLEKS                       R3 R0 K2 ["instances"]
        6 CALL                             R2 1 1
        7 MOVE                             R3 R2
        8 JUMPIFNOT                        R3 ; [+2]
        9 GETTABLEKS                       R3 R2 K3 ["PublishAssetType"]
       11 JUMPIFNOT                        R3 ; [+7]
       12 GETUPVAL                         R5 0
       13 GETTABLEKS                       R5 R5 K4 ["ASSET_TYPE_TO_MAKEUP_TYPE"]
       15 GETTABLE                         R4 R5 R3
       16 JUMPIFNOT                        R4 ; [+2]
       17 LOADK                            R4 K5 ["MakeupAsset"]
       18 RETURN                           R4 1
       19 JUMPIFNOT                        R3 ; [+10]
       20 GETIMPORT                        R4 K8 [table.find]
       22 GETUPVAL                         R5 0
       23 GETTABLEKS                       R5 R5 K9 ["CLOTHING_ASSET_TYPES"]
       25 MOVE                             R6 R3
       26 CALL                             R4 2 1
       27 JUMPIFNOT                        R4 ; [+2]
       28 LOADK                            R4 K10 ["Layered"]
       29 RETURN                           R4 1
       30 LOADK                            R4 K11 ["Rigid"]
       31 RETURN                           R4 1

PROTO_1:
        0 GETIMPORT                        R1 K2 [table.clone]
        2 MOVE                             R2 R0
        3 CALL                             R1 1 1
        4 MOVE                             R0 R1
        5 GETUPVAL                         R1 0
        6 GETTABLEKS                       R1 R1 K3 ["meshPart"]
        8 GETUPVAL                         R2 0
        9 SETTABLE                         R2 R0 R1
       10 RETURN                           R0 1

PROTO_2:
        0 GETUPVAL                         R1 0
        1 NEWCLOSURE                       R2 P0
        2 CAPTURE                          VAL R0
        3 CALL                             R1 1 0
        4 RETURN                           R0 0

PROTO_3:
        0 DUPTABLE                         R2 K3 [{"createdInstance", "palette", "worldModel"}]
        1 GETTABLEKS                       R4 R0 K4 ["instances"]
        3 GETTABLE                         R3 R4 R1
        4 SETTABLEKS                       R3 R2 K0 ["createdInstance"]
        6 SETTABLEKS                       R1 R2 K1 ["palette"]
        8 GETTABLEKS                       R3 R0 K2 ["worldModel"]
       10 SETTABLEKS                       R3 R2 K2 ["worldModel"]
       12 RETURN                           R2 1

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["collectArray"]
        3 GETUPVAL                         R1 1
        4 DUPCLOSURE                       R2 K1 [PROTO_3]
        5 CALL                             R0 2 1
        6 GETUPVAL                         R1 2
        7 GETTABLEKS                       R1 R1 K2 ["assign"]
        9 MOVE                             R2 R0
       10 GETUPVAL                         R3 0
       11 GETTABLEKS                       R3 R3 K3 ["values"]
       13 GETUPVAL                         R4 3
       14 CALL                             R3 1 -1
       15 CALL                             R1 -1 0
       16 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R2 R0 K0 ["AbsoluteSize"]
        3 CALL                             R1 1 0
        4 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R1 0
        1 NAMECALL                         R1 R1 K0 ["use"]
        3 CALL                             R1 1 1
        4 GETUPVAL                         R2 1
        5 LOADK                            R4 K1 ["DisambiguationMenu"]
        6 NAMECALL                         R2 R2 K0 ["use"]
        8 CALL                             R2 2 1
        9 GETUPVAL                         R3 2
       10 GETTABLEKS                       R3 R3 K0 ["use"]
       12 CALL                             R3 0 1
       13 NAMECALL                         R3 R3 K2 ["get"]
       15 CALL                             R3 1 1
       16 GETUPVAL                         R4 3
       17 GETTABLEKS                       R4 R4 K3 ["useState"]
       19 NEWTABLE                         R5 0 0
       21 CALL                             R4 1 2
       22 GETUPVAL                         R6 3
       23 GETTABLEKS                       R6 R6 K3 ["useState"]
       25 NEWTABLE                         R7 0 0
       27 CALL                             R6 1 2
       28 GETUPVAL                         R8 3
       29 GETTABLEKS                       R8 R8 K4 ["useCallback"]
       31 NEWCLOSURE                       R9 P0
       32 CAPTURE                          VAL R7
       33 NEWTABLE                         R10 0 0
       35 CALL                             R8 2 1
       36 GETUPVAL                         R9 4
       37 DUPTABLE                         R10 K7 [{"loneMeshParts", "addLoneMeshPartAssignment"}]
       38 GETTABLEKS                       R11 R0 K5 ["loneMeshParts"]
       40 SETTABLEKS                       R11 R10 K5 ["loneMeshParts"]
       42 SETTABLEKS                       R8 R10 K6 ["addLoneMeshPartAssignment"]
       44 CALL                             R9 1 0
       45 LOADB                            R9 1
       46 GETTABLEKS                       R10 R0 K8 ["ambiguousAssets"]
       48 LOADNIL                          R11
       49 LOADNIL                          R12
       50 FORGPREP                         R10
       51 GETTABLE                         R15 R4 R14
       52 JUMPIFNOTEQKNIL                  R15 ; [+3]
       54 LOADB                            R9 0
       55 JUMP                             ; [+2]
       56 FORGLOOP                         R10 2 ; [-6]
       58 JUMPIFNOT                        R9 ; [+12]
       59 GETTABLEKS                       R10 R0 K5 ["loneMeshParts"]
       61 LOADNIL                          R11
       62 LOADNIL                          R12
       63 FORGPREP                         R10
       64 GETTABLE                         R15 R6 R14
       65 JUMPIFNOTEQKNIL                  R15 ; [+3]
       67 LOADB                            R9 0
       68 JUMP                             ; [+2]
       69 FORGLOOP                         R10 2 ; [-6]
       71 GETUPVAL                         R10 5
       72 CALL                             R10 0 1
       73 GETUPVAL                         R11 3
       74 GETTABLEKS                       R11 R11 K3 ["useState"]
       76 GETTABLEKS                       R12 R2 K9 ["MinContentSize"]
       78 CALL                             R11 1 2
       79 GETUPVAL                         R13 6
       80 GETTABLEKS                       R13 R13 K10 ["new"]
       82 CALL                             R13 0 1
       83 GETUPVAL                         R14 3
       84 GETTABLEKS                       R14 R14 K3 ["useState"]
       86 LOADNIL                          R15
       87 CALL                             R14 1 2
       88 GETUPVAL                         R16 3
       89 GETTABLEKS                       R16 R16 K4 ["useCallback"]
       91 NEWCLOSURE                       R17 P1
       92 CAPTURE                          UPVAL U7
       93 CAPTURE                          VAL R4
       94 CAPTURE                          VAL R0
       95 CAPTURE                          VAL R6
       96 NEWTABLE                         R18 0 3
       98 MOVE                             R19 R4
       99 MOVE                             R20 R6
      100 GETTABLEKS                       R21 R0 K11 ["assign"]
      102 SETLIST                          R18 R19 3 [1]
      104 CALL                             R16 2 1
      105 GETUPVAL                         R17 3
      106 GETTABLEKS                       R17 R17 K12 ["createElement"]
      108 GETUPVAL                         R18 8
      109 GETTABLEKS                       R18 R18 K13 ["Dialog"]
      111 DUPTABLE                         R19 K22 [{["Title"] = "", ["MinContentSize"], ["Size"], ["Modal"] = True, ["OnClose"], ["Enabled"] = True, ["PluginDesign"]}]
      112 GETUPVAL                         R20 9
      113 SETTABLEKS                       R20 R19 K9 ["MinContentSize"]
      115 SETTABLEKS                       R11 R19 K16 ["Size"]
      117 GETTABLEKS                       R20 R0 K23 ["close"]
      119 SETTABLEKS                       R20 R19 K19 ["OnClose"]
      121 GETUPVAL                         R21 10
      122 JUMPIFNOT                        R21 ; [+2]
      123 MOVE                             R20 R3
      124 JUMP                             ; [+1]
      125 LOADNIL                          R20
      126 SETTABLEKS                       R20 R19 K21 ["PluginDesign"]
      128 DUPTABLE                         R20 K25 [{"OverlayProviderWrapper"}]
      129 GETUPVAL                         R21 3
      130 GETTABLEKS                       R21 R21 K12 ["createElement"]
      132 GETUPVAL                         R22 11
      133 DUPTABLE                         R23 K27 [{"gui"}]
      134 SETTABLEKS                       R14 R23 K26 ["gui"]
      136 DUPTABLE                         R24 K31 [{"StyleLink", "MainContainer", "Overlay"}]
      137 GETUPVAL                         R26 10
      138 JUMPIF                           R26 ; [+9]
      139 GETUPVAL                         R25 3
      140 GETTABLEKS                       R25 R25 K12 ["createElement"]
      142 LOADK                            R26 K28 ["StyleLink"]
      143 DUPTABLE                         R27 K33 [{"StyleSheet"}]
      144 SETTABLEKS                       R3 R27 K32 ["StyleSheet"]
      146 CALL                             R25 2 1
      147 JUMP                             ; [+1]
      148 LOADNIL                          R25
      149 SETTABLEKS                       R25 R24 K28 ["StyleLink"]
      151 GETUPVAL                         R25 3
      152 GETTABLEKS                       R25 R25 K12 ["createElement"]
      154 GETUPVAL                         R26 12
      155 DUPTABLE                         R27 K38 [{["onAbsoluteSizeChanged"], ["Size"], ["tag"] = "col gap-large padding-left-large", ["LayoutOrder"]}]
      156 NEWCLOSURE                       R28 P2
      157 CAPTURE                          VAL R12
      158 SETTABLEKS                       R28 R27 K34 ["onAbsoluteSizeChanged"]
      160 GETIMPORT                        R28 K41 [UDim2.fromOffset]
      162 LOADN                            R29 500
      163 LOADN                            R30 312
      164 CALL                             R28 2 1
      165 SETTABLEKS                       R28 R27 K16 ["Size"]
      167 NAMECALL                         R28 R13 K42 ["getNextOrder"]
      169 CALL                             R28 1 1
      170 SETTABLEKS                       R28 R27 K37 ["LayoutOrder"]
      172 DUPTABLE                         R28 K45 [{"Title", "ScrollArea", "Footer"}]
      173 GETUPVAL                         R29 3
      174 GETTABLEKS                       R29 R29 K12 ["createElement"]
      176 GETUPVAL                         R30 13
      177 DUPTABLE                         R31 K48 [{["Text"], ["tag"] = "auto-xy padding-top-medium text-title-medium content-emphasis", ["LayoutOrder"]}]
      178 LOADK                            R34 K1 ["DisambiguationMenu"]
      179 LOADK                            R35 K49 ["ConfigureAssetCategory"]
      180 NAMECALL                         R32 R1 K50 ["getText"]
      182 CALL                             R32 3 1
      183 SETTABLEKS                       R32 R31 K46 ["Text"]
      185 NAMECALL                         R32 R13 K42 ["getNextOrder"]
      187 CALL                             R32 1 1
      188 SETTABLEKS                       R32 R31 K37 ["LayoutOrder"]
      190 CALL                             R29 2 1
      191 SETTABLEKS                       R29 R28 K14 ["Title"]
      193 GETUPVAL                         R29 3
      194 GETTABLEKS                       R29 R29 K12 ["createElement"]
      196 GETUPVAL                         R30 14
      197 DUPTABLE                         R31 K61 [{["ambiguousAssets"], ["selections"], ["setSelections"], ["loneMeshParts"], ["loneMeshPartAssignments"], ["addLoneMeshPartAssignment"], ["getAssetTypeLabel"], ["layoutOrder"], ["scrollHeight"] = 204, ["dialogWidth"] = 500, ["uniqueKey"]}]
      198 GETTABLEKS                       R32 R0 K8 ["ambiguousAssets"]
      200 SETTABLEKS                       R32 R31 K8 ["ambiguousAssets"]
      202 SETTABLEKS                       R4 R31 K51 ["selections"]
      204 SETTABLEKS                       R5 R31 K52 ["setSelections"]
      206 GETTABLEKS                       R32 R0 K5 ["loneMeshParts"]
      208 SETTABLEKS                       R32 R31 K5 ["loneMeshParts"]
      210 SETTABLEKS                       R6 R31 K53 ["loneMeshPartAssignments"]
      212 SETTABLEKS                       R8 R31 K6 ["addLoneMeshPartAssignment"]
      214 GETUPVAL                         R32 15
      215 SETTABLEKS                       R32 R31 K54 ["getAssetTypeLabel"]
      217 NAMECALL                         R32 R13 K42 ["getNextOrder"]
      219 CALL                             R32 1 1
      220 SETTABLEKS                       R32 R31 K55 ["layoutOrder"]
      222 SETTABLEKS                       R10 R31 K60 ["uniqueKey"]
      224 CALL                             R29 2 1
      225 SETTABLEKS                       R29 R28 K43 ["ScrollArea"]
      227 GETUPVAL                         R29 3
      228 GETTABLEKS                       R29 R29 K12 ["createElement"]
      230 GETUPVAL                         R30 16
      231 DUPTABLE                         R31 K65 [{"onSave", "onCancel", "allSelectionsMade", "layoutOrder"}]
      232 SETTABLEKS                       R16 R31 K62 ["onSave"]
      234 GETTABLEKS                       R32 R0 K23 ["close"]
      236 SETTABLEKS                       R32 R31 K63 ["onCancel"]
      238 SETTABLEKS                       R9 R31 K64 ["allSelectionsMade"]
      240 NAMECALL                         R32 R13 K42 ["getNextOrder"]
      242 CALL                             R32 1 1
      243 SETTABLEKS                       R32 R31 K55 ["layoutOrder"]
      245 CALL                             R29 2 1
      246 SETTABLEKS                       R29 R28 K44 ["Footer"]
      248 CALL                             R25 3 1
      249 SETTABLEKS                       R25 R24 K29 ["MainContainer"]
      251 GETUPVAL                         R25 3
      252 GETTABLEKS                       R25 R25 K12 ["createElement"]
      254 GETUPVAL                         R26 12
      255 DUPTABLE                         R27 K70 [{["tag"] = "size-full", ["ref"], ["ZIndex"] = 100}]
      256 SETTABLEKS                       R15 R27 K67 ["ref"]
      258 CALL                             R25 2 1
      259 SETTABLEKS                       R25 R24 K30 ["Overlay"]
      261 CALL                             R21 3 1
      262 SETTABLEKS                       R21 R20 K24 ["OverlayProviderWrapper"]
      264 CALL                             R17 3 -1
      265 RETURN                           R17 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AvatarCompatibilityPreviewer"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Dash"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["Framework"]
       20 CALL                             R2 1 1
       21 GETTABLEKS                       R3 R2 K9 ["SharedFlags"]
       23 GETTABLEKS                       R3 R3 K10 ["getFFlagDevFrameworkUsePluginDesign"]
       25 CALL                             R3 0 1
       26 GETIMPORT                        R4 K5 [require]
       28 GETTABLEKS                       R5 R0 K6 ["Packages"]
       30 GETTABLEKS                       R5 R5 K11 ["React"]
       32 CALL                             R4 1 1
       33 GETIMPORT                        R5 K5 [require]
       35 GETIMPORT                        R6 K1 [script]
       37 GETTABLEKS                       R6 R6 K12 ["DisambiguationMenuFooter"]
       39 CALL                             R5 1 1
       40 GETIMPORT                        R6 K5 [require]
       42 GETIMPORT                        R7 K1 [script]
       44 GETTABLEKS                       R7 R7 K13 ["DisambiguationMenuScrollContent"]
       46 CALL                             R6 1 1
       47 GETIMPORT                        R7 K5 [require]
       49 GETTABLEKS                       R8 R0 K14 ["Src"]
       51 GETTABLEKS                       R8 R8 K15 ["Util"]
       53 GETTABLEKS                       R8 R8 K16 ["Constants"]
       55 CALL                             R7 1 1
       56 GETIMPORT                        R8 K5 [require]
       58 GETTABLEKS                       R9 R0 K14 ["Src"]
       60 GETTABLEKS                       R9 R9 K17 ["Resources"]
       62 GETTABLEKS                       R9 R9 K18 ["Theme"]
       64 CALL                             R8 1 1
       65 GETIMPORT                        R9 K5 [require]
       67 GETTABLEKS                       R10 R0 K14 ["Src"]
       69 GETTABLEKS                       R10 R10 K19 ["Types"]
       71 CALL                             R9 1 1
       72 GETIMPORT                        R10 K5 [require]
       74 GETTABLEKS                       R11 R0 K14 ["Src"]
       76 GETTABLEKS                       R11 R11 K15 ["Util"]
       78 GETTABLEKS                       R11 R11 K20 ["createUniqueKey"]
       80 CALL                             R10 1 1
       81 GETIMPORT                        R11 K5 [require]
       83 GETTABLEKS                       R12 R0 K14 ["Src"]
       85 GETTABLEKS                       R12 R12 K21 ["Components"]
       87 GETTABLEKS                       R12 R12 K22 ["DisambiguationMenu"]
       89 GETTABLEKS                       R12 R12 K23 ["useInferLoneMeshPartAssignment"]
       91 CALL                             R11 1 1
       92 GETTABLEKS                       R12 R2 K24 ["UI"]
       94 GETTABLEKS                       R13 R2 K25 ["ContextServices"]
       96 GETTABLEKS                       R13 R13 K26 ["Localization"]
       98 GETTABLEKS                       R14 R2 K25 ["ContextServices"]
      100 GETTABLEKS                       R14 R14 K27 ["Stylizer"]
      102 GETTABLEKS                       R15 R2 K25 ["ContextServices"]
      104 GETTABLEKS                       R15 R15 K28 ["Design"]
      106 GETTABLEKS                       R16 R2 K15 ["Util"]
      108 GETTABLEKS                       R16 R16 K29 ["LayoutOrderIterator"]
      110 GETIMPORT                        R17 K5 [require]
      112 GETTABLEKS                       R18 R0 K6 ["Packages"]
      114 GETTABLEKS                       R18 R18 K30 ["Foundation"]
      116 CALL                             R17 1 1
      117 GETTABLEKS                       R18 R17 K31 ["OverlayProvider"]
      119 GETTABLEKS                       R19 R17 K32 ["Text"]
      121 GETTABLEKS                       R20 R17 K33 ["View"]
      123 GETIMPORT                        R21 K36 [Vector2.new]
      125 LOADN                            R22 500
      126 LOADN                            R23 312
      127 CALL                             R21 2 1
      128 DUPCLOSURE                       R22 K37 [PROTO_0]
      129 CAPTURE                          VAL R7
      130 DUPCLOSURE                       R23 K38 [PROTO_6]
      131 CAPTURE                          VAL R13
      132 CAPTURE                          VAL R14
      133 CAPTURE                          VAL R15
      134 CAPTURE                          VAL R4
      135 CAPTURE                          VAL R11
      136 CAPTURE                          VAL R10
      137 CAPTURE                          VAL R16
      138 CAPTURE                          VAL R1
      139 CAPTURE                          VAL R12
      140 CAPTURE                          VAL R21
      141 CAPTURE                          VAL R3
      142 CAPTURE                          VAL R18
      143 CAPTURE                          VAL R20
      144 CAPTURE                          VAL R19
      145 CAPTURE                          VAL R6
      146 CAPTURE                          VAL R22
      147 CAPTURE                          VAL R5
      148 RETURN                           R23 1
