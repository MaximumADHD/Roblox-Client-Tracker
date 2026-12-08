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
       11 CALL                             R3 0 1
       12 JUMPIFNOT                        R3 ; [+8]
       13 GETUPVAL                         R3 0
       14 GETTABLEKS                       R3 R3 K0 ["OnPropertyChanged"]
       16 GETUPVAL                         R4 3
       17 GETTABLEKS                       R4 R4 K2 ["ANIMATION_ID_VERSION_IS_LATEST_ATTRIBUTE"]
       19 LOADB                            R5 1
       20 CALL                             R3 2 0
       21 GETUPVAL                         R3 0
       22 GETTABLEKS                       R3 R3 K0 ["OnPropertyChanged"]
       24 LOADK                            R4 K3 ["AnimationId"]
       25 MOVE                             R5 R1
       26 CALL                             R3 2 0
       27 JUMPIFNOT                        R2 ; [+26]
       28 GETUPVAL                         R3 0
       29 GETTABLEKS                       R3 R3 K0 ["OnPropertyChanged"]
       31 LOADK                            R4 K4 ["TrimStart"]
       32 LOADN                            R5 0
       33 CALL                             R3 2 0
       34 GETUPVAL                         R3 0
       35 GETTABLEKS                       R3 R3 K0 ["OnPropertyChanged"]
       37 LOADK                            R4 K5 ["TrimEnd"]
       38 GETTABLEKS                       R5 R2 K6 ["Length"]
       40 CALL                             R3 2 0
       41 GETTABLEKS                       R3 R2 K7 ["Loop"]
       43 JUMPIFNOT                        R3 ; [+7]
       44 GETUPVAL                         R3 0
       45 GETTABLEKS                       R3 R3 K0 ["OnPropertyChanged"]
       47 LOADK                            R4 K8 ["PlayMode"]
       48 GETIMPORT                        R5 K11 [Enum.AnimationNodePlayMode.Loop]
       50 CALL                             R3 2 0
       51 GETUPVAL                         R3 4
       52 MOVE                             R4 R2
       53 CALL                             R3 1 0
       54 GETIMPORT                        R3 K14 [task.spawn]
       56 NEWCLOSURE                       R4 P0
       57 CAPTURE                          UPVAL U5
       58 CAPTURE                          VAL R1
       59 CAPTURE                          UPVAL U6
       60 CAPTURE                          UPVAL U0
       61 CALL                             R3 1 0
       62 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["getAnimationClipAsync"]
        3 GETUPVAL                         R1 1
        4 CALL                             R0 1 1
        5 JUMPIFEQKNIL                     R0 ; [+26]
        7 LOADK                            R3 K1 ["KeyframeSequence"]
        8 NAMECALL                         R1 R0 K2 ["IsA"]
       10 CALL                             R1 2 1
       11 JUMPIF                           R1 ; [+20]
       12 LOADK                            R3 K3 ["CurveAnimation"]
       13 NAMECALL                         R1 R0 K2 ["IsA"]
       15 CALL                             R1 2 1
       16 JUMPIF                           R1 ; [+15]
       17 GETIMPORT                        R1 K5 [warn]
       19 GETUPVAL                         R2 2
       20 LOADK                            R4 K6 ["Common"]
       21 LOADK                            R5 K7 ["AnimationEditor"]
       22 LOADK                            R6 K8 ["ClipNode"]
       23 LOADK                            R7 K9 ["InvalidAssetType"]
       24 DUPTABLE                         R8 K11 [{"assetid"}]
       25 GETUPVAL                         R9 1
       26 SETTABLEKS                       R9 R8 K10 ["assetid"]
       28 NAMECALL                         R2 R2 K12 ["getExternalText"]
       30 CALL                             R2 6 -1
       31 CALL                             R1 -1 0
       32 GETUPVAL                         R1 3
       33 MOVE                             R2 R0
       34 CALL                             R1 1 0
       35 RETURN                           R0 0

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
       26 CAPTURE                          VAL R0
       27 CAPTURE                          UPVAL U3
       28 CAPTURE                          UPVAL U1
       29 CALL                             R1 1 1
       30 NEWCLOSURE                       R2 P1
       31 CAPTURE                          VAL R1
       32 CAPTURE                          UPVAL U1
       33 RETURN                           R2 1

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
       41 GETUPVAL                         R8 0
       42 GETTABLEKS                       R8 R8 K6 ["useCallback"]
       44 NEWCLOSURE                       R9 P0
       45 CAPTURE                          VAL R0
       46 CAPTURE                          UPVAL U6
       47 CAPTURE                          UPVAL U7
       48 CAPTURE                          UPVAL U8
       49 CAPTURE                          VAL R6
       50 CAPTURE                          VAL R2
       51 CAPTURE                          VAL R3
       52 NEWTABLE                         R10 0 5
       54 MOVE                             R11 R6
       55 GETTABLEKS                       R12 R0 K7 ["OnPropertyChanged"]
       57 GETTABLEKS                       R13 R2 K8 ["getAssetNameAsync"]
       59 GETTABLEKS                       R14 R3 K9 ["renameNodeAsync"]
       61 GETTABLEKS                       R15 R0 K10 ["GraphPayload"]
       63 GETTABLEKS                       R15 R15 K11 ["id"]
       65 SETLIST                          R10 R11 5 [1]
       67 CALL                             R8 2 1
       68 GETUPVAL                         R9 0
       69 GETTABLEKS                       R9 R9 K12 ["useEffect"]
       71 NEWCLOSURE                       R10 P1
       72 CAPTURE                          VAL R0
       73 CAPTURE                          VAL R6
       74 CAPTURE                          VAL R1
       75 CAPTURE                          VAL R7
       76 NEWTABLE                         R11 0 3
       78 GETTABLEKS                       R13 R0 K14 ["PropertyLookup"]
       80 GETTABLEKS                       R12 R13 K13 ["AnimationId"]
       82 GETUPVAL                         R14 9
       83 CALL                             R14 0 1
       84 JUMPIFNOT                        R14 ; [+8]
       85 GETTABLEKS                       R14 R4 K15 ["clipReloadVersions"]
       87 GETTABLEKS                       R16 R0 K14 ["PropertyLookup"]
       89 GETTABLEKS                       R15 R16 K13 ["AnimationId"]
       91 GETTABLE                         R13 R14 R15
       92 JUMP                             ; [+1]
       93 LOADNIL                          R13
       94 MOVE                             R14 R6
       95 SETLIST                          R11 R12 3 [1]
       97 CALL                             R9 2 0
       98 GETUPVAL                         R10 7
       99 CALL                             R10 0 1
      100 JUMPIFNOT                        R10 ; [+4]
      101 GETUPVAL                         R9 10
      102 MOVE                             R10 R0
      103 CALL                             R9 1 1
      104 JUMP                             ; [+1]
      105 LOADNIL                          R9
      106 GETUPVAL                         R10 11
      107 GETTABLEKS                       R10 R10 K16 ["CompositorNodeUtils"]
      109 GETTABLEKS                       R10 R10 K17 ["createPropertyHelpers"]
      111 MOVE                             R11 R0
      112 CALL                             R10 1 1
      113 GETUPVAL                         R11 0
      114 GETTABLEKS                       R11 R11 K18 ["useMemo"]
      116 NEWCLOSURE                       R12 P2
      117 CAPTURE                          UPVAL U12
      118 CAPTURE                          VAL R5
      119 CAPTURE                          VAL R0
      120 NEWTABLE                         R13 0 5
      122 MOVE                             R14 R5
      123 GETTABLEKS                       R16 R0 K14 ["PropertyLookup"]
      125 GETTABLEKS                       R15 R16 K19 ["Trim"]
      127 GETTABLEKS                       R17 R0 K14 ["PropertyLookup"]
      129 GETTABLEKS                       R16 R17 K20 ["TrimStart"]
      131 GETTABLEKS                       R18 R0 K14 ["PropertyLookup"]
      133 GETTABLEKS                       R17 R18 K21 ["TrimEnd"]
      135 GETTABLEKS                       R19 R0 K23 ["StateLookup"]
      137 GETTABLEKS                       R18 R19 K22 ["TimeProgress"]
      139 SETLIST                          R13 R14 5 [1]
      141 CALL                             R11 2 1
      142 DUPTABLE                         R12 K34 [{"Property_TimeProgress", "Property_AnimationId", "Property_AnimationVersion", "Property_Playmode", "Property_Reverse", "Property_Speed", "Property_Trim", "Property_TrimStart", "Property_TrimEnd", "Property_TimePosition"}]
      143 GETTABLEKS                       R13 R10 K35 ["nextProperty"]
      145 DUPTABLE                         R14 K41 [{["Name"] = "TimeProgress", ["Type"] = "TimeProgress", ["Value"], ["ShowWhenCollapsed"] = True}]
      146 SETTABLEKS                       R11 R14 K38 ["Value"]
      148 CALL                             R13 1 1
      149 SETTABLEKS                       R13 R12 K24 ["Property_TimeProgress"]
      151 GETTABLEKS                       R13 R10 K35 ["nextProperty"]
      153 DUPTABLE                         R14 K47 [{["Name"] = "AnimationId", ["Type"] = "Animation", ["Value"], ["DefaultValue"] = "", ["OnChanged"], ["HidePin"]}]
      154 GETTABLEKS                       R16 R0 K14 ["PropertyLookup"]
      156 GETTABLEKS                       R15 R16 K13 ["AnimationId"]
      158 SETTABLEKS                       R15 R14 K38 ["Value"]
      160 SETTABLEKS                       R8 R14 K45 ["OnChanged"]
      162 GETUPVAL                         R16 13
      163 NOT                              R15 R16
      164 SETTABLEKS                       R15 R14 K46 ["HidePin"]
      166 CALL                             R13 1 1
      167 SETTABLEKS                       R13 R12 K25 ["Property_AnimationId"]
      169 JUMPIFNOT                        R9 ; [+38]
      170 GETTABLEKS                       R13 R10 K35 ["nextProperty"]
      172 DUPTABLE                         R14 K51 [{["Name"] = "AnimationVersion", ["Type"] = "AnimationVersion", ["Value"], ["DefaultValue"] = True, ["OnChanged"], ["IsDisabled"], ["HidePin"] = True, ["ExtraProps"]}]
      173 GETTABLEKS                       R15 R9 K52 ["isLatest"]
      175 SETTABLEKS                       R15 R14 K38 ["Value"]
      177 GETTABLEKS                       R15 R9 K53 ["onVersionChanged"]
      179 SETTABLEKS                       R15 R14 K45 ["OnChanged"]
      181 GETTABLEKS                       R15 R9 K54 ["isAnimationIdBound"]
      183 SETTABLEKS                       R15 R14 K49 ["IsDisabled"]
      185 DUPTABLE                         R15 K56 [{"ContentId"}]
      186 GETTABLEKS                       R19 R0 K14 ["PropertyLookup"]
      188 GETTABLEKS                       R18 R19 K13 ["AnimationId"]
      190 FASTCALL1                        TYPEOF R18 ; [+2]
      191 GETIMPORT                        R17 K58 [typeof]
      193 CALL                             R17 1 1
      194 JUMPIFNOTEQKS                    R17 K59 ["string"] ; [+6]
      196 GETTABLEKS                       R17 R0 K14 ["PropertyLookup"]
      198 GETTABLEKS                       R16 R17 K13 ["AnimationId"]
      200 JUMP                             ; [+1]
      201 LOADNIL                          R16
      202 SETTABLEKS                       R16 R15 K55 ["ContentId"]
      204 SETTABLEKS                       R15 R14 K50 ["ExtraProps"]
      206 CALL                             R13 1 1
      207 JUMP                             ; [+1]
      208 LOADNIL                          R13
      209 SETTABLEKS                       R13 R12 K26 ["Property_AnimationVersion"]
      211 GETTABLEKS                       R13 R10 K35 ["nextProperty"]
      213 DUPTABLE                         R14 K62 [{["Name"] = "PlayMode", ["Type"] = "Enum.AnimationNodePlayMode", ["Value"], ["DefaultValue"]}]
      214 GETTABLEKS                       R16 R0 K14 ["PropertyLookup"]
      216 GETTABLEKS                       R15 R16 K60 ["PlayMode"]
      218 SETTABLEKS                       R15 R14 K38 ["Value"]
      220 GETIMPORT                        R15 K66 [Enum.AnimationNodePlayMode.Loop]
      222 SETTABLEKS                       R15 R14 K43 ["DefaultValue"]
      224 CALL                             R13 1 1
      225 SETTABLEKS                       R13 R12 K27 ["Property_Playmode"]
      227 GETTABLEKS                       R13 R10 K35 ["nextProperty"]
      229 DUPTABLE                         R14 K70 [{["Name"] = "Reverse", ["Type"] = "Boolean", ["Value"], ["DefaultValue"] = False}]
      230 GETTABLEKS                       R16 R0 K14 ["PropertyLookup"]
      232 GETTABLEKS                       R15 R16 K67 ["Reverse"]
      234 SETTABLEKS                       R15 R14 K38 ["Value"]
      236 CALL                             R13 1 1
      237 SETTABLEKS                       R13 R12 K28 ["Property_Reverse"]
      239 GETTABLEKS                       R13 R10 K35 ["nextProperty"]
      241 DUPTABLE                         R14 K74 [{["Name"] = "Speed", ["Type"] = "Number", ["Value"], ["DefaultValue"] = 1}]
      242 GETTABLEKS                       R16 R0 K14 ["PropertyLookup"]
      244 GETTABLEKS                       R15 R16 K71 ["Speed"]
      246 SETTABLEKS                       R15 R14 K38 ["Value"]
      248 CALL                             R13 1 1
      249 SETTABLEKS                       R13 R12 K29 ["Property_Speed"]
      251 GETTABLEKS                       R13 R10 K35 ["nextProperty"]
      253 DUPTABLE                         R14 K75 [{["Name"] = "Trim", ["Type"] = "Boolean", ["Value"], ["DefaultValue"] = False}]
      254 GETTABLEKS                       R16 R0 K14 ["PropertyLookup"]
      256 GETTABLEKS                       R15 R16 K19 ["Trim"]
      258 SETTABLEKS                       R15 R14 K38 ["Value"]
      260 CALL                             R13 1 1
      261 SETTABLEKS                       R13 R12 K30 ["Property_Trim"]
      263 GETTABLEKS                       R13 R10 K35 ["nextProperty"]
      265 DUPTABLE                         R14 K78 [{["Name"] = "TrimStart", ["Type"] = "Timestamp", ["Value"], ["DefaultValue"] = 0, ["IsDisabled"], ["ExtraProps"]}]
      266 GETTABLEKS                       R16 R0 K14 ["PropertyLookup"]
      268 GETTABLEKS                       R15 R16 K20 ["TrimStart"]
      270 SETTABLEKS                       R15 R14 K38 ["Value"]
      272 GETTABLEKS                       R17 R0 K14 ["PropertyLookup"]
      274 GETTABLEKS                       R16 R17 K19 ["Trim"]
      276 NOT                              R15 R16
      277 SETTABLEKS                       R15 R14 K49 ["IsDisabled"]
      279 JUMPIFNOT                        R5 ; [+48]
      280 DUPTABLE                         R15 K81 [{["Minimum"] = 0, ["Maximum"]}]
      281 GETUPVAL                         R17 7
      282 CALL                             R17 0 1
      283 JUMPIFNOT                        R17 ; [+24]
      284 GETUPVAL                         R18 14
      285 GETTABLEKS                       R18 R18 K82 ["number"]
      287 GETTABLEKS                       R20 R0 K14 ["PropertyLookup"]
      289 GETTABLEKS                       R19 R20 K21 ["TrimEnd"]
      291 GETTABLEKS                       R20 R5 K83 ["Length"]
      293 CALL                             R18 2 1
      294 GETTABLEKS                       R19 R5 K83 ["Length"]
      296 FASTCALL2                        MATH_MIN R18 R19 ; [+3]
      298 GETIMPORT                        R17 K86 [math.min]
      300 CALL                             R17 2 1
      301 FASTCALL2K                       MATH_MAX R17 K77 ; [+4]
      303 LOADK                            R18 K77 [0]
      304 GETIMPORT                        R16 K88 [math.max]
      306 CALL                             R16 2 1
      307 JUMP                             ; [+17]
      308 GETUPVAL                         R17 14
      309 GETTABLEKS                       R17 R17 K82 ["number"]
      311 GETTABLEKS                       R19 R0 K14 ["PropertyLookup"]
      313 GETTABLEKS                       R18 R19 K21 ["TrimEnd"]
      315 GETTABLEKS                       R19 R5 K83 ["Length"]
      317 CALL                             R17 2 1
      318 GETTABLEKS                       R18 R5 K83 ["Length"]
      320 FASTCALL2                        MATH_MIN R17 R18 ; [+3]
      322 GETIMPORT                        R16 K86 [math.min]
      324 CALL                             R16 2 1
      325 SETTABLEKS                       R16 R15 K80 ["Maximum"]
      327 JUMP                             ; [+1]
      328 DUPTABLE                         R15 K89 [{["Minimum"] = 0, ["Maximum"] = 0}]
      329 SETTABLEKS                       R15 R14 K50 ["ExtraProps"]
      331 CALL                             R13 1 1
      332 SETTABLEKS                       R13 R12 K31 ["Property_TrimStart"]
      334 GETTABLEKS                       R13 R10 K35 ["nextProperty"]
      336 DUPTABLE                         R14 K90 [{["Name"] = "TrimEnd", ["Type"] = "Timestamp", ["Value"], ["DefaultValue"] = 0, ["IsDisabled"], ["ExtraProps"]}]
      337 GETTABLEKS                       R16 R0 K14 ["PropertyLookup"]
      339 GETTABLEKS                       R15 R16 K21 ["TrimEnd"]
      341 SETTABLEKS                       R15 R14 K38 ["Value"]
      343 GETTABLEKS                       R17 R0 K14 ["PropertyLookup"]
      345 GETTABLEKS                       R16 R17 K19 ["Trim"]
      347 NOT                              R15 R16
      348 SETTABLEKS                       R15 R14 K49 ["IsDisabled"]
      350 JUMPIFNOT                        R5 ; [+43]
      351 DUPTABLE                         R15 K91 [{"Minimum", "Maximum"}]
      352 GETUPVAL                         R17 7
      353 CALL                             R17 0 1
      354 JUMPIFNOT                        R17 ; [+17]
      355 GETUPVAL                         R17 14
      356 GETTABLEKS                       R17 R17 K82 ["number"]
      358 GETTABLEKS                       R19 R0 K14 ["PropertyLookup"]
      360 GETTABLEKS                       R18 R19 K20 ["TrimStart"]
      362 LOADN                            R19 0
      363 CALL                             R17 2 1
      364 LOADN                            R18 0
      365 GETTABLEKS                       R19 R5 K83 ["Length"]
      367 FASTCALL                         MATH_CLAMP ; [+2]
      368 GETIMPORT                        R16 K93 [math.clamp]
      370 CALL                             R16 3 1
      371 JUMP                             ; [+15]
      372 GETUPVAL                         R17 14
      373 GETTABLEKS                       R17 R17 K82 ["number"]
      375 GETTABLEKS                       R19 R0 K14 ["PropertyLookup"]
      377 GETTABLEKS                       R18 R19 K20 ["TrimStart"]
      379 LOADN                            R19 0
      380 CALL                             R17 2 1
      381 FASTCALL2K                       MATH_MAX R17 K77 ; [+4]
      383 LOADK                            R18 K77 [0]
      384 GETIMPORT                        R16 K88 [math.max]
      386 CALL                             R16 2 1
      387 SETTABLEKS                       R16 R15 K79 ["Minimum"]
      389 GETTABLEKS                       R16 R5 K83 ["Length"]
      391 SETTABLEKS                       R16 R15 K80 ["Maximum"]
      393 JUMP                             ; [+1]
      394 DUPTABLE                         R15 K89 [{["Minimum"] = 0, ["Maximum"] = 0}]
      395 SETTABLEKS                       R15 R14 K50 ["ExtraProps"]
      397 CALL                             R13 1 1
      398 SETTABLEKS                       R13 R12 K32 ["Property_TrimEnd"]
      400 GETUPVAL                         R14 15
      401 JUMPIFEQKNIL                     R14 ; [+22]
      403 GETTABLEKS                       R13 R10 K35 ["nextProperty"]
      405 DUPTABLE                         R14 K95 [{["Name"] = "TimePosition", ["Type"], ["Value"], ["DefaultValue"]}]
      406 GETUPVAL                         R15 15
      407 GETTABLEKS                       R15 R15 K37 ["Type"]
      409 SETTABLEKS                       R15 R14 K37 ["Type"]
      411 GETTABLEKS                       R16 R0 K14 ["PropertyLookup"]
      413 GETTABLEKS                       R15 R16 K94 ["TimePosition"]
      415 SETTABLEKS                       R15 R14 K38 ["Value"]
      417 GETUPVAL                         R15 15
      418 GETTABLEKS                       R15 R15 K38 ["Value"]
      420 SETTABLEKS                       R15 R14 K43 ["DefaultValue"]
      422 CALL                             R13 1 1
      423 JUMP                             ; [+1]
      424 LOADNIL                          R13
      425 SETTABLEKS                       R13 R12 K33 ["Property_TimePosition"]
      427 GETUPVAL                         R13 0
      428 GETTABLEKS                       R13 R13 K96 ["createElement"]
      430 GETUPVAL                         R14 11
      431 GETTABLEKS                       R14 R14 K97 ["CompositorNode"]
      433 GETTABLEKS                       R15 R10 K98 ["nodeProps"]
      435 DUPTABLE                         R16 K101 [{"ContextToolbar", "OutputPin"}]
      436 GETTABLEKS                       R17 R10 K102 ["spotlightButton"]
      438 CALL                             R17 0 1
      439 SETTABLEKS                       R17 R16 K99 ["ContextToolbar"]
      441 GETTABLEKS                       R17 R10 K103 ["outputPin"]
      443 CALL                             R17 0 1
      444 SETTABLEKS                       R17 R16 K100 ["OutputPin"]
      446 CALL                             R15 1 1
      447 MOVE                             R16 R12
      448 CALL                             R13 3 -1
      449 RETURN                           R13 -1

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
       29 GETTABLEKS                       R5 R1 K13 ["Util"]
       31 GETTABLEKS                       R5 R5 K14 ["Constants"]
       33 CALL                             R4 1 1
       34 GETIMPORT                        R5 K9 [require]
       36 GETTABLEKS                       R6 R1 K15 ["Parent"]
       38 GETTABLEKS                       R6 R6 K16 ["Dash"]
       40 CALL                             R5 1 1
       41 GETIMPORT                        R6 K9 [require]
       43 GETTABLEKS                       R7 R1 K13 ["Util"]
       45 GETTABLEKS                       R7 R7 K17 ["ExpectType"]
       47 CALL                             R6 1 1
       48 GETIMPORT                        R7 K9 [require]
       50 GETTABLEKS                       R8 R1 K15 ["Parent"]
       52 GETTABLEKS                       R8 R8 K18 ["Framework"]
       54 CALL                             R7 1 1
       55 GETIMPORT                        R8 K9 [require]
       57 GETTABLEKS                       R9 R1 K10 ["Contexts"]
       59 GETTABLEKS                       R9 R9 K19 ["NativeGraphContext"]
       61 CALL                             R8 1 1
       62 GETIMPORT                        R9 K9 [require]
       64 GETTABLEKS                       R10 R1 K15 ["Parent"]
       66 GETTABLEKS                       R10 R10 K20 ["NodeGraphing"]
       68 CALL                             R9 1 1
       69 GETIMPORT                        R10 K9 [require]
       71 GETTABLEKS                       R11 R1 K10 ["Contexts"]
       73 GETTABLEKS                       R11 R11 K21 ["PublishedClipContext"]
       75 CALL                             R10 1 1
       76 GETIMPORT                        R11 K9 [require]
       78 GETTABLEKS                       R12 R1 K15 ["Parent"]
       80 GETTABLEKS                       R12 R12 K22 ["React"]
       82 CALL                             R11 1 1
       83 GETIMPORT                        R12 K9 [require]
       85 GETTABLEKS                       R13 R1 K23 ["Flags"]
       87 GETTABLEKS                       R13 R13 K24 ["getFFlagAnimGraphUIEnableFeatureMatchNode"]
       89 CALL                             R12 1 1
       90 GETIMPORT                        R13 K9 [require]
       92 GETTABLEKS                       R14 R1 K23 ["Flags"]
       94 GETTABLEKS                       R14 R14 K25 ["getFFlagAnimGraphUI_ClipVersionSelection"]
       96 CALL                             R13 1 1
       97 GETIMPORT                        R14 K9 [require]
       99 GETTABLEKS                       R15 R1 K23 ["Flags"]
      101 GETTABLEKS                       R15 R15 K26 ["getFFlagAnimGraphUI_ReloadPublishedClips"]
      103 CALL                             R14 1 1
      104 GETIMPORT                        R15 K9 [require]
      106 GETTABLEKS                       R16 R1 K27 ["Components"]
      108 GETTABLEKS                       R16 R16 K28 ["NodeView"]
      110 GETTABLEKS                       R16 R16 K29 ["CompositorNodes"]
      112 GETTABLEKS                       R16 R16 K30 ["useClipVersionSelection"]
      114 CALL                             R15 1 1
      115 GETIMPORT                        R16 K1 [game]
      117 LOADK                            R18 K31 ["AnimGraphClipRuntimeSwap"]
      118 NAMECALL                         R16 R16 K32 ["GetEngineFeature"]
      120 CALL                             R16 2 1
      121 DUPCLOSURE                       R17 K33 [PROTO_0]
      122 CAPTURE                          VAL R12
      123 CAPTURE                          VAL R0
      124 MOVE                             R18 R17
      125 CALL                             R18 0 1
      126 DUPCLOSURE                       R19 K34 [PROTO_7]
      127 CAPTURE                          VAL R11
      128 CAPTURE                          VAL R2
      129 CAPTURE                          VAL R3
      130 CAPTURE                          VAL R8
      131 CAPTURE                          VAL R10
      132 CAPTURE                          VAL R7
      133 CAPTURE                          VAL R0
      134 CAPTURE                          VAL R13
      135 CAPTURE                          VAL R4
      136 CAPTURE                          VAL R14
      137 CAPTURE                          VAL R15
      138 CAPTURE                          VAL R9
      139 CAPTURE                          VAL R5
      140 CAPTURE                          VAL R16
      141 CAPTURE                          VAL R6
      142 CAPTURE                          VAL R18
      143 RETURN                           R19 1
