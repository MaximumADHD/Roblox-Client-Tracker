PROTO_0:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Get"]
        3 CALL                             R0 1 -1
        4 RETURN                           R0 -1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOT                        R0 ; [+2]
        2 GETUPVAL                         R2 1
        3 JUMP                             ; [+1]
        4 LOADK                            R2 K0 ["None"]
        5 CALL                             R1 1 0
        6 RETURN                           R0 0

PROTO_2:
        0 NEWCLOSURE                       R1 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          VAL R0
        3 RETURN                           R1 1

PROTO_3:
        0 GETUPVAL                         R0 0
        1 LOADK                            R1 K0 ["TextureGen"]
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_4:
        0 JUMPIF                           R0 ; [+31]
        1 GETUPVAL                         R1 0
        2 GETTABLEKS                       R1 R1 K0 ["View"]
        4 GETTABLEKS                       R1 R1 K1 ["sendIntent"]
        6 GETUPVAL                         R2 1
        7 GETUPVAL                         R3 0
        8 GETTABLEKS                       R3 R3 K2 ["Intents"]
       10 GETTABLEKS                       R3 R3 K3 ["Close"]
       12 CALL                             R1 2 0
       13 GETUPVAL                         R1 2
       14 GETTABLEKS                       R1 R1 K4 ["getFFlagGen3dMeshGen"]
       16 CALL                             R1 0 1
       17 JUMPIFNOT                        R1 ; [+14]
       18 GETUPVAL                         R1 0
       19 GETTABLEKS                       R1 R1 K5 ["BoxSessions"]
       21 GETTABLEKS                       R1 R1 K6 ["Edit"]
       23 GETTABLEKS                       R1 R1 K1 ["sendIntent"]
       25 GETUPVAL                         R2 1
       26 GETUPVAL                         R3 3
       27 GETTABLEKS                       R3 R3 K2 ["Intents"]
       29 GETTABLEKS                       R3 R3 K3 ["Close"]
       31 CALL                             R1 2 0
       32 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["current"]
        3 RETURN                           R0 1

PROTO_6:
        0 DUPTABLE                         R0 K2 [{"setEnabled", "isEnabled"}]
        1 NEWCLOSURE                       R1 P0
        2 CAPTURE                          UPVAL U0
        3 CAPTURE                          UPVAL U1
        4 CAPTURE                          UPVAL U2
        5 CAPTURE                          UPVAL U3
        6 SETTABLEKS                       R1 R0 K0 ["setEnabled"]
        8 NEWCLOSURE                       R1 P1
        9 CAPTURE                          UPVAL U4
       10 SETTABLEKS                       R1 R0 K1 ["isEnabled"]
       12 RETURN                           R0 1

PROTO_7:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["setEnabled"]
        3 LOADB                            R1 0
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Get"]
        3 CALL                             R0 1 3
        4 FORGPREP                         R0
        5 GETUPVAL                         R5 1
        6 GETTABLEKS                       R5 R5 K1 ["getSessionId"]
        8 MOVE                             R6 R4
        9 CALL                             R5 1 1
       10 JUMPIFNOT                        R5 ; [+5]
       11 GETUPVAL                         R6 1
       12 GETTABLEKS                       R6 R6 K2 ["removeSession"]
       14 MOVE                             R7 R5
       15 CALL                             R6 1 0
       16 FORGLOOP                         R0 2 ; [-12]
       18 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R0 0
        1 JUMPIFEQKNIL                     R0 ; [+6]
        3 GETUPVAL                         R0 1
        4 GETTABLEKS                       R0 R0 K0 ["getFFlagGen3dMeshGen"]
        6 CALL                             R0 0 1
        7 JUMPIF                           R0 ; [+4]
        8 GETUPVAL                         R0 2
        9 GETTABLEKS                       R0 R0 K1 ["value"]
       11 RETURN                           R0 1
       12 GETIMPORT                        R0 K4 [table.clone]
       14 GETUPVAL                         R1 2
       15 GETTABLEKS                       R1 R1 K1 ["value"]
       17 CALL                             R0 1 1
       18 NEWCLOSURE                       R1 P0
       19 CAPTURE                          UPVAL U3
       20 CAPTURE                          UPVAL U0
       21 SETTABLEKS                       R1 R0 K5 ["endSession"]
       23 RETURN                           R0 1

PROTO_10:
        0 GETTABLEKS                       R1 R0 K0 ["Plugin"]
        2 GETUPVAL                         R2 0
        3 GETTABLEKS                       R2 R2 K1 ["useState"]
        5 LOADK                            R3 K2 ["None"]
        6 CALL                             R2 1 2
        7 GETUPVAL                         R4 0
        8 GETTABLEKS                       R4 R4 K3 ["useCallback"]
       10 NEWCLOSURE                       R5 P0
       11 CAPTURE                          VAL R3
       12 NEWTABLE                         R6 0 0
       14 CALL                             R4 2 1
       15 GETUPVAL                         R5 1
       16 MOVE                             R6 R1
       17 GETTABLEKS                       R7 R0 K4 ["EditSessionId"]
       19 GETUPVAL                         R9 2
       20 JUMPIFNOT                        R9 ; [+5]
       21 JUMPIFEQKS                       R2 K5 ["TextureGen"] ; [+2]
       23 LOADB                            R8 0 +1
       24 LOADB                            R8 1
       25 JUMP                             ; [+1]
       26 LOADNIL                          R8
       27 GETUPVAL                         R10 2
       28 JUMPIFNOT                        R10 ; [+3]
       29 NEWCLOSURE                       R9 P1
       30 CAPTURE                          VAL R3
       31 JUMP                             ; [+1]
       32 LOADNIL                          R9
       33 CALL                             R5 4 1
       34 GETUPVAL                         R6 0
       35 GETTABLEKS                       R6 R6 K6 ["useRef"]
       37 LOADB                            R7 0
       38 CALL                             R6 1 1
       39 GETTABLEKS                       R7 R5 K7 ["visible"]
       41 SETTABLEKS                       R7 R6 K8 ["current"]
       43 GETUPVAL                         R7 0
       44 GETTABLEKS                       R7 R7 K9 ["useMemo"]
       46 NEWCLOSURE                       R8 P2
       47 CAPTURE                          UPVAL U3
       48 CAPTURE                          VAL R1
       49 CAPTURE                          UPVAL U4
       50 CAPTURE                          UPVAL U5
       51 CAPTURE                          VAL R6
       52 NEWTABLE                         R9 0 1
       54 MOVE                             R10 R1
       55 SETLIST                          R9 R10 1 [1]
       57 CALL                             R7 2 1
       58 GETUPVAL                         R8 0
       59 GETTABLEKS                       R8 R8 K3 ["useCallback"]
       61 NEWCLOSURE                       R9 P3
       62 CAPTURE                          VAL R7
       63 NEWTABLE                         R10 0 1
       65 MOVE                             R11 R7
       66 SETLIST                          R10 R11 1 [1]
       68 CALL                             R8 2 1
       69 GETTABLEKS                       R10 R5 K7 ["visible"]
       71 JUMPIF                           R10 ; [+2]
       72 LOADNIL                          R9
       73 JUMP                             ; [+32]
       74 GETUPVAL                         R10 4
       75 GETTABLEKS                       R10 R10 K10 ["getFFlagGen3dMeshGen"]
       77 CALL                             R10 0 1
       78 JUMPIFNOT                        R10 ; [+22]
       79 GETUPVAL                         R9 0
       80 GETTABLEKS                       R9 R9 K11 ["createElement"]
       82 GETUPVAL                         R10 6
       83 DUPTABLE                         R11 K16 [{["width"] = 480, ["onClose"], ["getTargets"]}]
       84 SETTABLEKS                       R8 R11 K14 ["onClose"]
       86 GETUPVAL                         R12 7
       87 SETTABLEKS                       R12 R11 K15 ["getTargets"]
       89 DUPTABLE                         R12 K18 [{"Panel"}]
       90 GETUPVAL                         R13 0
       91 GETTABLEKS                       R13 R13 K11 ["createElement"]
       93 GETUPVAL                         R14 8
       94 NEWTABLE                         R15 0 0
       96 CALL                             R13 2 1
       97 SETTABLEKS                       R13 R12 K17 ["Panel"]
       99 CALL                             R9 3 1
      100 JUMP                             ; [+5]
      101 GETUPVAL                         R9 0
      102 GETTABLEKS                       R9 R9 K11 ["createElement"]
      104 GETUPVAL                         R10 9
      105 CALL                             R9 1 1
      106 GETTABLEKS                       R11 R0 K19 ["Boxes"]
      108 JUMPIFNOT                        R11 ; [+5]
      109 GETTABLEKS                       R10 R0 K19 ["Boxes"]
      111 GETTABLEKS                       R10 R10 K5 ["TextureGen"]
      113 JUMP                             ; [+1]
      114 LOADNIL                          R10
      115 GETUPVAL                         R11 0
      116 GETTABLEKS                       R11 R11 K9 ["useMemo"]
      118 NEWCLOSURE                       R12 P4
      119 CAPTURE                          VAL R10
      120 CAPTURE                          UPVAL U4
      121 CAPTURE                          VAL R5
      122 CAPTURE                          UPVAL U10
      123 NEWTABLE                         R13 0 2
      125 GETTABLEKS                       R14 R5 K20 ["value"]
      127 MOVE                             R15 R10
      128 SETLIST                          R13 R14 2 [1]
      130 CALL                             R11 2 1
      131 GETUPVAL                         R12 0
      132 GETTABLEKS                       R12 R12 K11 ["createElement"]
      134 GETUPVAL                         R13 11
      135 GETTABLEKS                       R13 R13 K21 ["Provider"]
      137 DUPTABLE                         R14 K22 [{"value"}]
      138 SETTABLEKS                       R11 R14 K20 ["value"]
      140 DUPTABLE                         R15 K24 [{"ToggleProvider"}]
      141 GETUPVAL                         R16 0
      142 GETTABLEKS                       R16 R16 K11 ["createElement"]
      144 GETUPVAL                         R17 12
      145 GETTABLEKS                       R17 R17 K21 ["Provider"]
      147 DUPTABLE                         R18 K22 [{"value"}]
      148 SETTABLEKS                       R7 R18 K20 ["value"]
      150 DUPTABLE                         R19 K28 [{"Popover", "SceneGen", "MeshGen"}]
      151 SETTABLEKS                       R9 R19 K25 ["Popover"]
      153 GETUPVAL                         R20 0
      154 GETTABLEKS                       R20 R20 K11 ["createElement"]
      156 GETUPVAL                         R21 13
      157 DUPTABLE                         R22 K31 [{"Plugin", "EditSessionId", "Visible", "SetVisible"}]
      158 SETTABLEKS                       R1 R22 K0 ["Plugin"]
      160 GETTABLEKS                       R23 R0 K4 ["EditSessionId"]
      162 SETTABLEKS                       R23 R22 K4 ["EditSessionId"]
      164 GETUPVAL                         R24 2
      165 JUMPIFNOT                        R24 ; [+5]
      166 JUMPIFEQKS                       R2 K26 ["SceneGen"] ; [+2]
      168 LOADB                            R23 0 +1
      169 LOADB                            R23 1
      170 JUMP                             ; [+1]
      171 LOADNIL                          R23
      172 SETTABLEKS                       R23 R22 K29 ["Visible"]
      174 GETUPVAL                         R24 2
      175 JUMPIFNOT                        R24 ; [+4]
      176 MOVE                             R23 R4
      177 LOADK                            R24 K26 ["SceneGen"]
      178 CALL                             R23 1 1
      179 JUMP                             ; [+1]
      180 LOADNIL                          R23
      181 SETTABLEKS                       R23 R22 K30 ["SetVisible"]
      183 CALL                             R20 2 1
      184 SETTABLEKS                       R20 R19 K26 ["SceneGen"]
      186 GETUPVAL                         R21 4
      187 GETTABLEKS                       R21 R21 K10 ["getFFlagGen3dMeshGen"]
      189 CALL                             R21 0 1
      190 JUMPIFNOT                        R21 ; [+65]
      191 GETUPVAL                         R20 0
      192 GETTABLEKS                       R20 R20 K11 ["createElement"]
      194 GETUPVAL                         R21 14
      195 GETTABLEKS                       R21 R21 K32 ["EditDataModelProvider"]
      197 DUPTABLE                         R22 K34 [{"Plugin", "Channel", "EditSessionId"}]
      198 SETTABLEKS                       R1 R22 K0 ["Plugin"]
      200 GETUPVAL                         R23 15
      201 GETTABLEKS                       R23 R23 K35 ["BoxSessions"]
      203 SETTABLEKS                       R23 R22 K33 ["Channel"]
      205 GETTABLEKS                       R23 R0 K4 ["EditSessionId"]
      207 SETTABLEKS                       R23 R22 K4 ["EditSessionId"]
      209 DUPTABLE                         R23 K37 [{"GeneratedModelProvider"}]
      210 GETUPVAL                         R24 0
      211 GETTABLEKS                       R24 R24 K11 ["createElement"]
      213 GETUPVAL                         R25 16
      214 GETTABLEKS                       R25 R25 K32 ["EditDataModelProvider"]
      216 LOADNIL                          R26
      217 DUPTABLE                         R27 K39 [{"MeshGenView"}]
      218 GETUPVAL                         R28 0
      219 GETTABLEKS                       R28 R28 K11 ["createElement"]
      221 GETUPVAL                         R29 17
      222 DUPTABLE                         R30 K31 [{"Plugin", "EditSessionId", "Visible", "SetVisible"}]
      223 SETTABLEKS                       R1 R30 K0 ["Plugin"]
      225 GETTABLEKS                       R31 R0 K4 ["EditSessionId"]
      227 SETTABLEKS                       R31 R30 K4 ["EditSessionId"]
      229 GETUPVAL                         R32 2
      230 JUMPIFNOT                        R32 ; [+5]
      231 JUMPIFEQKS                       R2 K27 ["MeshGen"] ; [+2]
      233 LOADB                            R31 0 +1
      234 LOADB                            R31 1
      235 JUMP                             ; [+1]
      236 LOADNIL                          R31
      237 SETTABLEKS                       R31 R30 K29 ["Visible"]
      239 GETUPVAL                         R32 2
      240 JUMPIFNOT                        R32 ; [+4]
      241 MOVE                             R31 R4
      242 LOADK                            R32 K27 ["MeshGen"]
      243 CALL                             R31 1 1
      244 JUMP                             ; [+1]
      245 LOADNIL                          R31
      246 SETTABLEKS                       R31 R30 K30 ["SetVisible"]
      248 CALL                             R28 2 1
      249 SETTABLEKS                       R28 R27 K38 ["MeshGenView"]
      251 CALL                             R24 3 1
      252 SETTABLEKS                       R24 R23 K36 ["GeneratedModelProvider"]
      254 CALL                             R20 3 1
      255 JUMP                             ; [+1]
      256 LOADNIL                          R20
      257 SETTABLEKS                       R20 R19 K27 ["MeshGen"]
      259 CALL                             R16 3 1
      260 SETTABLEKS                       R16 R15 K23 ["ToggleProvider"]
      262 CALL                             R12 3 -1
      263 RETURN                           R12 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["Selection"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [script]
        9 LOADK                            R3 K6 ["Gen3d"]
       10 NAMECALL                         R1 R1 K7 ["FindFirstAncestor"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K9 [require]
       15 GETTABLEKS                       R3 R1 K10 ["Packages"]
       17 GETTABLEKS                       R3 R3 K11 ["React"]
       19 CALL                             R2 1 1
       20 GETIMPORT                        R3 K9 [require]
       22 GETTABLEKS                       R4 R1 K12 ["Src"]
       24 GETTABLEKS                       R4 R4 K13 ["Contexts"]
       26 GETTABLEKS                       R4 R4 K14 ["BoxPanelContext"]
       28 CALL                             R3 1 1
       29 GETIMPORT                        R4 K9 [require]
       31 GETTABLEKS                       R5 R1 K12 ["Src"]
       33 GETTABLEKS                       R5 R5 K15 ["Util"]
       35 GETTABLEKS                       R5 R5 K16 ["BoxSessionsViewModel"]
       37 CALL                             R4 1 1
       38 GETIMPORT                        R5 K9 [require]
       40 GETTABLEKS                       R6 R1 K12 ["Src"]
       42 GETTABLEKS                       R6 R6 K13 ["Contexts"]
       44 GETTABLEKS                       R6 R6 K17 ["GeneratedModelContext"]
       46 CALL                             R5 1 1
       47 GETIMPORT                        R6 K9 [require]
       49 GETTABLEKS                       R7 R1 K12 ["Src"]
       51 GETTABLEKS                       R7 R7 K13 ["Contexts"]
       53 GETTABLEKS                       R7 R7 K18 ["GenViewModelContext"]
       55 CALL                             R6 1 1
       56 GETIMPORT                        R7 K9 [require]
       58 GETTABLEKS                       R8 R1 K12 ["Src"]
       60 GETTABLEKS                       R8 R8 K15 ["Util"]
       62 GETTABLEKS                       R8 R8 K19 ["MeshGenViewModel"]
       64 CALL                             R7 1 1
       65 GETIMPORT                        R8 K9 [require]
       67 GETTABLEKS                       R9 R1 K12 ["Src"]
       69 GETTABLEKS                       R9 R9 K13 ["Contexts"]
       71 GETTABLEKS                       R9 R9 K20 ["PluginToggleContext"]
       73 CALL                             R8 1 1
       74 GETIMPORT                        R9 K9 [require]
       76 GETTABLEKS                       R10 R1 K12 ["Src"]
       78 GETTABLEKS                       R10 R10 K15 ["Util"]
       80 GETTABLEKS                       R10 R10 K21 ["CrossDMViewModel"]
       82 CALL                             R9 1 1
       83 GETIMPORT                        R10 K9 [require]
       85 GETTABLEKS                       R11 R1 K12 ["Src"]
       87 GETTABLEKS                       R11 R11 K22 ["Hooks"]
       89 GETTABLEKS                       R11 R11 K23 ["useViewModel"]
       91 CALL                             R10 1 1
       92 GETIMPORT                        R11 K9 [require]
       94 GETTABLEKS                       R12 R1 K12 ["Src"]
       96 GETTABLEKS                       R12 R12 K24 ["CoreGuiComponents"]
       98 GETTABLEKS                       R12 R12 K25 ["FloatingPopover"]
      100 CALL                             R11 1 1
      101 GETIMPORT                        R12 K9 [require]
      103 GETTABLEKS                       R13 R1 K12 ["Src"]
      105 GETTABLEKS                       R13 R13 K24 ["CoreGuiComponents"]
      107 GETTABLEKS                       R13 R13 K26 ["GenerationPopover"]
      109 CALL                             R12 1 1
      110 GETIMPORT                        R13 K9 [require]
      112 GETTABLEKS                       R14 R1 K12 ["Src"]
      114 GETTABLEKS                       R14 R14 K27 ["Host"]
      116 GETTABLEKS                       R14 R14 K28 ["createBoxSessionsHost"]
      118 CALL                             R13 1 1
      119 GETIMPORT                        R14 K9 [require]
      121 GETTABLEKS                       R15 R1 K12 ["Src"]
      123 GETTABLEKS                       R15 R15 K24 ["CoreGuiComponents"]
      125 GETTABLEKS                       R15 R15 K29 ["MeshGenView"]
      127 CALL                             R14 1 1
      128 GETIMPORT                        R15 K9 [require]
      130 GETTABLEKS                       R16 R1 K12 ["Src"]
      132 GETTABLEKS                       R16 R16 K24 ["CoreGuiComponents"]
      134 GETTABLEKS                       R16 R16 K30 ["SceneGenView"]
      136 CALL                             R15 1 1
      137 GETIMPORT                        R16 K9 [require]
      139 GETTABLEKS                       R17 R1 K12 ["Src"]
      141 GETTABLEKS                       R17 R17 K31 ["Components"]
      143 GETTABLEKS                       R17 R17 K32 ["TextureGenPanel"]
      145 CALL                             R16 1 1
      146 GETIMPORT                        R17 K9 [require]
      148 GETTABLEKS                       R18 R1 K33 ["Bin"]
      150 GETTABLEKS                       R18 R18 K34 ["Common"]
      152 GETTABLEKS                       R18 R18 K35 ["defineLuaFlags"]
      154 CALL                             R17 1 1
      155 GETTABLEKS                       R18 R17 K36 ["getFFlagGen3dExclusivePopups"]
      157 CALL                             R18 0 1
      158 DUPCLOSURE                       R19 K37 [PROTO_0]
      159 CAPTURE                          VAL R0
      160 DUPCLOSURE                       R20 K38 [PROTO_10]
      161 CAPTURE                          VAL R2
      162 CAPTURE                          VAL R10
      163 CAPTURE                          VAL R18
      164 CAPTURE                          VAL R9
      165 CAPTURE                          VAL R17
      166 CAPTURE                          VAL R4
      167 CAPTURE                          VAL R11
      168 CAPTURE                          VAL R19
      169 CAPTURE                          VAL R16
      170 CAPTURE                          VAL R12
      171 CAPTURE                          VAL R0
      172 CAPTURE                          VAL R6
      173 CAPTURE                          VAL R8
      174 CAPTURE                          VAL R15
      175 CAPTURE                          VAL R3
      176 CAPTURE                          VAL R7
      177 CAPTURE                          VAL R5
      178 CAPTURE                          VAL R14
      179 RETURN                           R20 1
