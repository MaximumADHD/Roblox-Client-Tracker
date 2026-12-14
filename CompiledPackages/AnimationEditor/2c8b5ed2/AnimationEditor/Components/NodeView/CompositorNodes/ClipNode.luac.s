PROTO_0:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 1
        2 JUMPIF                           R0 ; [+2]
        3 LOADNIL                          R0
        4 RETURN                           R0 1
        5 GETUPVAL                         R0 1
        6 GETIMPORT                        R2 K3 [Enum.AnimationNodeType.ClipNode]
        8 NAMECALL                         R0 R0 K4 ["GetAnimationNodeDefinition"]
       10 CALL                             R0 2 1
       11 JUMPIFNOT                        R0 ; [+3]
       12 GETTABLEKS                       R1 R0 K5 ["Properties"]
       14 JUMPIF                           R1 ; [+2]
       15 NEWTABLE                         R1 0 0
       17 LOADNIL                          R2
       18 LOADNIL                          R3
       19 FORGPREP                         R1
       20 GETTABLEKS                       R6 R5 K6 ["Name"]
       22 JUMPIFNOTEQKS                    R6 K7 ["TimePosition"] ; [+2]
       24 RETURN                           R5 1
       25 FORGLOOP                         R1 2 ; [-6]
       27 LOADNIL                          R1
       28 RETURN                           R1 1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["getAssetNameAsync"]
        3 GETUPVAL                         R1 1
        4 CALL                             R0 1 1
        5 JUMPIFNOT                        R0 ; [+10]
        6 GETUPVAL                         R1 2
        7 GETTABLEKS                       R1 R1 K1 ["renameNodeAsync"]
        9 GETUPVAL                         R2 3
       10 GETTABLEKS                       R2 R2 K2 ["GraphPayload"]
       12 GETTABLEKS                       R2 R2 K3 ["id"]
       14 MOVE                             R3 R0
       15 CALL                             R1 2 0
       16 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["OnPropertyChanged"]
        3 JUMPIF                           R2 ; [+1]
        4 RETURN                           R0 0
        5 GETUPVAL                         R2 1
        6 MOVE                             R4 R1
        7 NAMECALL                         R2 R2 K1 ["GetAnimationClipAsync"]
        9 CALL                             R2 2 1
       10 GETUPVAL                         R3 2
       11 JUMPIFNOT                        R3 ; [+35]
       12 FASTCALL1                        TYPEOF R1 ; [+3]
       13 MOVE                             R5 R1
       14 GETIMPORT                        R4 K3 [typeof]
       16 CALL                             R4 1 1
       17 JUMPIFNOTEQKS                    R4 K4 ["string"] ; [+9]
       19 GETUPVAL                         R3 3
       20 GETTABLEKS                       R3 R3 K5 ["AssetIdUtils"]
       22 GETTABLEKS                       R3 R3 K6 ["getAssetIdAndVersion"]
       24 MOVE                             R4 R1
       25 CALL                             R3 1 1
       26 JUMP                             ; [+1]
       27 LOADNIL                          R3
       28 GETUPVAL                         R4 0
       29 GETTABLEKS                       R4 R4 K0 ["OnPropertyChanged"]
       31 GETUPVAL                         R5 4
       32 GETTABLEKS                       R5 R5 K7 ["ANIMATION_ID_VERSION_IS_LATEST_ATTRIBUTE"]
       34 LOADB                            R6 1
       35 JUMPIFEQKNIL                     R3 ; [+7]
       37 GETTABLEKS                       R7 R3 K8 ["version"]
       39 JUMPIFEQKNIL                     R7 ; [+2]
       41 LOADB                            R6 0 +1
       42 LOADB                            R6 1
       43 CALL                             R4 2 0
       44 GETUPVAL                         R4 2
       45 MOVE                             R5 R1
       46 CALL                             R4 1 0
       47 GETUPVAL                         R3 0
       48 GETTABLEKS                       R3 R3 K0 ["OnPropertyChanged"]
       50 LOADK                            R4 K9 ["AnimationId"]
       51 MOVE                             R5 R1
       52 CALL                             R3 2 0
       53 JUMPIFNOT                        R2 ; [+26]
       54 GETUPVAL                         R3 0
       55 GETTABLEKS                       R3 R3 K0 ["OnPropertyChanged"]
       57 LOADK                            R4 K10 ["TrimStart"]
       58 LOADN                            R5 0
       59 CALL                             R3 2 0
       60 GETUPVAL                         R3 0
       61 GETTABLEKS                       R3 R3 K0 ["OnPropertyChanged"]
       63 LOADK                            R4 K11 ["TrimEnd"]
       64 GETTABLEKS                       R5 R2 K12 ["Length"]
       66 CALL                             R3 2 0
       67 GETTABLEKS                       R3 R2 K13 ["Loop"]
       69 JUMPIFNOT                        R3 ; [+7]
       70 GETUPVAL                         R3 0
       71 GETTABLEKS                       R3 R3 K0 ["OnPropertyChanged"]
       73 LOADK                            R4 K14 ["PlayMode"]
       74 GETIMPORT                        R5 K17 [Enum.AnimationNodePlayMode.Loop]
       76 CALL                             R3 2 0
       77 GETUPVAL                         R3 5
       78 MOVE                             R4 R2
       79 CALL                             R3 1 0
       80 GETIMPORT                        R3 K20 [task.spawn]
       82 NEWCLOSURE                       R4 P0
       83 CAPTURE                          UPVAL U6
       84 CAPTURE                          VAL R1
       85 CAPTURE                          UPVAL U7
       86 CAPTURE                          UPVAL U0
       87 CALL                             R3 1 0
       88 RETURN                           R0 0

PROTO_3:
        0 LOADNIL                          R0
        1 GETUPVAL                         R1 0
        2 CALL                             R1 0 1
        3 JUMPIFNOT                        R1 ; [+13]
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K0 ["getAnimationClipAsync"]
        7 GETUPVAL                         R3 2
        8 FASTPCALL                        pcall 2 ; [+2]
        9 GETIMPORT                        R1 K2 [pcall]
       11 CALL                             R1 2 2
       12 JUMPIFNOT                        R1 ; [+2]
       13 MOVE                             R0 R2
       14 JUMP                             ; [+8]
       15 LOADNIL                          R0
       16 JUMP                             ; [+6]
       17 GETUPVAL                         R1 1
       18 GETTABLEKS                       R1 R1 K0 ["getAnimationClipAsync"]
       20 GETUPVAL                         R2 2
       21 CALL                             R1 1 1
       22 MOVE                             R0 R1
       23 JUMPIFEQKNIL                     R0 ; [+26]
       25 LOADK                            R3 K3 ["KeyframeSequence"]
       26 NAMECALL                         R1 R0 K4 ["IsA"]
       28 CALL                             R1 2 1
       29 JUMPIF                           R1 ; [+20]
       30 LOADK                            R3 K5 ["CurveAnimation"]
       31 NAMECALL                         R1 R0 K4 ["IsA"]
       33 CALL                             R1 2 1
       34 JUMPIF                           R1 ; [+15]
       35 GETIMPORT                        R1 K7 [warn]
       37 GETUPVAL                         R2 3
       38 LOADK                            R4 K8 ["Common"]
       39 LOADK                            R5 K9 ["AnimationEditor"]
       40 LOADK                            R6 K10 ["ClipNode"]
       41 LOADK                            R7 K11 ["InvalidAssetType"]
       42 DUPTABLE                         R8 K13 [{"assetid"}]
       43 GETUPVAL                         R9 2
       44 SETTABLEKS                       R9 R8 K12 ["assetid"]
       46 NAMECALL                         R2 R2 K14 ["getExternalText"]
       48 CALL                             R2 6 -1
       49 CALL                             R1 -1 0
       50 GETUPVAL                         R1 4
       51 MOVE                             R2 R0
       52 CALL                             R1 1 0
       53 RETURN                           R0 0

PROTO_4:
        0 GETIMPORT                        R0 K2 [task.cancel]
        2 GETUPVAL                         R1 0
        3 CALL                             R0 1 0
        4 GETUPVAL                         R0 1
        5 LOADNIL                          R1
        6 CALL                             R0 1 0
        7 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K1 ["PropertyLookup"]
        3 GETTABLEKS                       R0 R1 K0 ["AnimationId"]
        5 JUMPIFNOTEQKNIL                  R0 ; [+5]
        7 GETUPVAL                         R1 1
        8 LOADNIL                          R2
        9 CALL                             R1 1 0
       10 RETURN                           R0 0
       11 FASTCALL1                        TYPEOF R0 ; [+3]
       12 MOVE                             R2 R0
       13 GETIMPORT                        R1 K3 [typeof]
       15 CALL                             R1 1 1
       16 JUMPIFEQKS                       R1 K4 ["string"] ; [+5]
       18 GETUPVAL                         R1 1
       19 LOADNIL                          R2
       20 CALL                             R1 1 0
       21 RETURN                           R0 0
       22 GETIMPORT                        R1 K7 [task.spawn]
       24 NEWCLOSURE                       R2 P0
       25 CAPTURE                          UPVAL U2
       26 CAPTURE                          UPVAL U3
       27 CAPTURE                          VAL R0
       28 CAPTURE                          UPVAL U4
       29 CAPTURE                          UPVAL U1
       30 CALL                             R1 1 1
       31 NEWCLOSURE                       R2 P1
       32 CAPTURE                          VAL R1
       33 CAPTURE                          UPVAL U1
       34 RETURN                           R2 1

PROTO_6:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["join"]
        3 DUPTABLE                         R1 K4 [{"Duration", "EndTime", "StartTime"}]
        4 GETUPVAL                         R3 1
        5 JUMPIFNOT                        R3 ; [+4]
        6 GETUPVAL                         R2 1
        7 GETTABLEKS                       R2 R2 K5 ["Length"]
        9 JUMP                             ; [+1]
       10 LOADN                            R2 0
       11 SETTABLEKS                       R2 R1 K1 ["Duration"]
       13 GETUPVAL                         R4 2
       14 GETTABLEKS                       R4 R4 K7 ["PropertyLookup"]
       16 GETTABLEKS                       R3 R4 K6 ["Trim"]
       18 JUMPIFNOT                        R3 ; [+6]
       19 GETUPVAL                         R3 2
       20 GETTABLEKS                       R3 R3 K7 ["PropertyLookup"]
       22 GETTABLEKS                       R2 R3 K8 ["TrimEnd"]
       24 JUMPIF                           R2 ; [+1]
       25 LOADNIL                          R2
       26 SETTABLEKS                       R2 R1 K2 ["EndTime"]
       28 GETUPVAL                         R4 2
       29 GETTABLEKS                       R4 R4 K7 ["PropertyLookup"]
       31 GETTABLEKS                       R3 R4 K6 ["Trim"]
       33 JUMPIFNOT                        R3 ; [+6]
       34 GETUPVAL                         R3 2
       35 GETTABLEKS                       R3 R3 K7 ["PropertyLookup"]
       37 GETTABLEKS                       R2 R3 K9 ["TrimStart"]
       39 JUMPIF                           R2 ; [+1]
       40 LOADNIL                          R2
       41 SETTABLEKS                       R2 R1 K3 ["StartTime"]
       43 GETUPVAL                         R3 2
       44 GETTABLEKS                       R3 R3 K11 ["StateLookup"]
       46 GETTABLEKS                       R2 R3 K10 ["TimeProgress"]
       48 CALL                             R0 2 -1
       49 RETURN                           R0 -1

PROTO_7:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useContext"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["Context"]
        6 CALL                             R1 1 1
        7 GETUPVAL                         R2 0
        8 GETTABLEKS                       R2 R2 K0 ["useContext"]
       10 GETUPVAL                         R3 2
       11 GETTABLEKS                       R3 R3 K1 ["Context"]
       13 CALL                             R2 1 1
       14 GETUPVAL                         R3 0
       15 GETTABLEKS                       R3 R3 K0 ["useContext"]
       17 GETUPVAL                         R4 3
       18 GETTABLEKS                       R4 R4 K1 ["Context"]
       20 CALL                             R3 1 1
       21 GETUPVAL                         R4 0
       22 GETTABLEKS                       R4 R4 K0 ["useContext"]
       24 GETUPVAL                         R5 4
       25 GETTABLEKS                       R5 R5 K1 ["Context"]
       27 CALL                             R4 1 1
       28 GETUPVAL                         R5 0
       29 GETTABLEKS                       R5 R5 K2 ["useState"]
       31 LOADNIL                          R6
       32 CALL                             R5 1 2
       33 GETUPVAL                         R7 5
       34 GETTABLEKS                       R7 R7 K3 ["ContextServices"]
       36 GETTABLEKS                       R7 R7 K4 ["Localization"]
       38 NAMECALL                         R7 R7 K5 ["use"]
       40 CALL                             R7 1 1
       41 GETUPVAL                         R9 6
       42 CALL                             R9 0 1
       43 JUMPIFNOT                        R9 ; [+4]
       44 GETUPVAL                         R8 7
       45 MOVE                             R9 R0
       46 CALL                             R8 1 1
       47 JUMP                             ; [+1]
       48 LOADNIL                          R8
       49 JUMPIFNOT                        R8 ; [+3]
       50 GETTABLEKS                       R9 R8 K6 ["pinToLatestOnLoad"]
       52 JUMP                             ; [+1]
       53 LOADNIL                          R9
       54 GETUPVAL                         R10 0
       55 GETTABLEKS                       R10 R10 K7 ["useCallback"]
       57 NEWCLOSURE                       R11 P0
       58 CAPTURE                          VAL R0
       59 CAPTURE                          UPVAL U8
       60 CAPTURE                          VAL R9
       61 CAPTURE                          UPVAL U9
       62 CAPTURE                          UPVAL U10
       63 CAPTURE                          VAL R6
       64 CAPTURE                          VAL R2
       65 CAPTURE                          VAL R3
       66 NEWTABLE                         R12 0 6
       68 MOVE                             R13 R6
       69 GETTABLEKS                       R14 R0 K8 ["OnPropertyChanged"]
       71 GETTABLEKS                       R15 R2 K9 ["getAssetNameAsync"]
       73 GETTABLEKS                       R16 R3 K10 ["renameNodeAsync"]
       75 GETTABLEKS                       R17 R0 K11 ["GraphPayload"]
       77 GETTABLEKS                       R17 R17 K12 ["id"]
       79 MOVE                             R18 R9
       80 SETLIST                          R12 R13 6 [1]
       82 CALL                             R10 2 1
       83 GETUPVAL                         R11 0
       84 GETTABLEKS                       R11 R11 K13 ["useEffect"]
       86 NEWCLOSURE                       R12 P1
       87 CAPTURE                          VAL R0
       88 CAPTURE                          VAL R6
       89 CAPTURE                          UPVAL U6
       90 CAPTURE                          VAL R1
       91 CAPTURE                          VAL R7
       92 NEWTABLE                         R13 0 3
       94 GETTABLEKS                       R15 R0 K15 ["PropertyLookup"]
       96 GETTABLEKS                       R14 R15 K14 ["AnimationId"]
       98 GETUPVAL                         R16 11
       99 CALL                             R16 0 1
      100 JUMPIFNOT                        R16 ; [+8]
      101 GETTABLEKS                       R16 R4 K16 ["clipReloadVersions"]
      103 GETTABLEKS                       R18 R0 K15 ["PropertyLookup"]
      105 GETTABLEKS                       R17 R18 K14 ["AnimationId"]
      107 GETTABLE                         R15 R16 R17
      108 JUMP                             ; [+1]
      109 LOADNIL                          R15
      110 MOVE                             R16 R6
      111 SETLIST                          R13 R14 3 [1]
      113 CALL                             R11 2 0
      114 GETUPVAL                         R11 12
      115 GETTABLEKS                       R11 R11 K17 ["CompositorNodeUtils"]
      117 GETTABLEKS                       R11 R11 K18 ["createPropertyHelpers"]
      119 MOVE                             R12 R0
      120 CALL                             R11 1 1
      121 GETUPVAL                         R12 0
      122 GETTABLEKS                       R12 R12 K19 ["useMemo"]
      124 NEWCLOSURE                       R13 P2
      125 CAPTURE                          UPVAL U13
      126 CAPTURE                          VAL R5
      127 CAPTURE                          VAL R0
      128 NEWTABLE                         R14 0 5
      130 MOVE                             R15 R5
      131 GETTABLEKS                       R17 R0 K15 ["PropertyLookup"]
      133 GETTABLEKS                       R16 R17 K20 ["Trim"]
      135 GETTABLEKS                       R18 R0 K15 ["PropertyLookup"]
      137 GETTABLEKS                       R17 R18 K21 ["TrimStart"]
      139 GETTABLEKS                       R19 R0 K15 ["PropertyLookup"]
      141 GETTABLEKS                       R18 R19 K22 ["TrimEnd"]
      143 GETTABLEKS                       R20 R0 K24 ["StateLookup"]
      145 GETTABLEKS                       R19 R20 K23 ["TimeProgress"]
      147 SETLIST                          R14 R15 5 [1]
      149 CALL                             R12 2 1
      150 DUPTABLE                         R13 K35 [{"Property_TimeProgress", "Property_AnimationId", "Property_AnimationVersion", "Property_Playmode", "Property_Reverse", "Property_Speed", "Property_Trim", "Property_TrimStart", "Property_TrimEnd", "Property_TimePosition"}]
      151 GETTABLEKS                       R14 R11 K36 ["nextProperty"]
      153 DUPTABLE                         R15 K42 [{["Name"] = "TimeProgress", ["Type"] = "TimeProgress", ["Value"], ["ShowWhenCollapsed"] = True}]
      154 SETTABLEKS                       R12 R15 K39 ["Value"]
      156 CALL                             R14 1 1
      157 SETTABLEKS                       R14 R13 K25 ["Property_TimeProgress"]
      159 GETTABLEKS                       R14 R11 K36 ["nextProperty"]
      161 DUPTABLE                         R15 K48 [{["Name"] = "AnimationId", ["Type"] = "Animation", ["Value"], ["DefaultValue"] = "", ["OnChanged"], ["HidePin"]}]
      162 GETTABLEKS                       R17 R0 K15 ["PropertyLookup"]
      164 GETTABLEKS                       R16 R17 K14 ["AnimationId"]
      166 SETTABLEKS                       R16 R15 K39 ["Value"]
      168 SETTABLEKS                       R10 R15 K46 ["OnChanged"]
      170 GETUPVAL                         R17 14
      171 NOT                              R16 R17
      172 SETTABLEKS                       R16 R15 K47 ["HidePin"]
      174 CALL                             R14 1 1
      175 SETTABLEKS                       R14 R13 K26 ["Property_AnimationId"]
      177 JUMPIFNOT                        R8 ; [+42]
      178 GETTABLEKS                       R14 R11 K36 ["nextProperty"]
      180 DUPTABLE                         R15 K52 [{["Name"] = "AnimationVersion", ["Type"] = "AnimationVersion", ["Value"], ["DefaultValue"] = True, ["OnChanged"], ["IsDisabled"], ["HidePin"] = True, ["ExtraProps"]}]
      181 GETTABLEKS                       R16 R8 K53 ["isLatest"]
      183 SETTABLEKS                       R16 R15 K39 ["Value"]
      185 GETTABLEKS                       R16 R8 K54 ["onVersionChanged"]
      187 SETTABLEKS                       R16 R15 K46 ["OnChanged"]
      189 GETTABLEKS                       R16 R8 K55 ["isAnimationIdBound"]
      191 SETTABLEKS                       R16 R15 K50 ["IsDisabled"]
      193 DUPTABLE                         R16 K58 [{"ContentId", "OnVersionsReloaded"}]
      194 GETTABLEKS                       R20 R0 K15 ["PropertyLookup"]
      196 GETTABLEKS                       R19 R20 K14 ["AnimationId"]
      198 FASTCALL1                        TYPEOF R19 ; [+2]
      199 GETIMPORT                        R18 K60 [typeof]
      201 CALL                             R18 1 1
      202 JUMPIFNOTEQKS                    R18 K61 ["string"] ; [+6]
      204 GETTABLEKS                       R18 R0 K15 ["PropertyLookup"]
      206 GETTABLEKS                       R17 R18 K14 ["AnimationId"]
      208 JUMP                             ; [+1]
      209 LOADNIL                          R17
      210 SETTABLEKS                       R17 R16 K56 ["ContentId"]
      212 GETTABLEKS                       R17 R8 K62 ["onVersionsReloaded"]
      214 SETTABLEKS                       R17 R16 K57 ["OnVersionsReloaded"]
      216 SETTABLEKS                       R16 R15 K51 ["ExtraProps"]
      218 CALL                             R14 1 1
      219 JUMP                             ; [+1]
      220 LOADNIL                          R14
      221 SETTABLEKS                       R14 R13 K27 ["Property_AnimationVersion"]
      223 GETTABLEKS                       R14 R11 K36 ["nextProperty"]
      225 DUPTABLE                         R15 K65 [{["Name"] = "PlayMode", ["Type"] = "Enum.AnimationNodePlayMode", ["Value"], ["DefaultValue"]}]
      226 GETTABLEKS                       R17 R0 K15 ["PropertyLookup"]
      228 GETTABLEKS                       R16 R17 K63 ["PlayMode"]
      230 SETTABLEKS                       R16 R15 K39 ["Value"]
      232 GETIMPORT                        R16 K69 [Enum.AnimationNodePlayMode.Loop]
      234 SETTABLEKS                       R16 R15 K44 ["DefaultValue"]
      236 CALL                             R14 1 1
      237 SETTABLEKS                       R14 R13 K28 ["Property_Playmode"]
      239 GETTABLEKS                       R14 R11 K36 ["nextProperty"]
      241 DUPTABLE                         R15 K73 [{["Name"] = "Reverse", ["Type"] = "Boolean", ["Value"], ["DefaultValue"] = False}]
      242 GETTABLEKS                       R17 R0 K15 ["PropertyLookup"]
      244 GETTABLEKS                       R16 R17 K70 ["Reverse"]
      246 SETTABLEKS                       R16 R15 K39 ["Value"]
      248 CALL                             R14 1 1
      249 SETTABLEKS                       R14 R13 K29 ["Property_Reverse"]
      251 GETTABLEKS                       R14 R11 K36 ["nextProperty"]
      253 DUPTABLE                         R15 K77 [{["Name"] = "Speed", ["Type"] = "Number", ["Value"], ["DefaultValue"] = 1}]
      254 GETTABLEKS                       R17 R0 K15 ["PropertyLookup"]
      256 GETTABLEKS                       R16 R17 K74 ["Speed"]
      258 SETTABLEKS                       R16 R15 K39 ["Value"]
      260 CALL                             R14 1 1
      261 SETTABLEKS                       R14 R13 K30 ["Property_Speed"]
      263 GETTABLEKS                       R14 R11 K36 ["nextProperty"]
      265 DUPTABLE                         R15 K78 [{["Name"] = "Trim", ["Type"] = "Boolean", ["Value"], ["DefaultValue"] = False}]
      266 GETTABLEKS                       R17 R0 K15 ["PropertyLookup"]
      268 GETTABLEKS                       R16 R17 K20 ["Trim"]
      270 SETTABLEKS                       R16 R15 K39 ["Value"]
      272 CALL                             R14 1 1
      273 SETTABLEKS                       R14 R13 K31 ["Property_Trim"]
      275 GETTABLEKS                       R14 R11 K36 ["nextProperty"]
      277 DUPTABLE                         R15 K81 [{["Name"] = "TrimStart", ["Type"] = "Timestamp", ["Value"], ["DefaultValue"] = 0, ["IsDisabled"], ["ExtraProps"]}]
      278 GETTABLEKS                       R17 R0 K15 ["PropertyLookup"]
      280 GETTABLEKS                       R16 R17 K21 ["TrimStart"]
      282 SETTABLEKS                       R16 R15 K39 ["Value"]
      284 GETTABLEKS                       R18 R0 K15 ["PropertyLookup"]
      286 GETTABLEKS                       R17 R18 K20 ["Trim"]
      288 NOT                              R16 R17
      289 SETTABLEKS                       R16 R15 K50 ["IsDisabled"]
      291 JUMPIFNOT                        R5 ; [+48]
      292 DUPTABLE                         R16 K84 [{["Minimum"] = 0, ["Maximum"]}]
      293 GETUPVAL                         R18 6
      294 CALL                             R18 0 1
      295 JUMPIFNOT                        R18 ; [+24]
      296 GETUPVAL                         R19 15
      297 GETTABLEKS                       R19 R19 K85 ["number"]
      299 GETTABLEKS                       R21 R0 K15 ["PropertyLookup"]
      301 GETTABLEKS                       R20 R21 K22 ["TrimEnd"]
      303 GETTABLEKS                       R21 R5 K86 ["Length"]
      305 CALL                             R19 2 1
      306 GETTABLEKS                       R20 R5 K86 ["Length"]
      308 FASTCALL2                        MATH_MIN R19 R20 ; [+3]
      310 GETIMPORT                        R18 K89 [math.min]
      312 CALL                             R18 2 1
      313 FASTCALL2K                       MATH_MAX R18 K80 ; [+4]
      315 LOADK                            R19 K80 [0]
      316 GETIMPORT                        R17 K91 [math.max]
      318 CALL                             R17 2 1
      319 JUMP                             ; [+17]
      320 GETUPVAL                         R18 15
      321 GETTABLEKS                       R18 R18 K85 ["number"]
      323 GETTABLEKS                       R20 R0 K15 ["PropertyLookup"]
      325 GETTABLEKS                       R19 R20 K22 ["TrimEnd"]
      327 GETTABLEKS                       R20 R5 K86 ["Length"]
      329 CALL                             R18 2 1
      330 GETTABLEKS                       R19 R5 K86 ["Length"]
      332 FASTCALL2                        MATH_MIN R18 R19 ; [+3]
      334 GETIMPORT                        R17 K89 [math.min]
      336 CALL                             R17 2 1
      337 SETTABLEKS                       R17 R16 K83 ["Maximum"]
      339 JUMP                             ; [+1]
      340 DUPTABLE                         R16 K92 [{["Minimum"] = 0, ["Maximum"] = 0}]
      341 SETTABLEKS                       R16 R15 K51 ["ExtraProps"]
      343 CALL                             R14 1 1
      344 SETTABLEKS                       R14 R13 K32 ["Property_TrimStart"]
      346 GETTABLEKS                       R14 R11 K36 ["nextProperty"]
      348 DUPTABLE                         R15 K93 [{["Name"] = "TrimEnd", ["Type"] = "Timestamp", ["Value"], ["DefaultValue"] = 0, ["IsDisabled"], ["ExtraProps"]}]
      349 GETTABLEKS                       R17 R0 K15 ["PropertyLookup"]
      351 GETTABLEKS                       R16 R17 K22 ["TrimEnd"]
      353 SETTABLEKS                       R16 R15 K39 ["Value"]
      355 GETTABLEKS                       R18 R0 K15 ["PropertyLookup"]
      357 GETTABLEKS                       R17 R18 K20 ["Trim"]
      359 NOT                              R16 R17
      360 SETTABLEKS                       R16 R15 K50 ["IsDisabled"]
      362 JUMPIFNOT                        R5 ; [+43]
      363 DUPTABLE                         R16 K94 [{"Minimum", "Maximum"}]
      364 GETUPVAL                         R18 6
      365 CALL                             R18 0 1
      366 JUMPIFNOT                        R18 ; [+17]
      367 GETUPVAL                         R18 15
      368 GETTABLEKS                       R18 R18 K85 ["number"]
      370 GETTABLEKS                       R20 R0 K15 ["PropertyLookup"]
      372 GETTABLEKS                       R19 R20 K21 ["TrimStart"]
      374 LOADN                            R20 0
      375 CALL                             R18 2 1
      376 LOADN                            R19 0
      377 GETTABLEKS                       R20 R5 K86 ["Length"]
      379 FASTCALL                         MATH_CLAMP ; [+2]
      380 GETIMPORT                        R17 K96 [math.clamp]
      382 CALL                             R17 3 1
      383 JUMP                             ; [+15]
      384 GETUPVAL                         R18 15
      385 GETTABLEKS                       R18 R18 K85 ["number"]
      387 GETTABLEKS                       R20 R0 K15 ["PropertyLookup"]
      389 GETTABLEKS                       R19 R20 K21 ["TrimStart"]
      391 LOADN                            R20 0
      392 CALL                             R18 2 1
      393 FASTCALL2K                       MATH_MAX R18 K80 ; [+4]
      395 LOADK                            R19 K80 [0]
      396 GETIMPORT                        R17 K91 [math.max]
      398 CALL                             R17 2 1
      399 SETTABLEKS                       R17 R16 K82 ["Minimum"]
      401 GETTABLEKS                       R17 R5 K86 ["Length"]
      403 SETTABLEKS                       R17 R16 K83 ["Maximum"]
      405 JUMP                             ; [+1]
      406 DUPTABLE                         R16 K92 [{["Minimum"] = 0, ["Maximum"] = 0}]
      407 SETTABLEKS                       R16 R15 K51 ["ExtraProps"]
      409 CALL                             R14 1 1
      410 SETTABLEKS                       R14 R13 K33 ["Property_TrimEnd"]
      412 GETUPVAL                         R15 16
      413 JUMPIFEQKNIL                     R15 ; [+22]
      415 GETTABLEKS                       R14 R11 K36 ["nextProperty"]
      417 DUPTABLE                         R15 K98 [{["Name"] = "TimePosition", ["Type"], ["Value"], ["DefaultValue"]}]
      418 GETUPVAL                         R16 16
      419 GETTABLEKS                       R16 R16 K38 ["Type"]
      421 SETTABLEKS                       R16 R15 K38 ["Type"]
      423 GETTABLEKS                       R17 R0 K15 ["PropertyLookup"]
      425 GETTABLEKS                       R16 R17 K97 ["TimePosition"]
      427 SETTABLEKS                       R16 R15 K39 ["Value"]
      429 GETUPVAL                         R16 16
      430 GETTABLEKS                       R16 R16 K39 ["Value"]
      432 SETTABLEKS                       R16 R15 K44 ["DefaultValue"]
      434 CALL                             R14 1 1
      435 JUMP                             ; [+1]
      436 LOADNIL                          R14
      437 SETTABLEKS                       R14 R13 K34 ["Property_TimePosition"]
      439 GETUPVAL                         R14 0
      440 GETTABLEKS                       R14 R14 K99 ["createElement"]
      442 GETUPVAL                         R15 12
      443 GETTABLEKS                       R15 R15 K100 ["CompositorNode"]
      445 GETTABLEKS                       R16 R11 K101 ["nodeProps"]
      447 DUPTABLE                         R17 K104 [{"ContextToolbar", "OutputPin"}]
      448 GETTABLEKS                       R18 R11 K105 ["spotlightButton"]
      450 CALL                             R18 0 1
      451 SETTABLEKS                       R18 R17 K102 ["ContextToolbar"]
      453 GETTABLEKS                       R18 R11 K106 ["outputPin"]
      455 CALL                             R18 0 1
      456 SETTABLEKS                       R18 R17 K103 ["OutputPin"]
      458 CALL                             R16 1 1
      459 MOVE                             R17 R13
      460 CALL                             R14 3 -1
      461 RETURN                           R14 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["AnimationClipProvider"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [script]
        9 LOADK                            R3 K6 ["AnimationEditor"]
       10 NAMECALL                         R1 R1 K7 ["FindFirstAncestor"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K9 [require]
       15 GETTABLEKS                       R3 R1 K10 ["Contexts"]
       17 GETTABLEKS                       R3 R3 K11 ["AnimationClipProviderContext"]
       19 CALL                             R2 1 1
       20 GETIMPORT                        R3 K9 [require]
       22 GETTABLEKS                       R4 R1 K10 ["Contexts"]
       24 GETTABLEKS                       R4 R4 K12 ["AssetNameContext"]
       26 CALL                             R3 1 1
       27 GETIMPORT                        R4 K9 [require]
       29 GETTABLEKS                       R5 R1 K13 ["Parent"]
       31 GETTABLEKS                       R5 R5 K14 ["AssetVersions"]
       33 CALL                             R4 1 1
       34 GETIMPORT                        R5 K9 [require]
       36 GETTABLEKS                       R6 R1 K15 ["Util"]
       38 GETTABLEKS                       R6 R6 K16 ["Constants"]
       40 CALL                             R5 1 1
       41 GETIMPORT                        R6 K9 [require]
       43 GETTABLEKS                       R7 R1 K13 ["Parent"]
       45 GETTABLEKS                       R7 R7 K17 ["Dash"]
       47 CALL                             R6 1 1
       48 GETIMPORT                        R7 K9 [require]
       50 GETTABLEKS                       R8 R1 K15 ["Util"]
       52 GETTABLEKS                       R8 R8 K18 ["ExpectType"]
       54 CALL                             R7 1 1
       55 GETIMPORT                        R8 K9 [require]
       57 GETTABLEKS                       R9 R1 K13 ["Parent"]
       59 GETTABLEKS                       R9 R9 K19 ["Framework"]
       61 CALL                             R8 1 1
       62 GETIMPORT                        R9 K9 [require]
       64 GETTABLEKS                       R10 R1 K10 ["Contexts"]
       66 GETTABLEKS                       R10 R10 K20 ["NativeGraphContext"]
       68 CALL                             R9 1 1
       69 GETIMPORT                        R10 K9 [require]
       71 GETTABLEKS                       R11 R1 K13 ["Parent"]
       73 GETTABLEKS                       R11 R11 K21 ["NodeGraphing"]
       75 CALL                             R10 1 1
       76 GETIMPORT                        R11 K9 [require]
       78 GETTABLEKS                       R12 R1 K10 ["Contexts"]
       80 GETTABLEKS                       R12 R12 K22 ["PublishedClipContext"]
       82 CALL                             R11 1 1
       83 GETIMPORT                        R12 K9 [require]
       85 GETTABLEKS                       R13 R1 K13 ["Parent"]
       87 GETTABLEKS                       R13 R13 K23 ["React"]
       89 CALL                             R12 1 1
       90 GETIMPORT                        R13 K9 [require]
       92 GETTABLEKS                       R14 R1 K24 ["Flags"]
       94 GETTABLEKS                       R14 R14 K25 ["getFFlagAnimGraphUIEnableFeatureMatchNode"]
       96 CALL                             R13 1 1
       97 GETIMPORT                        R14 K9 [require]
       99 GETTABLEKS                       R15 R1 K24 ["Flags"]
      101 GETTABLEKS                       R15 R15 K26 ["getFFlagAnimGraphUI_ClipVersionSelection"]
      103 CALL                             R14 1 1
      104 GETIMPORT                        R15 K9 [require]
      106 GETTABLEKS                       R16 R1 K24 ["Flags"]
      108 GETTABLEKS                       R16 R16 K27 ["getFFlagAnimGraphUI_ReloadPublishedClips"]
      110 CALL                             R15 1 1
      111 GETIMPORT                        R16 K9 [require]
      113 GETTABLEKS                       R17 R1 K28 ["Components"]
      115 GETTABLEKS                       R17 R17 K29 ["NodeView"]
      117 GETTABLEKS                       R17 R17 K30 ["CompositorNodes"]
      119 GETTABLEKS                       R17 R17 K31 ["useClipVersionSelection"]
      121 CALL                             R16 1 1
      122 GETIMPORT                        R17 K1 [game]
      124 LOADK                            R19 K32 ["AnimGraphClipRuntimeSwap"]
      125 NAMECALL                         R17 R17 K33 ["GetEngineFeature"]
      127 CALL                             R17 2 1
      128 DUPCLOSURE                       R18 K34 [PROTO_0]
      129 CAPTURE                          VAL R13
      130 CAPTURE                          VAL R0
      131 MOVE                             R19 R18
      132 CALL                             R19 0 1
      133 DUPCLOSURE                       R20 K35 [PROTO_7]
      134 CAPTURE                          VAL R12
      135 CAPTURE                          VAL R2
      136 CAPTURE                          VAL R3
      137 CAPTURE                          VAL R9
      138 CAPTURE                          VAL R11
      139 CAPTURE                          VAL R8
      140 CAPTURE                          VAL R14
      141 CAPTURE                          VAL R16
      142 CAPTURE                          VAL R0
      143 CAPTURE                          VAL R4
      144 CAPTURE                          VAL R5
      145 CAPTURE                          VAL R15
      146 CAPTURE                          VAL R10
      147 CAPTURE                          VAL R6
      148 CAPTURE                          VAL R17
      149 CAPTURE                          VAL R7
      150 CAPTURE                          VAL R19
      151 RETURN                           R20 1
