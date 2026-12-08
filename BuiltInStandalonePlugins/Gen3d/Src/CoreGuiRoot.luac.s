PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["Util"]
        3 GETTABLEKS                       R0 R0 K1 ["createFoundationDesignBinding"]
        5 CALL                             R0 0 2
        6 GETUPVAL                         R2 1
        7 GETUPVAL                         R3 2
        8 LOADNIL                          R4
        9 LOADNIL                          R5
       10 NEWTABLE                         R6 0 1
       12 MOVE                             R7 R0
       13 SETLIST                          R6 R7 1 [1]
       15 CALL                             R2 4 1
       16 MOVE                             R3 R1
       17 RETURN                           R2 2

PROTO_1:
        0 JUMPIF                           R0 ; [+12]
        1 GETUPVAL                         R1 0
        2 GETTABLEKS                       R1 R1 K0 ["View"]
        4 GETTABLEKS                       R1 R1 K1 ["sendIntent"]
        6 GETUPVAL                         R2 1
        7 GETUPVAL                         R3 0
        8 GETTABLEKS                       R3 R3 K2 ["Intents"]
       10 GETTABLEKS                       R3 R3 K3 ["Close"]
       12 CALL                             R1 2 0
       13 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["current"]
        3 RETURN                           R0 1

PROTO_3:
        0 DUPTABLE                         R0 K2 [{"setEnabled", "isEnabled"}]
        1 NEWCLOSURE                       R1 P0
        2 CAPTURE                          UPVAL U0
        3 CAPTURE                          UPVAL U1
        4 SETTABLEKS                       R1 R0 K0 ["setEnabled"]
        6 NEWCLOSURE                       R1 P1
        7 CAPTURE                          UPVAL U2
        8 SETTABLEKS                       R1 R0 K1 ["isEnabled"]
       10 RETURN                           R0 1

PROTO_4:
        0 GETTABLEKS                       R1 R0 K0 ["Plugin"]
        2 NAMECALL                         R2 R1 K1 ["GetMouse"]
        4 CALL                             R2 1 1
        5 GETIMPORT                        R3 K3 [game]
        7 LOADK                            R5 K4 ["CoreGui"]
        8 NAMECALL                         R3 R3 K5 ["GetService"]
       10 CALL                             R3 2 1
       11 LOADK                            R5 K6 ["Gen3d"]
       12 NAMECALL                         R3 R3 K7 ["FindFirstChild"]
       14 CALL                             R3 2 1
       15 JUMPIFNOT                        R3 ; [+5]
       16 LOADK                            R6 K8 ["Gen3dGui"]
       17 NAMECALL                         R4 R3 K7 ["FindFirstChild"]
       19 CALL                             R4 2 1
       20 JUMP                             ; [+1]
       21 LOADNIL                          R4
       22 GETUPVAL                         R5 0
       23 MOVE                             R6 R1
       24 GETTABLEKS                       R7 R0 K9 ["EditSessionId"]
       26 CALL                             R5 2 1
       27 GETUPVAL                         R6 1
       28 GETTABLEKS                       R6 R6 K10 ["useMemo"]
       30 NEWCLOSURE                       R7 P0
       31 CAPTURE                          UPVAL U2
       32 CAPTURE                          UPVAL U3
       33 CAPTURE                          VAL R1
       34 NEWTABLE                         R8 0 1
       36 MOVE                             R9 R1
       37 SETLIST                          R8 R9 1 [1]
       39 CALL                             R6 2 2
       40 GETUPVAL                         R8 1
       41 GETTABLEKS                       R8 R8 K11 ["useRef"]
       43 LOADB                            R9 0
       44 CALL                             R8 1 1
       45 GETTABLEKS                       R9 R5 K12 ["visible"]
       47 SETTABLEKS                       R9 R8 K13 ["current"]
       49 GETUPVAL                         R9 1
       50 GETTABLEKS                       R9 R9 K10 ["useMemo"]
       52 NEWCLOSURE                       R10 P1
       53 CAPTURE                          UPVAL U4
       54 CAPTURE                          VAL R1
       55 CAPTURE                          VAL R8
       56 NEWTABLE                         R11 0 1
       58 MOVE                             R12 R1
       59 SETLIST                          R11 R12 1 [1]
       61 CALL                             R9 2 1
       62 JUMPIF                           R4 ; [+2]
       63 LOADNIL                          R10
       64 RETURN                           R10 1
       65 GETTABLEKS                       R11 R5 K12 ["visible"]
       67 JUMPIFNOT                        R11 ; [+6]
       68 GETUPVAL                         R10 1
       69 GETTABLEKS                       R10 R10 K14 ["createElement"]
       71 GETUPVAL                         R11 5
       72 CALL                             R10 1 1
       73 JUMP                             ; [+1]
       74 LOADNIL                          R10
       75 GETUPVAL                         R11 6
       76 GETTABLEKS                       R11 R11 K15 ["provide"]
       78 NEWTABLE                         R12 0 5
       80 GETUPVAL                         R13 7
       81 GETTABLEKS                       R13 R13 K16 ["new"]
       83 MOVE                             R14 R1
       84 CALL                             R13 1 1
       85 GETUPVAL                         R14 8
       86 GETTABLEKS                       R14 R14 K16 ["new"]
       88 MOVE                             R15 R2
       89 CALL                             R14 1 1
       90 GETUPVAL                         R15 9
       91 GETTABLEKS                       R15 R15 K16 ["new"]
       93 MOVE                             R16 R6
       94 CALL                             R15 1 1
       95 GETUPVAL                         R16 10
       96 GETUPVAL                         R17 11
       97 GETTABLEKS                       R17 R17 K16 ["new"]
       99 MOVE                             R18 R4
      100 CALL                             R17 1 -1
      101 SETLIST                          R12 R13 -1 [1]
      103 DUPTABLE                         R13 K18 [{"FoundationProvider"}]
      104 GETUPVAL                         R14 1
      105 GETTABLEKS                       R14 R14 K14 ["createElement"]
      107 GETUPVAL                         R15 12
      108 DUPTABLE                         R16 K21 [{"onStyleSheetChange", "plugin"}]
      109 SETTABLEKS                       R7 R16 K19 ["onStyleSheetChange"]
      111 GETUPVAL                         R18 13
      112 GETTABLEKS                       R18 R18 K22 ["getFFlagGen3dSkipFoundationPanelPrewarm"]
      114 CALL                             R18 0 1
      115 JUMPIFNOT                        R18 ; [+2]
      116 LOADNIL                          R17
      117 JUMP                             ; [+1]
      118 MOVE                             R17 R1
      119 SETTABLEKS                       R17 R16 K20 ["plugin"]
      121 DUPTABLE                         R17 K24 [{"LocalizationProvider"}]
      122 GETUPVAL                         R18 1
      123 GETTABLEKS                       R18 R18 K14 ["createElement"]
      125 GETUPVAL                         R19 14
      126 GETTABLEKS                       R19 R19 K25 ["Provider"]
      128 DUPTABLE                         R20 K27 [{"localization"}]
      129 GETUPVAL                         R21 15
      130 SETTABLEKS                       R21 R20 K26 ["localization"]
      132 DUPTABLE                         R21 K29 [{"ViewModelProvider"}]
      133 GETUPVAL                         R22 1
      134 GETTABLEKS                       R22 R22 K14 ["createElement"]
      136 GETUPVAL                         R23 16
      137 GETTABLEKS                       R23 R23 K25 ["Provider"]
      139 DUPTABLE                         R24 K31 [{"value"}]
      140 GETTABLEKS                       R25 R5 K30 ["value"]
      142 SETTABLEKS                       R25 R24 K30 ["value"]
      144 DUPTABLE                         R25 K33 [{"ToggleProvider"}]
      145 GETUPVAL                         R26 1
      146 GETTABLEKS                       R26 R26 K14 ["createElement"]
      148 GETUPVAL                         R27 17
      149 GETTABLEKS                       R27 R27 K25 ["Provider"]
      151 DUPTABLE                         R28 K31 [{"value"}]
      152 SETTABLEKS                       R9 R28 K30 ["value"]
      154 DUPTABLE                         R29 K37 [{"Popover", "SceneGen", "MeshGen"}]
      155 SETTABLEKS                       R10 R29 K34 ["Popover"]
      157 GETUPVAL                         R31 13
      158 GETTABLEKS                       R31 R31 K38 ["getFFlagGen3dSceneGenSurface"]
      160 CALL                             R31 0 1
      161 JUMPIFNOT                        R31 ; [+13]
      162 GETUPVAL                         R30 1
      163 GETTABLEKS                       R30 R30 K14 ["createElement"]
      165 GETUPVAL                         R31 18
      166 DUPTABLE                         R32 K39 [{"Plugin", "EditSessionId"}]
      167 SETTABLEKS                       R1 R32 K0 ["Plugin"]
      169 GETTABLEKS                       R33 R0 K9 ["EditSessionId"]
      171 SETTABLEKS                       R33 R32 K9 ["EditSessionId"]
      173 CALL                             R30 2 1
      174 JUMP                             ; [+1]
      175 LOADNIL                          R30
      176 SETTABLEKS                       R30 R29 K35 ["SceneGen"]
      178 GETUPVAL                         R31 13
      179 GETTABLEKS                       R31 R31 K40 ["getFFlagGen3dMeshGen"]
      181 CALL                             R31 0 1
      182 JUMPIFNOT                        R31 ; [+19]
      183 GETUPVAL                         R30 1
      184 GETTABLEKS                       R30 R30 K14 ["createElement"]
      186 GETUPVAL                         R31 19
      187 DUPTABLE                         R32 K42 [{"Plugin", "EditSessionId", "Boxes"}]
      188 SETTABLEKS                       R1 R32 K0 ["Plugin"]
      190 GETTABLEKS                       R33 R0 K9 ["EditSessionId"]
      192 SETTABLEKS                       R33 R32 K9 ["EditSessionId"]
      194 GETTABLEKS                       R33 R0 K41 ["Boxes"]
      196 GETTABLEKS                       R33 R33 K36 ["MeshGen"]
      198 SETTABLEKS                       R33 R32 K41 ["Boxes"]
      200 CALL                             R30 2 1
      201 JUMP                             ; [+1]
      202 LOADNIL                          R30
      203 SETTABLEKS                       R30 R29 K36 ["MeshGen"]
      205 CALL                             R26 3 1
      206 SETTABLEKS                       R26 R25 K32 ["ToggleProvider"]
      208 CALL                             R22 3 1
      209 SETTABLEKS                       R22 R21 K28 ["ViewModelProvider"]
      211 CALL                             R18 3 1
      212 SETTABLEKS                       R18 R17 K23 ["LocalizationProvider"]
      214 CALL                             R14 3 1
      215 SETTABLEKS                       R14 R13 K17 ["FoundationProvider"]
      217 CALL                             R11 2 -1
      218 RETURN                           R11 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Gen3d"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["React"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["Framework"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Packages"]
       25 GETTABLEKS                       R4 R4 K9 ["StudioFoundation"]
       27 CALL                             R3 1 1
       28 GETTABLEKS                       R4 R3 K10 ["Components"]
       30 GETTABLEKS                       R4 R4 K11 ["FoundationProviderAdapter"]
       32 GETTABLEKS                       R5 R3 K12 ["Contexts"]
       34 GETTABLEKS                       R5 R5 K13 ["Localization"]
       36 GETTABLEKS                       R6 R2 K14 ["ContextServices"]
       38 GETTABLEKS                       R7 R6 K15 ["Plugin"]
       40 GETTABLEKS                       R8 R6 K16 ["Mouse"]
       42 GETTABLEKS                       R9 R6 K17 ["Design"]
       44 GETTABLEKS                       R10 R6 K18 ["Focus"]
       46 GETTABLEKS                       R11 R2 K19 ["Styling"]
       48 GETTABLEKS                       R11 R11 K20 ["registerPluginStyles"]
       50 GETTABLEKS                       R12 R0 K21 ["Src"]
       52 GETTABLEKS                       R12 R12 K22 ["Resources"]
       54 GETTABLEKS                       R12 R12 K13 ["Localization"]
       56 GETTABLEKS                       R12 R12 K23 ["SourceStrings"]
       58 GETTABLEKS                       R13 R0 K21 ["Src"]
       60 GETTABLEKS                       R13 R13 K22 ["Resources"]
       62 GETTABLEKS                       R13 R13 K13 ["Localization"]
       64 GETTABLEKS                       R13 R13 K24 ["LocalizedStrings"]
       66 GETIMPORT                        R14 K5 [require]
       68 GETTABLEKS                       R15 R0 K21 ["Src"]
       70 GETTABLEKS                       R15 R15 K12 ["Contexts"]
       72 GETTABLEKS                       R15 R15 K25 ["GenViewModelContext"]
       74 CALL                             R14 1 1
       75 GETIMPORT                        R15 K5 [require]
       77 GETTABLEKS                       R16 R0 K21 ["Src"]
       79 GETTABLEKS                       R16 R16 K12 ["Contexts"]
       81 GETTABLEKS                       R16 R16 K26 ["PluginToggleContext"]
       83 CALL                             R15 1 1
       84 GETIMPORT                        R16 K5 [require]
       86 GETTABLEKS                       R17 R0 K21 ["Src"]
       88 GETTABLEKS                       R17 R17 K27 ["Util"]
       90 GETTABLEKS                       R17 R17 K28 ["CrossDMViewModel"]
       92 CALL                             R16 1 1
       93 GETIMPORT                        R17 K5 [require]
       95 GETTABLEKS                       R18 R0 K21 ["Src"]
       97 GETTABLEKS                       R18 R18 K29 ["Hooks"]
       99 GETTABLEKS                       R18 R18 K30 ["useViewModel"]
      101 CALL                             R17 1 1
      102 GETIMPORT                        R18 K5 [require]
      104 GETTABLEKS                       R19 R0 K21 ["Src"]
      106 GETTABLEKS                       R19 R19 K31 ["CoreGuiComponents"]
      108 GETTABLEKS                       R19 R19 K32 ["GenerationPopover"]
      110 CALL                             R18 1 1
      111 GETIMPORT                        R19 K5 [require]
      113 GETTABLEKS                       R20 R0 K21 ["Src"]
      115 GETTABLEKS                       R20 R20 K33 ["Host"]
      117 GETTABLEKS                       R20 R20 K34 ["createBoxSessionsHost"]
      119 CALL                             R19 1 1
      120 GETIMPORT                        R20 K5 [require]
      122 GETTABLEKS                       R21 R0 K21 ["Src"]
      124 GETTABLEKS                       R21 R21 K31 ["CoreGuiComponents"]
      126 GETTABLEKS                       R21 R21 K35 ["MeshGenView"]
      128 CALL                             R20 1 1
      129 GETIMPORT                        R21 K5 [require]
      131 GETTABLEKS                       R22 R0 K21 ["Src"]
      133 GETTABLEKS                       R22 R22 K31 ["CoreGuiComponents"]
      135 GETTABLEKS                       R22 R22 K36 ["SceneGenView"]
      137 CALL                             R21 1 1
      138 GETIMPORT                        R22 K5 [require]
      140 GETTABLEKS                       R23 R0 K37 ["Bin"]
      142 GETTABLEKS                       R23 R23 K38 ["Common"]
      144 GETTABLEKS                       R23 R23 K39 ["defineLuaFlags"]
      146 CALL                             R22 1 1
      147 GETTABLEKS                       R23 R6 K13 ["Localization"]
      149 GETTABLEKS                       R23 R23 K40 ["new"]
      151 DUPTABLE                         R24 K44 [{["stringResourceTable"], ["translationResourceTable"], ["pluginName"] = "Gen3d"}]
      152 SETTABLEKS                       R12 R24 K41 ["stringResourceTable"]
      154 SETTABLEKS                       R13 R24 K42 ["translationResourceTable"]
      156 CALL                             R23 1 1
      157 GETTABLEKS                       R24 R5 K13 ["Localization"]
      159 GETTABLEKS                       R24 R24 K40 ["new"]
      161 DUPTABLE                         R25 K44 [{["stringResourceTable"], ["translationResourceTable"], ["pluginName"] = "Gen3d"}]
      162 SETTABLEKS                       R12 R25 K41 ["stringResourceTable"]
      164 SETTABLEKS                       R13 R25 K42 ["translationResourceTable"]
      166 CALL                             R24 1 1
      167 DUPCLOSURE                       R25 K45 [PROTO_4]
      168 CAPTURE                          VAL R17
      169 CAPTURE                          VAL R1
      170 CAPTURE                          VAL R3
      171 CAPTURE                          VAL R11
      172 CAPTURE                          VAL R16
      173 CAPTURE                          VAL R18
      174 CAPTURE                          VAL R6
      175 CAPTURE                          VAL R7
      176 CAPTURE                          VAL R8
      177 CAPTURE                          VAL R9
      178 CAPTURE                          VAL R23
      179 CAPTURE                          VAL R10
      180 CAPTURE                          VAL R4
      181 CAPTURE                          VAL R22
      182 CAPTURE                          VAL R5
      183 CAPTURE                          VAL R24
      184 CAPTURE                          VAL R14
      185 CAPTURE                          VAL R15
      186 CAPTURE                          VAL R21
      187 CAPTURE                          VAL R20
      188 RETURN                           R25 1
