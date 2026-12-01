PROTO_0:
        0 GETTABLEKS                       R1 R0 K0 ["Color"]
        2 GETTABLEKS                       R1 R1 K1 ["Extended"]
        4 GETTABLEKS                       R1 R1 K2 ["Blue"]
        6 GETTABLEKS                       R1 R1 K3 ["Blue_500"]
        8 GETTABLEKS                       R1 R1 K4 ["Color3"]
       10 RETURN                           R1 1

PROTO_1:
        0 GETTABLEKS                       R1 R0 K0 ["Color"]
        2 GETTABLEKS                       R1 R1 K1 ["Extended"]
        4 GETTABLEKS                       R1 R1 K2 ["Orange"]
        6 GETTABLEKS                       R1 R1 K3 ["Orange_900"]
        8 GETTABLEKS                       R1 R1 K4 ["Color3"]
       10 RETURN                           R1 1

PROTO_2:
        0 GETTABLEKS                       R1 R0 K0 ["Color"]
        2 GETTABLEKS                       R1 R1 K1 ["Extended"]
        4 GETTABLEKS                       R1 R1 K2 ["Purple"]
        6 GETTABLEKS                       R1 R1 K3 ["Purple_600"]
        8 GETTABLEKS                       R1 R1 K4 ["Color3"]
       10 RETURN                           R1 1

PROTO_3:
        0 GETTABLEKS                       R1 R0 K0 ["Color"]
        2 GETTABLEKS                       R1 R1 K1 ["Extended"]
        4 GETTABLEKS                       R1 R1 K2 ["Green"]
        6 GETTABLEKS                       R1 R1 K3 ["Green_900"]
        8 GETTABLEKS                       R1 R1 K4 ["Color3"]
       10 RETURN                           R1 1

PROTO_4:
        0 GETTABLEKS                       R1 R0 K0 ["Color"]
        2 GETTABLEKS                       R1 R1 K1 ["Extended"]
        4 GETTABLEKS                       R1 R1 K2 ["Purple"]
        6 GETTABLEKS                       R1 R1 K3 ["Purple_900"]
        8 GETTABLEKS                       R1 R1 K4 ["Color3"]
       10 RETURN                           R1 1

PROTO_5:
        0 GETTABLEKS                       R1 R0 K0 ["Color"]
        2 GETTABLEKS                       R1 R1 K1 ["Extended"]
        4 GETTABLEKS                       R1 R1 K2 ["Red"]
        6 GETTABLEKS                       R1 R1 K3 ["Red_600"]
        8 GETTABLEKS                       R1 R1 K4 ["Color3"]
       10 RETURN                           R1 1

PROTO_6:
        0 GETTABLEKS                       R1 R0 K0 ["Color"]
        2 GETTABLEKS                       R1 R1 K1 ["Extended"]
        4 GETTABLEKS                       R1 R1 K2 ["Blue"]
        6 GETTABLEKS                       R1 R1 K3 ["Blue_700"]
        8 GETTABLEKS                       R1 R1 K4 ["Color3"]
       10 RETURN                           R1 1

PROTO_7:
        0 GETTABLEKS                       R1 R0 K0 ["Color"]
        2 GETTABLEKS                       R1 R1 K1 ["Extended"]
        4 GETTABLEKS                       R1 R1 K2 ["Orange"]
        6 GETTABLEKS                       R1 R1 K3 ["Orange_1000"]
        8 GETTABLEKS                       R1 R1 K4 ["Color3"]
       10 RETURN                           R1 1

PROTO_8:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["Enums"]
        3 GETTABLEKS                       R1 R1 K1 ["ControlState"]
        5 GETTABLEKS                       R1 R1 K2 ["Hover"]
        7 JUMPIFNOTEQ                      R0 R1 ; [+9]
        9 GETUPVAL                         R1 1
       10 GETTABLEKS                       R1 R1 K3 ["onHovered"]
       12 GETUPVAL                         R2 1
       13 GETTABLEKS                       R2 R2 K4 ["index"]
       15 CALL                             R1 1 0
       16 JUMP                             ; [+45]
       17 GETUPVAL                         R1 0
       18 GETTABLEKS                       R1 R1 K0 ["Enums"]
       20 GETTABLEKS                       R1 R1 K1 ["ControlState"]
       22 GETTABLEKS                       R1 R1 K5 ["Pressed"]
       24 JUMPIFNOTEQ                      R0 R1 ; [+9]
       26 GETUPVAL                         R1 1
       27 GETTABLEKS                       R1 R1 K6 ["onClicked"]
       29 GETUPVAL                         R2 1
       30 GETTABLEKS                       R2 R2 K4 ["index"]
       32 CALL                             R1 1 0
       33 JUMP                             ; [+28]
       34 GETUPVAL                         R1 0
       35 GETTABLEKS                       R1 R1 K0 ["Enums"]
       37 GETTABLEKS                       R1 R1 K1 ["ControlState"]
       39 GETTABLEKS                       R1 R1 K7 ["Default"]
       41 JUMPIFNOTEQ                      R0 R1 ; [+20]
       43 GETUPVAL                         R1 2
       44 GETTABLEKS                       R1 R1 K8 ["current"]
       46 GETUPVAL                         R2 0
       47 GETTABLEKS                       R2 R2 K0 ["Enums"]
       49 GETTABLEKS                       R2 R2 K1 ["ControlState"]
       51 GETTABLEKS                       R2 R2 K5 ["Pressed"]
       53 JUMPIFNOTEQ                      R1 R2 ; [+8]
       55 GETUPVAL                         R1 1
       56 GETTABLEKS                       R1 R1 K9 ["startDragging"]
       58 GETUPVAL                         R2 1
       59 GETTABLEKS                       R2 R2 K4 ["index"]
       61 CALL                             R1 1 0
       62 GETUPVAL                         R1 2
       63 SETTABLEKS                       R0 R1 K8 ["current"]
       65 RETURN                           R0 0

PROTO_9:
        0 JUMPIFEQKNIL                     R0 ; [+14]
        2 LOADK                            R3 K0 ["ClipNumber"]
        3 GETUPVAL                         R4 0
        4 GETTABLEKS                       R4 R4 K1 ["clip"]
        6 JUMPIFNOT                        R4 ; [+5]
        7 GETUPVAL                         R4 0
        8 GETTABLEKS                       R4 R4 K1 ["clip"]
       10 GETTABLEKS                       R4 R4 K2 ["number"]
       12 NAMECALL                         R1 R0 K3 ["SetAttribute"]
       14 CALL                             R1 3 0
       15 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["Hooks"]
        3 GETTABLEKS                       R1 R1 K1 ["useTokens"]
        5 CALL                             R1 0 1
        6 GETUPVAL                         R2 1
        7 GETTABLEKS                       R2 R2 K2 ["useRef"]
        9 LOADNIL                          R3
       10 CALL                             R2 1 1
       11 GETUPVAL                         R3 2
       12 GETTABLEKS                       R3 R3 K3 ["useEventCallback"]
       14 NEWCLOSURE                       R4 P0
       15 CAPTURE                          UPVAL U0
       16 CAPTURE                          VAL R0
       17 CAPTURE                          VAL R2
       18 CALL                             R3 1 1
       19 GETUPVAL                         R4 1
       20 GETTABLEKS                       R4 R4 K4 ["createElement"]
       22 GETUPVAL                         R5 0
       23 GETTABLEKS                       R5 R5 K5 ["View"]
       25 DUPTABLE                         R6 K13 [{["tag"], ["stateLayer"], ["onStateChanged"], ["testId"] = "Source", ["LayoutOrder"], ["ref"]}]
       26 NEWTABLE                         R7 8 0
       28 LOADB                            R8 1
       29 SETTABLEKS                       R8 R7 K14 ["size-2500-2500 radius-small"]
       31 GETTABLEKS                       R9 R0 K15 ["clip"]
       33 JUMPIFEQKNIL                     R9 ; [+2]
       35 LOADB                            R8 0 +1
       36 LOADB                            R8 1
       37 SETTABLEKS                       R8 R7 K16 ["bg-shift-100"]
       39 LOADB                            R8 0
       40 GETTABLEKS                       R9 R0 K15 ["clip"]
       42 JUMPIFEQKNIL                     R9 ; [+4]
       44 GETTABLEKS                       R9 R0 K17 ["isActiveClip"]
       46 NOT                              R8 R9
       47 SETTABLEKS                       R8 R7 K18 ["bg-shift-200"]
       49 LOADB                            R8 0
       50 GETTABLEKS                       R9 R0 K15 ["clip"]
       52 JUMPIFEQKNIL                     R9 ; [+3]
       54 GETTABLEKS                       R8 R0 K17 ["isActiveClip"]
       56 SETTABLEKS                       R8 R7 K19 ["bg-shift-400"]
       58 GETTABLEKS                       R9 R0 K20 ["state"]
       60 JUMPIFEQKS                       R9 K21 ["focused"] ; [+2]
       62 LOADB                            R8 0 +1
       63 LOADB                            R8 1
       64 SETTABLEKS                       R8 R7 K22 ["stroke-standard stroke-system-contrast"]
       66 GETTABLEKS                       R9 R0 K20 ["state"]
       68 JUMPIFEQKS                       R9 K23 ["selected"] ; [+2]
       70 LOADB                            R8 0 +1
       71 LOADB                            R8 1
       72 SETTABLEKS                       R8 R7 K24 ["stroke-standard stroke-muted"]
       74 SETTABLEKS                       R7 R6 K6 ["tag"]
       76 DUPTABLE                         R7 K26 [{"affordance"}]
       77 GETUPVAL                         R8 0
       78 GETTABLEKS                       R8 R8 K27 ["Enums"]
       80 GETTABLEKS                       R8 R8 K28 ["StateLayerAffordance"]
       82 GETTABLEKS                       R8 R8 K29 ["Background"]
       84 SETTABLEKS                       R8 R7 K25 ["affordance"]
       86 SETTABLEKS                       R7 R6 K7 ["stateLayer"]
       88 SETTABLEKS                       R3 R6 K8 ["onStateChanged"]
       90 GETTABLEKS                       R7 R0 K30 ["layoutOrder"]
       92 SETTABLEKS                       R7 R6 K11 ["LayoutOrder"]
       94 NEWCLOSURE                       R7 P1
       95 CAPTURE                          VAL R0
       96 SETTABLEKS                       R7 R6 K12 ["ref"]
       98 DUPTABLE                         R7 K33 [{"Shift", "Inner"}]
       99 GETTABLEKS                       R8 R0 K20 ["state"]
      101 JUMPIFNOT                        R8 ; [+8]
      102 GETUPVAL                         R8 1
      103 GETTABLEKS                       R8 R8 K4 ["createElement"]
      105 GETUPVAL                         R9 0
      106 GETTABLEKS                       R9 R9 K5 ["View"]
      108 DUPTABLE                         R10 K37 [{["tag"] = "bg-shift-200 size-full", ["ZIndex"] = -10}]
      109 CALL                             R8 2 1
      110 SETTABLEKS                       R8 R7 K31 ["Shift"]
      112 GETUPVAL                         R8 1
      113 GETTABLEKS                       R8 R8 K4 ["createElement"]
      115 GETUPVAL                         R9 0
      116 GETTABLEKS                       R9 R9 K5 ["View"]
      118 DUPTABLE                         R10 K39 [{["tag"] = "padding-small size-full"}]
      119 DUPTABLE                         R11 K43 [{"FrameNumber", "ClipDisplayName", "Image"}]
      120 GETUPVAL                         R12 1
      121 GETTABLEKS                       R12 R12 K4 ["createElement"]
      123 GETUPVAL                         R13 3
      124 DUPTABLE                         R14 K45 [{"frameNumber"}]
      125 GETTABLEKS                       R15 R0 K46 ["index"]
      127 SETTABLEKS                       R15 R14 K44 ["frameNumber"]
      129 CALL                             R12 2 1
      130 SETTABLEKS                       R12 R11 K40 ["FrameNumber"]
      132 GETTABLEKS                       R12 R0 K15 ["clip"]
      134 JUMPIFNOT                        R12 ; [+44]
      135 GETTABLEKS                       R12 R0 K47 ["clipDisplayName"]
      137 JUMPIFNOT                        R12 ; [+41]
      138 GETUPVAL                         R12 1
      139 GETTABLEKS                       R12 R12 K4 ["createElement"]
      141 GETUPVAL                         R13 0
      142 GETTABLEKS                       R13 R13 K5 ["View"]
      144 DUPTABLE                         R14 K51 [{["tag"] = "auto-x size-0-400 padding-x-xsmall radius-small anchor-bottom-left position-bottom-left", ["ZIndex"] = 10, ["backgroundStyle"]}]
      145 DUPTABLE                         R15 K53 [{"Color3"}]
      146 GETUPVAL                         R17 4
      147 GETTABLEKS                       R21 R0 K15 ["clip"]
      149 GETTABLEKS                       R21 R21 K55 ["number"]
      151 SUBK                             R20 R21 K54 [1]
      152 GETUPVAL                         R22 4
      153 LENGTH                           R21 R22
      154 MOD                              R19 R20 R21
      155 ADDK                             R18 R19 K54 [1]
      156 GETTABLE                         R16 R17 R18
      157 MOVE                             R17 R1
      158 CALL                             R16 1 1
      159 SETTABLEKS                       R16 R15 K52 ["Color3"]
      161 SETTABLEKS                       R15 R14 K50 ["backgroundStyle"]
      163 DUPTABLE                         R15 K57 [{"Text"}]
      164 GETUPVAL                         R16 1
      165 GETTABLEKS                       R16 R16 K4 ["createElement"]
      167 GETUPVAL                         R17 0
      168 GETTABLEKS                       R17 R17 K56 ["Text"]
      170 DUPTABLE                         R18 K59 [{["Text"], ["tag"] = "text-label-small content-action-emphasis auto-x size-0-full"}]
      171 GETTABLEKS                       R19 R0 K47 ["clipDisplayName"]
      173 SETTABLEKS                       R19 R18 K56 ["Text"]
      175 CALL                             R16 2 1
      176 SETTABLEKS                       R16 R15 K56 ["Text"]
      178 CALL                             R12 3 1
      179 SETTABLEKS                       R12 R11 K41 ["ClipDisplayName"]
      181 GETUPVAL                         R12 1
      182 GETTABLEKS                       R12 R12 K4 ["createElement"]
      184 GETUPVAL                         R13 0
      185 GETTABLEKS                       R13 R13 K5 ["View"]
      187 DUPTABLE                         R14 K61 [{["tag"] = "size-full-full anchor-center-center position-center-center"}]
      188 GETUPVAL                         R15 1
      189 GETTABLEKS                       R15 R15 K4 ["createElement"]
      191 GETUPVAL                         R16 0
      192 GETTABLEKS                       R16 R16 K42 ["Image"]
      194 DUPTABLE                         R17 K67 [{["tag"] = "size-full-full", ["testId"] = "ClipImage", ["ImageContent"], ["ScaleType"], ["ResampleMode"]}]
      195 GETTABLEKS                       R18 R0 K68 ["source"]
      197 GETTABLEKS                       R18 R18 K69 ["content"]
      199 SETTABLEKS                       R18 R17 K64 ["ImageContent"]
      201 GETIMPORT                        R18 K72 [Enum.ScaleType.Fit]
      203 SETTABLEKS                       R18 R17 K65 ["ScaleType"]
      205 GETIMPORT                        R18 K75 [Enum.ResamplerMode.Pixelated]
      207 SETTABLEKS                       R18 R17 K66 ["ResampleMode"]
      209 CALL                             R15 2 -1
      210 CALL                             R12 -1 1
      211 SETTABLEKS                       R12 R11 K42 ["Image"]
      213 CALL                             R8 3 1
      214 SETTABLEKS                       R8 R7 K32 ["Inner"]
      216 CALL                             R4 3 -1
      217 RETURN                           R4 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AnimatedImageImporter"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Foundation"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Src"]
       18 GETTABLEKS                       R3 R3 K9 ["Components"]
       20 GETTABLEKS                       R3 R3 K10 ["FrameNumber"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K5 [require]
       25 GETTABLEKS                       R4 R0 K6 ["Packages"]
       27 GETTABLEKS                       R4 R4 K11 ["React"]
       29 CALL                             R3 1 1
       30 GETIMPORT                        R4 K5 [require]
       32 GETTABLEKS                       R5 R0 K6 ["Packages"]
       34 GETTABLEKS                       R5 R5 K12 ["ReactUtils"]
       36 CALL                             R4 1 1
       37 GETIMPORT                        R5 K5 [require]
       39 GETTABLEKS                       R6 R0 K8 ["Src"]
       41 GETTABLEKS                       R6 R6 K13 ["Types"]
       43 CALL                             R5 1 1
       44 NEWTABLE                         R6 0 8
       46 DUPCLOSURE                       R7 K14 [PROTO_0]
       47 DUPCLOSURE                       R8 K15 [PROTO_1]
       48 DUPCLOSURE                       R9 K16 [PROTO_2]
       49 DUPCLOSURE                       R10 K17 [PROTO_3]
       50 DUPCLOSURE                       R11 K18 [PROTO_4]
       51 DUPCLOSURE                       R12 K19 [PROTO_5]
       52 DUPCLOSURE                       R13 K20 [PROTO_6]
       53 DUPCLOSURE                       R14 K21 [PROTO_7]
       54 SETLIST                          R6 R7 8 [1]
       56 DUPCLOSURE                       R7 K22 [PROTO_10]
       57 CAPTURE                          VAL R1
       58 CAPTURE                          VAL R3
       59 CAPTURE                          VAL R4
       60 CAPTURE                          VAL R2
       61 CAPTURE                          VAL R6
       62 RETURN                           R7 1
