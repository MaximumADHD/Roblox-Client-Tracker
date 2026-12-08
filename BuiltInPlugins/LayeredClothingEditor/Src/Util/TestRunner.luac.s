PROTO_0:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+7]
        2 GETUPVAL                         R0 0
        3 GETUPVAL                         R1 1
        4 GETUPVAL                         R2 2
        5 GETUPVAL                         R3 3
        6 GETUPVAL                         R4 4
        7 GETUPVAL                         R5 5
        8 CALL                             R0 5 0
        9 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R3 0
        1 NEWTABLE                         R5 0 0
        3 NAMECALL                         R3 R3 K0 ["Set"]
        5 CALL                             R3 2 0
        6 GETUPVAL                         R3 1
        7 GETTABLEKS                       R3 R3 K1 ["new"]
        9 CALL                             R3 0 1
       10 NEWTABLE                         R4 0 1
       12 GETUPVAL                         R5 2
       13 GETTABLEKS                       R5 R5 K2 ["thunkMiddleware"]
       15 SETLIST                          R4 R5 1 [1]
       17 GETUPVAL                         R5 2
       18 GETTABLEKS                       R5 R5 K3 ["Store"]
       20 GETTABLEKS                       R5 R5 K1 ["new"]
       22 GETUPVAL                         R6 3
       23 LOADNIL                          R7
       24 MOVE                             R8 R4
       25 CALL                             R5 3 1
       26 GETUPVAL                         R6 4
       27 GETTABLEKS                       R6 R6 K1 ["new"]
       29 GETUPVAL                         R7 5
       30 GETTABLEKS                       R7 R7 K4 ["SIGNAL_KEYS"]
       32 CALL                             R6 1 1
       33 GETUPVAL                         R7 6
       34 GETTABLEKS                       R7 R7 K1 ["new"]
       36 CALL                             R7 0 1
       37 GETUPVAL                         R8 7
       38 GETTABLEKS                       R8 R8 K5 ["mock"]
       40 CALL                             R8 0 1
       41 GETUPVAL                         R9 8
       42 GETTABLEKS                       R9 R9 K5 ["mock"]
       44 CALL                             R9 0 1
       45 GETUPVAL                         R10 9
       46 GETTABLEKS                       R10 R10 K5 ["mock"]
       48 CALL                             R10 0 1
       49 GETUPVAL                         R11 10
       50 GETTABLEKS                       R11 R11 K5 ["mock"]
       52 CALL                             R11 0 1
       53 GETUPVAL                         R12 11
       54 GETTABLEKS                       R12 R12 K6 ["Localization"]
       56 GETTABLEKS                       R12 R12 K5 ["mock"]
       58 DUPTABLE                         R13 K8 [{"libraries"}]
       59 NEWTABLE                         R14 1 0
       61 GETUPVAL                         R15 12
       62 GETTABLEKS                       R15 R15 K9 ["Resources"]
       64 GETTABLEKS                       R15 R15 K10 ["LOCALIZATION_PROJECT_NAME"]
       66 DUPTABLE                         R16 K13 [{"stringResourceTable", "translationResourceTable"}]
       67 GETUPVAL                         R17 12
       68 GETTABLEKS                       R17 R17 K9 ["Resources"]
       70 GETTABLEKS                       R17 R17 K14 ["SourceStrings"]
       72 SETTABLEKS                       R17 R16 K11 ["stringResourceTable"]
       74 GETUPVAL                         R17 12
       75 GETTABLEKS                       R17 R17 K9 ["Resources"]
       77 GETTABLEKS                       R17 R17 K15 ["LocalizedStrings"]
       79 SETTABLEKS                       R17 R16 K12 ["translationResourceTable"]
       81 SETTABLE                         R16 R14 R15
       82 SETTABLEKS                       R14 R13 K7 ["libraries"]
       84 CALL                             R12 1 1
       85 GETUPVAL                         R13 13
       86 GETTABLEKS                       R13 R13 K1 ["new"]
       88 CALL                             R13 0 1
       89 GETUPVAL                         R16 5
       90 GETTABLEKS                       R16 R16 K16 ["DEFAULT_FALLOFF"]
       92 NAMECALL                         R14 R13 K17 ["setFalloff"]
       94 CALL                             R14 2 0
       95 GETUPVAL                         R14 14
       96 GETTABLEKS                       R14 R14 K1 ["new"]
       98 NEWTABLE                         R15 1 0
      100 GETUPVAL                         R16 5
      101 GETTABLEKS                       R16 R16 K18 ["TOOL_MODE"]
      103 GETTABLEKS                       R16 R16 K19 ["Point"]
      105 SETTABLE                         R13 R15 R16
      106 CALL                             R14 1 1
      107 GETUPVAL                         R15 15
      108 GETTABLEKS                       R15 R15 K1 ["new"]
      110 CALL                             R15 0 1
      111 GETUPVAL                         R16 16
      112 NEWTABLE                         R17 0 16
      114 MOVE                             R18 R11
      115 GETUPVAL                         R19 11
      116 GETTABLEKS                       R19 R19 K20 ["Analytics"]
      118 GETTABLEKS                       R19 R19 K5 ["mock"]
      120 CALL                             R19 0 1
      121 MOVE                             R20 R12
      122 GETUPVAL                         R21 11
      123 GETTABLEKS                       R21 R21 K3 ["Store"]
      125 GETTABLEKS                       R21 R21 K1 ["new"]
      127 MOVE                             R22 R5
      128 CALL                             R21 1 1
      129 GETUPVAL                         R22 11
      130 GETTABLEKS                       R22 R22 K21 ["API"]
      132 GETTABLEKS                       R22 R22 K1 ["new"]
      134 DUPTABLE                         R23 K23 [{"networking"}]
      135 GETUPVAL                         R24 17
      136 GETTABLEKS                       R24 R24 K24 ["Networking"]
      138 GETTABLEKS                       R24 R24 K5 ["mock"]
      140 DUPTABLE                         R25 K26 [{"onRequest"}]
      141 GETUPVAL                         R26 18
      142 SETTABLEKS                       R26 R25 K25 ["onRequest"]
      144 CALL                             R24 1 1
      145 SETTABLEKS                       R24 R23 K22 ["networking"]
      147 CALL                             R22 1 1
      148 GETUPVAL                         R23 11
      149 GETTABLEKS                       R23 R23 K27 ["Plugin"]
      151 GETTABLEKS                       R23 R23 K1 ["new"]
      153 MOVE                             R24 R3
      154 CALL                             R23 1 1
      155 GETUPVAL                         R24 11
      156 GETTABLEKS                       R24 R24 K28 ["Mouse"]
      158 GETTABLEKS                       R24 R24 K1 ["new"]
      160 NAMECALL                         R25 R3 K29 ["GetMouse"]
      162 CALL                             R25 1 -1
      163 CALL                             R24 -1 1
      164 GETUPVAL                         R25 11
      165 GETTABLEKS                       R25 R25 K30 ["PluginActions"]
      167 GETTABLEKS                       R25 R25 K1 ["new"]
      169 MOVE                             R26 R3
      170 GETUPVAL                         R27 19
      171 MOVE                             R28 R3
      172 MOVE                             R29 R12
      173 CALL                             R27 2 -1
      174 CALL                             R25 -1 1
      175 GETUPVAL                         R26 11
      176 GETTABLEKS                       R26 R26 K31 ["Focus"]
      178 GETTABLEKS                       R26 R26 K1 ["new"]
      180 MOVE                             R27 R1
      181 CALL                             R26 1 1
      182 MOVE                             R27 R6
      183 MOVE                             R28 R7
      184 MOVE                             R29 R15
      185 MOVE                             R30 R14
      186 MOVE                             R31 R8
      187 MOVE                             R32 R9
      188 MOVE                             R33 R10
      189 SETLIST                          R17 R18 16 [1]
      191 MOVE                             R18 R0
      192 CALL                             R16 2 1
      193 GETUPVAL                         R17 20
      194 GETTABLEKS                       R17 R17 K32 ["mount"]
      196 MOVE                             R18 R16
      197 MOVE                             R19 R1
      198 CALL                             R17 2 1
      199 NEWCLOSURE                       R19 P0
      200 CAPTURE                          VAL R2
      201 CAPTURE                          VAL R1
      202 CAPTURE                          VAL R5
      203 CAPTURE                          VAL R7
      204 CAPTURE                          VAL R3
      205 CAPTURE                          VAL R15
      206 FASTPCALL                        pcall 1 ; [+2]
      207 GETIMPORT                        R18 K34 [pcall]
      209 CALL                             R18 1 2
      210 GETUPVAL                         R20 20
      211 GETTABLEKS                       R20 R20 K35 ["unmount"]
      213 MOVE                             R21 R17
      214 CALL                             R20 1 0
      215 NAMECALL                         R20 R1 K36 ["Destroy"]
      217 CALL                             R20 1 0
      218 NAMECALL                         R20 R5 K37 ["destruct"]
      220 CALL                             R20 1 0
      221 GETUPVAL                         R20 21
      222 GETTABLEKS                       R20 R20 K38 ["cleanTempInstances"]
      224 CALL                             R20 0 0
      225 JUMPIF                           R18 ; [+4]
      226 GETIMPORT                        R20 K40 [error]
      228 MOVE                             R21 R19
      229 CALL                             R20 1 0
      230 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+2]
        2 GETUPVAL                         R0 0
        3 CALL                             R0 0 0
        4 RETURN                           R0 0

PROTO_3:
        0 NEWCLOSURE                       R2 P0
        1 CAPTURE                          VAL R0
        2 FASTPCALL                        pcall 1 ; [+2]
        3 GETIMPORT                        R1 K1 [pcall]
        5 CALL                             R1 1 2
        6 GETUPVAL                         R3 0
        7 GETTABLEKS                       R3 R3 K2 ["cleanTempInstances"]
        9 CALL                             R3 0 0
       10 JUMPIF                           R1 ; [+4]
       11 GETIMPORT                        R3 K4 [error]
       13 MOVE                             R4 R2
       14 CALL                             R3 1 0
       15 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R2 0
        1 DUPTABLE                         R3 K1 [{"test"}]
        2 SETTABLEKS                       R0 R3 K0 ["test"]
        4 GETIMPORT                        R4 K4 [Instance.new]
        6 LOADK                            R5 K5 ["ScreenGui"]
        7 CALL                             R4 1 1
        8 MOVE                             R5 R1
        9 CALL                             R2 3 0
       10 RETURN                           R0 0

PROTO_5:
        0 GETIMPORT                        R0 K2 [Instance.new]
        2 LOADK                            R1 K3 ["ScreenGui"]
        3 GETIMPORT                        R2 K5 [game]
        5 LOADK                            R4 K6 ["CoreGui"]
        6 NAMECALL                         R2 R2 K7 ["GetService"]
        8 CALL                             R2 2 -1
        9 CALL                             R0 -1 1
       10 LOADK                            R1 K8 ["PluginMockGui"]
       11 SETTABLEKS                       R1 R0 K9 ["Name"]
       13 GETIMPORT                        R1 K13 [Enum.ZIndexBehavior.Sibling]
       15 SETTABLEKS                       R1 R0 K11 ["ZIndexBehavior"]
       17 RETURN                           R0 1

PROTO_6:
        0 GETUPVAL                         R1 0
        1 DUPTABLE                         R2 K1 [{"LayeredClothingEditor"}]
        2 GETUPVAL                         R3 1
        3 GETTABLEKS                       R3 R3 K2 ["createElement"]
        5 GETUPVAL                         R4 2
        6 CALL                             R3 1 1
        7 SETTABLEKS                       R3 R2 K0 ["LayeredClothingEditor"]
        9 GETIMPORT                        R3 K5 [Instance.new]
       11 LOADK                            R4 K6 ["ScreenGui"]
       12 GETIMPORT                        R5 K8 [game]
       14 LOADK                            R7 K9 ["CoreGui"]
       15 NAMECALL                         R5 R5 K10 ["GetService"]
       17 CALL                             R5 2 -1
       18 CALL                             R3 -1 1
       19 LOADK                            R4 K11 ["PluginMockGui"]
       20 SETTABLEKS                       R4 R3 K12 ["Name"]
       22 GETIMPORT                        R4 K16 [Enum.ZIndexBehavior.Sibling]
       24 SETTABLEKS                       R4 R3 K14 ["ZIndexBehavior"]
       26 MOVE                             R4 R0
       27 CALL                             R1 3 0
       28 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["Selection"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [script]
        9 GETTABLEKS                       R1 R1 K6 ["Parent"]
       11 GETTABLEKS                       R1 R1 K6 ["Parent"]
       13 GETTABLEKS                       R1 R1 K6 ["Parent"]
       15 GETIMPORT                        R2 K8 [require]
       17 GETTABLEKS                       R3 R1 K9 ["Packages"]
       19 GETTABLEKS                       R3 R3 K10 ["Roact"]
       21 CALL                             R2 1 1
       22 GETIMPORT                        R3 K8 [require]
       24 GETTABLEKS                       R4 R1 K9 ["Packages"]
       26 GETTABLEKS                       R4 R4 K11 ["Rodux"]
       28 CALL                             R3 1 1
       29 GETIMPORT                        R4 K8 [require]
       31 GETTABLEKS                       R5 R1 K9 ["Packages"]
       33 GETTABLEKS                       R5 R5 K12 ["AvatarToolsShared"]
       35 CALL                             R4 1 1
       36 GETTABLEKS                       R5 R1 K9 ["Packages"]
       38 GETTABLEKS                       R5 R5 K13 ["LuaMeshEditingModule"]
       40 GETIMPORT                        R6 K8 [require]
       42 GETTABLEKS                       R7 R5 K14 ["Tools"]
       44 GETTABLEKS                       R7 R7 K15 ["PointTool"]
       46 CALL                             R6 1 1
       47 GETTABLEKS                       R7 R4 K16 ["Contexts"]
       49 GETTABLEKS                       R7 R7 K17 ["LuaMeshEditingModuleContext"]
       51 GETTABLEKS                       R8 R4 K16 ["Contexts"]
       53 GETTABLEKS                       R8 R8 K18 ["Signals"]
       55 GETTABLEKS                       R9 R4 K16 ["Contexts"]
       57 GETTABLEKS                       R9 R9 K19 ["PreviewContext"]
       59 GETTABLEKS                       R10 R4 K16 ["Contexts"]
       61 GETTABLEKS                       R10 R10 K20 ["EditingItemContext"]
       63 GETTABLEKS                       R11 R4 K16 ["Contexts"]
       65 GETTABLEKS                       R11 R11 K21 ["AssetServiceWrapper"]
       67 GETTABLEKS                       R12 R4 K16 ["Contexts"]
       69 GETTABLEKS                       R12 R12 K22 ["StudioServiceWrapper"]
       71 GETTABLEKS                       R13 R4 K16 ["Contexts"]
       73 GETTABLEKS                       R13 R13 K23 ["MannequinContext"]
       75 GETIMPORT                        R14 K8 [require]
       77 GETTABLEKS                       R15 R1 K24 ["Src"]
       79 GETTABLEKS                       R15 R15 K25 ["Resources"]
       81 GETTABLEKS                       R15 R15 K26 ["PluginTheme"]
       83 CALL                             R14 1 1
       84 GETIMPORT                        R15 K8 [require]
       86 GETTABLEKS                       R16 R1 K9 ["Packages"]
       88 GETTABLEKS                       R16 R16 K27 ["Framework"]
       90 CALL                             R15 1 1
       91 GETTABLEKS                       R16 R15 K28 ["ContextServices"]
       93 GETTABLEKS                       R17 R15 K29 ["TestHelpers"]
       95 GETTABLEKS                       R18 R15 K30 ["Http"]
       97 GETTABLEKS                       R19 R17 K31 ["provideMockContext"]
       99 GETTABLEKS                       R20 R17 K32 ["Instances"]
      101 GETTABLEKS                       R20 R20 K33 ["MockPlugin"]
      103 GETIMPORT                        R21 K8 [require]
      105 GETTABLEKS                       R22 R1 K24 ["Src"]
      107 GETTABLEKS                       R22 R22 K34 ["Util"]
      109 GETTABLEKS                       R22 R22 K35 ["Constants"]
      111 CALL                             R21 1 1
      112 GETIMPORT                        R22 K8 [require]
      114 GETTABLEKS                       R23 R1 K24 ["Src"]
      116 GETTABLEKS                       R23 R23 K34 ["Util"]
      118 GETTABLEKS                       R23 R23 K36 ["TestHelper"]
      120 CALL                             R22 1 1
      121 GETIMPORT                        R23 K8 [require]
      123 GETTABLEKS                       R24 R1 K24 ["Src"]
      125 GETTABLEKS                       R24 R24 K34 ["Util"]
      127 GETTABLEKS                       R24 R24 K37 ["makePluginActions"]
      129 CALL                             R23 1 1
      130 GETIMPORT                        R24 K8 [require]
      132 GETTABLEKS                       R25 R1 K24 ["Src"]
      134 GETTABLEKS                       R25 R25 K34 ["Util"]
      136 GETTABLEKS                       R25 R25 K38 ["makeMockNetworkLayer"]
      138 CALL                             R24 1 1
      139 GETIMPORT                        R25 K8 [require]
      141 GETTABLEKS                       R26 R1 K24 ["Src"]
      143 GETTABLEKS                       R26 R26 K39 ["Reducers"]
      145 GETTABLEKS                       R26 R26 K40 ["MainReducer"]
      147 CALL                             R25 1 1
      148 GETIMPORT                        R26 K8 [require]
      150 GETTABLEKS                       R27 R1 K24 ["Src"]
      152 GETTABLEKS                       R27 R27 K41 ["Components"]
      154 GETTABLEKS                       R27 R27 K42 ["LayeredClothingEditor"]
      156 CALL                             R26 1 1
      157 NEWTABLE                         R27 4 0
      159 DUPCLOSURE                       R28 K43 [PROTO_1]
      160 CAPTURE                          VAL R0
      161 CAPTURE                          VAL R20
      162 CAPTURE                          VAL R3
      163 CAPTURE                          VAL R25
      164 CAPTURE                          VAL R8
      165 CAPTURE                          VAL R21
      166 CAPTURE                          VAL R10
      167 CAPTURE                          VAL R11
      168 CAPTURE                          VAL R12
      169 CAPTURE                          VAL R13
      170 CAPTURE                          VAL R14
      171 CAPTURE                          VAL R16
      172 CAPTURE                          VAL R4
      173 CAPTURE                          VAL R6
      174 CAPTURE                          VAL R7
      175 CAPTURE                          VAL R9
      176 CAPTURE                          VAL R19
      177 CAPTURE                          VAL R18
      178 CAPTURE                          VAL R24
      179 CAPTURE                          VAL R23
      180 CAPTURE                          VAL R2
      181 CAPTURE                          VAL R22
      182 DUPCLOSURE                       R29 K44 [PROTO_3]
      183 CAPTURE                          VAL R22
      184 SETTABLEKS                       R29 R27 K45 ["runTestMinimal"]
      186 DUPCLOSURE                       R29 K46 [PROTO_4]
      187 CAPTURE                          VAL R28
      188 SETTABLEKS                       R29 R27 K47 ["runComponentTest"]
      190 DUPCLOSURE                       R29 K48 [PROTO_5]
      191 DUPCLOSURE                       R30 K49 [PROTO_6]
      192 CAPTURE                          VAL R28
      193 CAPTURE                          VAL R2
      194 CAPTURE                          VAL R26
      195 SETTABLEKS                       R30 R27 K50 ["runMountedPluginTest"]
      197 RETURN                           R27 1
