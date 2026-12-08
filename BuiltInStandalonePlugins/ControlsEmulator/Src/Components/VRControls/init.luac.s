PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["createElement"]
        3 LOADK                            R2 K1 ["Frame"]
        4 NEWTABLE                         R3 2 0
        6 GETUPVAL                         R4 0
        7 GETTABLEKS                       R4 R4 K2 ["Tag"]
        9 LOADK                            R5 K3 ["X-Row Component-VRMappingLabel"]
       10 SETTABLE                         R5 R3 R4
       11 GETTABLEKS                       R4 R0 K4 ["LayoutOrder"]
       13 SETTABLEKS                       R4 R3 K4 ["LayoutOrder"]
       15 DUPTABLE                         R4 K7 [{"LeftText", "RightText"}]
       16 GETUPVAL                         R5 0
       17 GETTABLEKS                       R5 R5 K0 ["createElement"]
       19 LOADK                            R6 K8 ["TextLabel"]
       20 NEWTABLE                         R7 4 0
       22 GETUPVAL                         R8 0
       23 GETTABLEKS                       R8 R8 K2 ["Tag"]
       25 LOADK                            R9 K9 ["CX-Invisible"]
       26 SETTABLE                         R9 R7 R8
       27 GETTABLEKS                       R8 R0 K10 ["leftText"]
       29 SETTABLEKS                       R8 R7 K11 ["Text"]
       31 GETIMPORT                        R8 K15 [Enum.TextXAlignment.Left]
       33 SETTABLEKS                       R8 R7 K13 ["TextXAlignment"]
       35 GETUPVAL                         R8 1
       36 NAMECALL                         R8 R8 K16 ["getNextOrder"]
       38 CALL                             R8 1 1
       39 SETTABLEKS                       R8 R7 K4 ["LayoutOrder"]
       41 CALL                             R5 2 1
       42 SETTABLEKS                       R5 R4 K5 ["LeftText"]
       44 GETUPVAL                         R5 0
       45 GETTABLEKS                       R5 R5 K0 ["createElement"]
       47 LOADK                            R6 K8 ["TextLabel"]
       48 NEWTABLE                         R7 4 0
       50 GETUPVAL                         R8 0
       51 GETTABLEKS                       R8 R8 K2 ["Tag"]
       53 LOADK                            R9 K9 ["CX-Invisible"]
       54 SETTABLE                         R9 R7 R8
       55 GETTABLEKS                       R8 R0 K17 ["rightText"]
       57 SETTABLEKS                       R8 R7 K11 ["Text"]
       59 GETIMPORT                        R8 K15 [Enum.TextXAlignment.Left]
       61 SETTABLEKS                       R8 R7 K13 ["TextXAlignment"]
       63 GETUPVAL                         R8 1
       64 NAMECALL                         R8 R8 K16 ["getNextOrder"]
       66 CALL                             R8 1 1
       67 SETTABLEKS                       R8 R7 K4 ["LayoutOrder"]
       69 CALL                             R5 2 1
       70 SETTABLEKS                       R5 R4 K6 ["RightText"]
       72 CALL                             R1 3 -1
       73 RETURN                           R1 -1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 1
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 0
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R2 0
        1 GETUPVAL                         R3 1
        2 GETTABLE                         R1 R2 R3
        3 JUMPIFEQKB                       R1 TRUE ; [+2]
        5 LOADB                            R0 0 +1
        6 LOADB                            R0 1
        7 RETURN                           R0 1

PROTO_4:
        0 JUMPIFNOT                        R0 ; [+2]
        1 LOADN                            R1 1
        2 RETURN                           R1 1
        3 LOADN                            R1 0
        4 RETURN                           R1 1

PROTO_5:
        0 GETUPVAL                         R5 0
        1 JUMPIFNOT                        R5 ; [+2]
        2 LOADN                            R4 1
        3 JUMP                             ; [+1]
        4 LOADN                            R4 0
        5 GETUPVAL                         R6 1
        6 JUMPIFNOT                        R6 ; [+2]
        7 LOADN                            R5 1
        8 JUMP                             ; [+1]
        9 LOADN                            R5 0
       10 ADD                              R3 R4 R5
       11 GETUPVAL                         R5 2
       12 JUMPIFNOT                        R5 ; [+2]
       13 LOADN                            R4 1
       14 JUMP                             ; [+1]
       15 LOADN                            R4 0
       16 ADD                              R2 R3 R4
       17 JUMPIFEQKN                       R2 K0 [1] ; [+2]
       19 LOADB                            R3 0 +1
       20 LOADB                            R3 1
       21 JUMPIF                           R0 ; [+3]
       22 JUMPIFNOT                        R3 ; [+2]
       23 LOADB                            R4 0
       24 RETURN                           R4 1
       25 MOVE                             R4 R1
       26 MOVE                             R5 R0
       27 CALL                             R4 1 0
       28 LOADB                            R4 1
       29 RETURN                           R4 1

PROTO_6:
        0 GETUPVAL                         R0 0
        1 JUMPIF                           R0 ; [+27]
        2 GETUPVAL                         R0 1
        3 LOADB                            R1 1
        4 CALL                             R0 1 0
        5 GETUPVAL                         R0 2
        6 GETIMPORT                        R1 K3 [Enum.UserCFrame.Head]
        8 LOADB                            R2 1
        9 LOADB                            R3 0
       10 CALL                             R0 3 0
       11 GETUPVAL                         R0 3
       12 LOADB                            R1 0
       13 CALL                             R0 1 0
       14 GETUPVAL                         R0 2
       15 GETIMPORT                        R1 K5 [Enum.UserCFrame.LeftHand]
       17 LOADB                            R2 0
       18 LOADB                            R3 0
       19 CALL                             R0 3 0
       20 GETUPVAL                         R0 4
       21 LOADB                            R1 0
       22 CALL                             R0 1 0
       23 GETUPVAL                         R0 2
       24 GETIMPORT                        R1 K7 [Enum.UserCFrame.RightHand]
       26 LOADB                            R2 0
       27 LOADB                            R3 0
       28 CALL                             R0 3 0
       29 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["shouldVRControlsRespond"]
        3 JUMPIFNOT                        R0 ; [+24]
        4 GETUPVAL                         R0 1
        5 GETUPVAL                         R2 0
        6 GETTABLEKS                       R2 R2 K1 ["activeVRUserCFrames"]
        8 GETIMPORT                        R3 K5 [Enum.UserCFrame.Head]
       10 GETTABLE                         R1 R2 R3
       11 CALL                             R0 1 0
       12 GETUPVAL                         R0 2
       13 GETUPVAL                         R2 0
       14 GETTABLEKS                       R2 R2 K1 ["activeVRUserCFrames"]
       16 GETIMPORT                        R3 K7 [Enum.UserCFrame.LeftHand]
       18 GETTABLE                         R1 R2 R3
       19 CALL                             R0 1 0
       20 GETUPVAL                         R0 3
       21 GETUPVAL                         R2 0
       22 GETTABLEKS                       R2 R2 K1 ["activeVRUserCFrames"]
       24 GETIMPORT                        R3 K9 [Enum.UserCFrame.RightHand]
       26 GETTABLE                         R1 R2 R3
       27 CALL                             R0 1 0
       28 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 1
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 0
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NOT                              R1 R2
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R1 0
        1 NOT                              R0 R1
        2 GETUPVAL                         R2 1
        3 GETUPVAL                         R6 0
        4 JUMPIFNOT                        R6 ; [+2]
        5 LOADN                            R5 1
        6 JUMP                             ; [+1]
        7 LOADN                            R5 0
        8 GETUPVAL                         R7 2
        9 JUMPIFNOT                        R7 ; [+2]
       10 LOADN                            R6 1
       11 JUMP                             ; [+1]
       12 LOADN                            R6 0
       13 ADD                              R4 R5 R6
       14 GETUPVAL                         R6 3
       15 JUMPIFNOT                        R6 ; [+2]
       16 LOADN                            R5 1
       17 JUMP                             ; [+1]
       18 LOADN                            R5 0
       19 ADD                              R3 R4 R5
       20 JUMPIFEQKN                       R3 K0 [1] ; [+2]
       22 LOADB                            R4 0 +1
       23 LOADB                            R4 1
       24 JUMPIF                           R0 ; [+3]
       25 JUMPIFNOT                        R4 ; [+2]
       26 LOADB                            R1 0
       27 JUMP                             ; [+4]
       28 MOVE                             R5 R2
       29 MOVE                             R6 R0
       30 CALL                             R5 1 0
       31 LOADB                            R1 1
       32 JUMPIFNOT                        R1 ; [+6]
       33 GETUPVAL                         R1 4
       34 GETIMPORT                        R2 K4 [Enum.UserCFrame.Head]
       36 MOVE                             R3 R0
       37 LOADB                            R4 0
       38 CALL                             R1 3 0
       39 RETURN                           R0 0

PROTO_12:
        0 GETUPVAL                         R1 0
        1 NOT                              R0 R1
        2 GETUPVAL                         R2 1
        3 GETUPVAL                         R6 2
        4 JUMPIFNOT                        R6 ; [+2]
        5 LOADN                            R5 1
        6 JUMP                             ; [+1]
        7 LOADN                            R5 0
        8 GETUPVAL                         R7 0
        9 JUMPIFNOT                        R7 ; [+2]
       10 LOADN                            R6 1
       11 JUMP                             ; [+1]
       12 LOADN                            R6 0
       13 ADD                              R4 R5 R6
       14 GETUPVAL                         R6 3
       15 JUMPIFNOT                        R6 ; [+2]
       16 LOADN                            R5 1
       17 JUMP                             ; [+1]
       18 LOADN                            R5 0
       19 ADD                              R3 R4 R5
       20 JUMPIFEQKN                       R3 K0 [1] ; [+2]
       22 LOADB                            R4 0 +1
       23 LOADB                            R4 1
       24 JUMPIF                           R0 ; [+3]
       25 JUMPIFNOT                        R4 ; [+2]
       26 LOADB                            R1 0
       27 JUMP                             ; [+4]
       28 MOVE                             R5 R2
       29 MOVE                             R6 R0
       30 CALL                             R5 1 0
       31 LOADB                            R1 1
       32 JUMPIFNOT                        R1 ; [+6]
       33 GETUPVAL                         R1 4
       34 GETIMPORT                        R2 K4 [Enum.UserCFrame.LeftHand]
       36 MOVE                             R3 R0
       37 LOADB                            R4 0
       38 CALL                             R1 3 0
       39 RETURN                           R0 0

PROTO_13:
        0 GETUPVAL                         R1 0
        1 NOT                              R0 R1
        2 GETUPVAL                         R2 1
        3 GETUPVAL                         R6 2
        4 JUMPIFNOT                        R6 ; [+2]
        5 LOADN                            R5 1
        6 JUMP                             ; [+1]
        7 LOADN                            R5 0
        8 GETUPVAL                         R7 3
        9 JUMPIFNOT                        R7 ; [+2]
       10 LOADN                            R6 1
       11 JUMP                             ; [+1]
       12 LOADN                            R6 0
       13 ADD                              R4 R5 R6
       14 GETUPVAL                         R6 0
       15 JUMPIFNOT                        R6 ; [+2]
       16 LOADN                            R5 1
       17 JUMP                             ; [+1]
       18 LOADN                            R5 0
       19 ADD                              R3 R4 R5
       20 JUMPIFEQKN                       R3 K0 [1] ; [+2]
       22 LOADB                            R4 0 +1
       23 LOADB                            R4 1
       24 JUMPIF                           R0 ; [+3]
       25 JUMPIFNOT                        R4 ; [+2]
       26 LOADB                            R1 0
       27 JUMP                             ; [+4]
       28 MOVE                             R5 R2
       29 MOVE                             R6 R0
       30 CALL                             R5 1 0
       31 LOADB                            R1 1
       32 JUMPIFNOT                        R1 ; [+6]
       33 GETUPVAL                         R1 4
       34 GETIMPORT                        R2 K4 [Enum.UserCFrame.RightHand]
       36 MOVE                             R3 R0
       37 LOADB                            R4 0
       38 CALL                             R1 3 0
       39 RETURN                           R0 0

PROTO_14:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["ResetVRUserCFramesAsync"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_15:
        0 DUPCLOSURE                       R1 K0 [PROTO_14]
        1 CAPTURE                          UPVAL U0
        2 FASTPCALL                        pcall 1 ; [+2]
        3 GETIMPORT                        R0 K2 [pcall]
        5 CALL                             R0 1 0
        6 RETURN                           R0 0

PROTO_16:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 0
        3 GETUPVAL                         R1 1
        4 MOVE                             R2 R0
        5 CALL                             R1 1 0
        6 RETURN                           R0 0

PROTO_17:
        0 GETUPVAL                         R1 0
        1 NAMECALL                         R1 R1 K0 ["use"]
        3 CALL                             R1 1 1
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K1 ["useContext"]
        7 GETUPVAL                         R3 2
        8 CALL                             R2 1 1
        9 GETUPVAL                         R3 1
       10 GETTABLEKS                       R3 R3 K1 ["useContext"]
       12 GETUPVAL                         R4 3
       13 CALL                             R3 1 1
       14 GETTABLEKS                       R3 R3 K2 ["setVRUserCFrameActive"]
       16 GETTABLEKS                       R4 R2 K3 ["activeVRUserCFrames"]
       18 GETUPVAL                         R5 1
       19 GETTABLEKS                       R5 R5 K1 ["useContext"]
       21 GETUPVAL                         R6 3
       22 CALL                             R5 1 1
       23 GETTABLEKS                       R5 R5 K4 ["setVRCFrameTranslationSensitivity"]
       25 GETUPVAL                         R6 1
       26 GETTABLEKS                       R6 R6 K5 ["useState"]
       28 LOADN                            R7 5
       29 CALL                             R6 1 2
       30 JUMPIFNOT                        R3 ; [+2]
       31 JUMPIFNOT                        R4 ; [+1]
       32 JUMPIF                           R5 ; [+1]
       33 RETURN                           R0 0
       34 GETUPVAL                         R8 1
       35 GETTABLEKS                       R8 R8 K5 ["useState"]
       37 GETTABLEKS                       R9 R0 K6 ["shouldShowTooltip"]
       39 CALL                             R8 1 2
       40 GETUPVAL                         R10 1
       41 GETTABLEKS                       R10 R10 K5 ["useState"]
       43 LOADB                            R11 0
       44 CALL                             R10 1 2
       45 GETUPVAL                         R12 1
       46 GETTABLEKS                       R12 R12 K7 ["useCallback"]
       48 NEWCLOSURE                       R13 P0
       49 CAPTURE                          VAL R11
       50 NEWTABLE                         R14 0 1
       52 MOVE                             R15 R11
       53 SETLIST                          R14 R15 1 [1]
       55 CALL                             R12 2 1
       56 GETUPVAL                         R13 1
       57 GETTABLEKS                       R13 R13 K7 ["useCallback"]
       59 NEWCLOSURE                       R14 P1
       60 CAPTURE                          VAL R11
       61 NEWTABLE                         R15 0 1
       63 MOVE                             R16 R11
       64 SETLIST                          R15 R16 1 [1]
       66 CALL                             R13 2 1
       67 GETUPVAL                         R14 1
       68 GETTABLEKS                       R14 R14 K5 ["useState"]
       70 LOADB                            R15 0
       71 CALL                             R14 1 2
       72 GETTABLEKS                       R16 R2 K8 ["gamepadId"]
       74 GETUPVAL                         R17 1
       75 GETTABLEKS                       R17 R17 K9 ["useMemo"]
       77 NEWCLOSURE                       R18 P2
       78 CAPTURE                          UPVAL U4
       79 CAPTURE                          VAL R16
       80 NEWTABLE                         R19 0 1
       82 MOVE                             R20 R16
       83 SETLIST                          R19 R20 1 [1]
       85 CALL                             R17 2 1
       86 GETUPVAL                         R18 1
       87 GETTABLEKS                       R18 R18 K5 ["useState"]
       89 GETIMPORT                        R20 K13 [Enum.UserCFrame.Head]
       91 GETTABLE                         R19 R4 R20
       92 CALL                             R18 1 2
       93 GETUPVAL                         R20 1
       94 GETTABLEKS                       R20 R20 K5 ["useState"]
       96 GETIMPORT                        R22 K15 [Enum.UserCFrame.LeftHand]
       98 GETTABLE                         R21 R4 R22
       99 CALL                             R20 1 2
      100 GETUPVAL                         R22 1
      101 GETTABLEKS                       R22 R22 K5 ["useState"]
      103 GETIMPORT                        R24 K17 [Enum.UserCFrame.RightHand]
      105 GETTABLE                         R23 R4 R24
      106 CALL                             R22 1 2
      107 DUPCLOSURE                       R24 K18 [PROTO_4]
      108 NEWCLOSURE                       R25 P4
      109 CAPTURE                          VAL R18
      110 CAPTURE                          VAL R20
      111 CAPTURE                          VAL R22
      112 GETUPVAL                         R26 1
      113 GETTABLEKS                       R26 R26 K19 ["useEffect"]
      115 NEWCLOSURE                       R27 P5
      116 CAPTURE                          VAL R17
      117 CAPTURE                          VAL R19
      118 CAPTURE                          VAL R3
      119 CAPTURE                          VAL R21
      120 CAPTURE                          VAL R23
      121 NEWTABLE                         R28 0 1
      123 MOVE                             R29 R17
      124 SETLIST                          R28 R29 1 [1]
      126 CALL                             R26 2 0
      127 GETUPVAL                         R26 1
      128 GETTABLEKS                       R26 R26 K19 ["useEffect"]
      130 NEWCLOSURE                       R27 P6
      131 CAPTURE                          VAL R2
      132 CAPTURE                          VAL R19
      133 CAPTURE                          VAL R21
      134 CAPTURE                          VAL R23
      135 NEWTABLE                         R28 0 1
      137 GETTABLEKS                       R29 R2 K3 ["activeVRUserCFrames"]
      139 SETLIST                          R28 R29 1 [1]
      141 CALL                             R26 2 0
      142 GETUPVAL                         R26 1
      143 GETTABLEKS                       R26 R26 K20 ["createElement"]
      145 LOADK                            R27 K21 ["Frame"]
      146 NEWTABLE                         R28 2 0
      148 GETUPVAL                         R29 1
      149 GETTABLEKS                       R29 R29 K22 ["Tag"]
      151 GETUPVAL                         R30 5
      152 LOADK                            R31 K23 ["Component-VRControls CX-Invisible"]
      153 CALL                             R30 1 1
      154 SETTABLE                         R30 R28 R29
      155 GETTABLEKS                       R29 R0 K24 ["LayoutOrder"]
      157 SETTABLEKS                       R29 R28 K24 ["LayoutOrder"]
      159 DUPTABLE                         R29 K26 [{"InnerContainer"}]
      160 GETUPVAL                         R30 1
      161 GETTABLEKS                       R30 R30 K20 ["createElement"]
      163 LOADK                            R31 K21 ["Frame"]
      164 NEWTABLE                         R32 2 0
      166 GETUPVAL                         R33 1
      167 GETTABLEKS                       R33 R33 K22 ["Tag"]
      169 LOADK                            R34 K27 ["CX-Invisible"]
      170 SETTABLE                         R34 R32 R33
      171 GETUPVAL                         R33 6
      172 NAMECALL                         R33 R33 K28 ["getNextOrder"]
      174 CALL                             R33 1 1
      175 SETTABLEKS                       R33 R32 K24 ["LayoutOrder"]
      177 DUPTABLE                         R33 K33 [{"Separator", "Controls", "ResetPositionsTooltip", "Tooltip"}]
      178 GETUPVAL                         R34 1
      179 GETTABLEKS                       R34 R34 K20 ["createElement"]
      181 LOADK                            R35 K21 ["Frame"]
      182 DUPTABLE                         R36 K34 [{"LayoutOrder"}]
      183 GETUPVAL                         R37 6
      184 NAMECALL                         R37 R37 K28 ["getNextOrder"]
      186 CALL                             R37 1 1
      187 SETTABLEKS                       R37 R36 K24 ["LayoutOrder"]
      189 CALL                             R34 2 1
      190 SETTABLEKS                       R34 R33 K29 ["Separator"]
      192 GETUPVAL                         R34 1
      193 GETTABLEKS                       R34 R34 K20 ["createElement"]
      195 LOADK                            R35 K21 ["Frame"]
      196 NEWTABLE                         R36 2 0
      198 GETUPVAL                         R37 1
      199 GETTABLEKS                       R37 R37 K22 ["Tag"]
      201 LOADK                            R38 K35 ["X-Column CX-Invisible"]
      202 SETTABLE                         R38 R36 R37
      203 GETUPVAL                         R37 6
      204 NAMECALL                         R37 R37 K28 ["getNextOrder"]
      206 CALL                             R37 1 1
      207 SETTABLEKS                       R37 R36 K24 ["LayoutOrder"]
      209 DUPTABLE                         R37 K39 [{"LabelAndTooltipFrame", "ContainerFrame", "SliderFrame"}]
      210 GETUPVAL                         R38 1
      211 GETTABLEKS                       R38 R38 K20 ["createElement"]
      213 LOADK                            R39 K21 ["Frame"]
      214 DUPTABLE                         R40 K34 [{"LayoutOrder"}]
      215 GETUPVAL                         R41 6
      216 NAMECALL                         R41 R41 K28 ["getNextOrder"]
      218 CALL                             R41 1 1
      219 SETTABLEKS                       R41 R40 K24 ["LayoutOrder"]
      221 DUPTABLE                         R41 K42 [{"Label", "TooltipButton"}]
      222 GETUPVAL                         R42 1
      223 GETTABLEKS                       R42 R42 K20 ["createElement"]
      225 LOADK                            R43 K43 ["TextLabel"]
      226 NEWTABLE                         R44 4 0
      228 GETUPVAL                         R45 1
      229 GETTABLEKS                       R45 R45 K22 ["Tag"]
      231 LOADK                            R46 K27 ["CX-Invisible"]
      232 SETTABLE                         R46 R44 R45
      233 LOADK                            R47 K44 ["VRControls"]
      234 LOADK                            R48 K45 ["MoveAndRotateLabel"]
      235 NAMECALL                         R45 R1 K46 ["getText"]
      237 CALL                             R45 3 1
      238 SETTABLEKS                       R45 R44 K47 ["Text"]
      240 GETUPVAL                         R45 6
      241 NAMECALL                         R45 R45 K28 ["getNextOrder"]
      243 CALL                             R45 1 1
      244 SETTABLEKS                       R45 R44 K24 ["LayoutOrder"]
      246 CALL                             R42 2 1
      247 SETTABLEKS                       R42 R41 K40 ["Label"]
      249 GETUPVAL                         R42 1
      250 GETTABLEKS                       R42 R42 K20 ["createElement"]
      252 LOADK                            R43 K48 ["TextButton"]
      253 NEWTABLE                         R44 8 0
      255 GETUPVAL                         R45 1
      256 GETTABLEKS                       R45 R45 K22 ["Tag"]
      258 GETUPVAL                         R46 5
      259 LOADK                            R47 K49 ["X-Circle"]
      260 JUMPIF                           R8 ; [+1]
      261 JUMPIFNOT                        R14 ; [+2]
      262 LOADK                            R48 K50 ["FilledIn"]
      263 JUMP                             ; [+1]
      264 LOADNIL                          R48
      265 CALL                             R46 2 1
      266 SETTABLE                         R46 R44 R45
      267 LOADK                            R47 K44 ["VRControls"]
      268 LOADK                            R48 K51 ["TooltipInfoLabel"]
      269 NAMECALL                         R45 R1 K46 ["getText"]
      271 CALL                             R45 3 1
      272 SETTABLEKS                       R45 R44 K47 ["Text"]
      274 GETIMPORT                        R45 K54 [UDim2.fromOffset]
      276 LOADN                            R46 20
      277 LOADN                            R47 20
      278 CALL                             R45 2 1
      279 SETTABLEKS                       R45 R44 K55 ["Size"]
      281 GETUPVAL                         R45 6
      282 NAMECALL                         R45 R45 K28 ["getNextOrder"]
      284 CALL                             R45 1 1
      285 SETTABLEKS                       R45 R44 K24 ["LayoutOrder"]
      287 GETUPVAL                         R45 1
      288 GETTABLEKS                       R45 R45 K56 ["Event"]
      290 GETTABLEKS                       R45 R45 K57 ["MouseEnter"]
      292 NEWCLOSURE                       R46 P7
      293 CAPTURE                          VAL R15
      294 SETTABLE                         R46 R44 R45
      295 GETUPVAL                         R45 1
      296 GETTABLEKS                       R45 R45 K56 ["Event"]
      298 GETTABLEKS                       R45 R45 K58 ["MouseLeave"]
      300 NEWCLOSURE                       R46 P8
      301 CAPTURE                          VAL R15
      302 SETTABLE                         R46 R44 R45
      303 GETUPVAL                         R45 1
      304 GETTABLEKS                       R45 R45 K56 ["Event"]
      306 GETTABLEKS                       R45 R45 K59 ["MouseButton1Click"]
      308 NEWCLOSURE                       R46 P9
      309 CAPTURE                          VAL R9
      310 CAPTURE                          VAL R8
      311 SETTABLE                         R46 R44 R45
      312 CALL                             R42 2 1
      313 SETTABLEKS                       R42 R41 K41 ["TooltipButton"]
      315 CALL                             R38 3 1
      316 SETTABLEKS                       R38 R37 K36 ["LabelAndTooltipFrame"]
      318 GETUPVAL                         R38 1
      319 GETTABLEKS                       R38 R38 K20 ["createElement"]
      321 LOADK                            R39 K21 ["Frame"]
      322 DUPTABLE                         R40 K34 [{"LayoutOrder"}]
      323 GETUPVAL                         R41 6
      324 NAMECALL                         R41 R41 K28 ["getNextOrder"]
      326 CALL                             R41 1 1
      327 SETTABLEKS                       R41 R40 K24 ["LayoutOrder"]
      329 DUPTABLE                         R41 K62 [{"CheckboxFrame", "ResetPositionsFrame"}]
      330 GETUPVAL                         R42 1
      331 GETTABLEKS                       R42 R42 K20 ["createElement"]
      333 LOADK                            R43 K21 ["Frame"]
      334 DUPTABLE                         R44 K34 [{"LayoutOrder"}]
      335 GETUPVAL                         R45 6
      336 NAMECALL                         R45 R45 K28 ["getNextOrder"]
      338 CALL                             R45 1 1
      339 SETTABLEKS                       R45 R44 K24 ["LayoutOrder"]
      341 DUPTABLE                         R45 K66 [{"HeadsetBox", "LeftHandBox", "RightHandBox"}]
      342 GETUPVAL                         R46 1
      343 GETTABLEKS                       R46 R46 K20 ["createElement"]
      345 GETUPVAL                         R47 7
      346 DUPTABLE                         R48 K72 [{["Checked"], ["Key"], ["OnClick"], ["Text"], ["Disabled"] = False, ["LayoutOrder"]}]
      347 SETTABLEKS                       R18 R48 K67 ["Checked"]
      349 GETIMPORT                        R49 K13 [Enum.UserCFrame.Head]
      351 GETTABLEKS                       R49 R49 K73 ["Name"]
      353 SETTABLEKS                       R49 R48 K68 ["Key"]
      355 NEWCLOSURE                       R49 P10
      356 CAPTURE                          VAL R18
      357 CAPTURE                          VAL R19
      358 CAPTURE                          VAL R20
      359 CAPTURE                          VAL R22
      360 CAPTURE                          VAL R3
      361 SETTABLEKS                       R49 R48 K69 ["OnClick"]
      363 LOADK                            R51 K44 ["VRControls"]
      364 LOADK                            R52 K74 ["HeadsetLabel"]
      365 NAMECALL                         R49 R1 K46 ["getText"]
      367 CALL                             R49 3 1
      368 SETTABLEKS                       R49 R48 K47 ["Text"]
      370 GETUPVAL                         R49 6
      371 NAMECALL                         R49 R49 K28 ["getNextOrder"]
      373 CALL                             R49 1 1
      374 SETTABLEKS                       R49 R48 K24 ["LayoutOrder"]
      376 CALL                             R46 2 1
      377 SETTABLEKS                       R46 R45 K63 ["HeadsetBox"]
      379 GETUPVAL                         R46 1
      380 GETTABLEKS                       R46 R46 K20 ["createElement"]
      382 GETUPVAL                         R47 7
      383 DUPTABLE                         R48 K75 [{"Checked", "Key", "OnClick", "Text", "Disabled", "LayoutOrder"}]
      384 SETTABLEKS                       R20 R48 K67 ["Checked"]
      386 GETIMPORT                        R49 K15 [Enum.UserCFrame.LeftHand]
      388 GETTABLEKS                       R49 R49 K73 ["Name"]
      390 SETTABLEKS                       R49 R48 K68 ["Key"]
      392 NEWCLOSURE                       R49 P11
      393 CAPTURE                          VAL R20
      394 CAPTURE                          VAL R21
      395 CAPTURE                          VAL R18
      396 CAPTURE                          VAL R22
      397 CAPTURE                          VAL R3
      398 SETTABLEKS                       R49 R48 K69 ["OnClick"]
      400 LOADK                            R51 K44 ["VRControls"]
      401 LOADK                            R52 K76 ["LeftControllerLabel"]
      402 NAMECALL                         R49 R1 K46 ["getText"]
      404 CALL                             R49 3 1
      405 SETTABLEKS                       R49 R48 K47 ["Text"]
      407 NOT                              R49 R17
      408 SETTABLEKS                       R49 R48 K70 ["Disabled"]
      410 GETUPVAL                         R49 6
      411 NAMECALL                         R49 R49 K28 ["getNextOrder"]
      413 CALL                             R49 1 1
      414 SETTABLEKS                       R49 R48 K24 ["LayoutOrder"]
      416 CALL                             R46 2 1
      417 SETTABLEKS                       R46 R45 K64 ["LeftHandBox"]
      419 GETUPVAL                         R46 1
      420 GETTABLEKS                       R46 R46 K20 ["createElement"]
      422 GETUPVAL                         R47 7
      423 DUPTABLE                         R48 K75 [{"Checked", "Key", "OnClick", "Text", "Disabled", "LayoutOrder"}]
      424 SETTABLEKS                       R22 R48 K67 ["Checked"]
      426 GETIMPORT                        R49 K17 [Enum.UserCFrame.RightHand]
      428 GETTABLEKS                       R49 R49 K73 ["Name"]
      430 SETTABLEKS                       R49 R48 K68 ["Key"]
      432 NEWCLOSURE                       R49 P12
      433 CAPTURE                          VAL R22
      434 CAPTURE                          VAL R23
      435 CAPTURE                          VAL R18
      436 CAPTURE                          VAL R20
      437 CAPTURE                          VAL R3
      438 SETTABLEKS                       R49 R48 K69 ["OnClick"]
      440 LOADK                            R51 K44 ["VRControls"]
      441 LOADK                            R52 K77 ["RightControllerLabel"]
      442 NAMECALL                         R49 R1 K46 ["getText"]
      444 CALL                             R49 3 1
      445 SETTABLEKS                       R49 R48 K47 ["Text"]
      447 NOT                              R49 R17
      448 SETTABLEKS                       R49 R48 K70 ["Disabled"]
      450 GETUPVAL                         R49 6
      451 NAMECALL                         R49 R49 K28 ["getNextOrder"]
      453 CALL                             R49 1 1
      454 SETTABLEKS                       R49 R48 K24 ["LayoutOrder"]
      456 CALL                             R46 2 1
      457 SETTABLEKS                       R46 R45 K65 ["RightHandBox"]
      459 CALL                             R42 3 1
      460 SETTABLEKS                       R42 R41 K60 ["CheckboxFrame"]
      462 GETTABLEKS                       R42 R0 K78 ["inPlayClient"]
      464 JUMPIFNOT                        R42 ; [+68]
      465 GETUPVAL                         R42 1
      466 GETTABLEKS                       R42 R42 K20 ["createElement"]
      468 LOADK                            R43 K21 ["Frame"]
      469 DUPTABLE                         R44 K34 [{"LayoutOrder"}]
      470 GETUPVAL                         R45 6
      471 NAMECALL                         R45 R45 K28 ["getNextOrder"]
      473 CALL                             R45 1 1
      474 SETTABLEKS                       R45 R44 K24 ["LayoutOrder"]
      476 DUPTABLE                         R45 K80 [{"ResetPositionsButton"}]
      477 GETUPVAL                         R46 1
      478 GETTABLEKS                       R46 R46 K20 ["createElement"]
      480 LOADK                            R47 K81 ["ImageButton"]
      481 NEWTABLE                         R48 8 0
      483 GETUPVAL                         R49 1
      484 GETTABLEKS                       R49 R49 K22 ["Tag"]
      486 LOADK                            R50 K82 ["data-testid=ResetPositionsButton"]
      487 SETTABLE                         R50 R48 R49
      488 GETUPVAL                         R49 1
      489 GETTABLEKS                       R49 R49 K56 ["Event"]
      491 GETTABLEKS                       R49 R49 K57 ["MouseEnter"]
      493 SETTABLE                         R12 R48 R49
      494 GETUPVAL                         R49 1
      495 GETTABLEKS                       R49 R49 K56 ["Event"]
      497 GETTABLEKS                       R49 R49 K58 ["MouseLeave"]
      499 SETTABLE                         R13 R48 R49
      500 GETUPVAL                         R49 1
      501 GETTABLEKS                       R49 R49 K56 ["Event"]
      503 GETTABLEKS                       R49 R49 K59 ["MouseButton1Click"]
      505 DUPCLOSURE                       R50 K83 [PROTO_15]
      506 CAPTURE                          UPVAL U8
      507 SETTABLE                         R50 R48 R49
      508 GETUPVAL                         R49 6
      509 NAMECALL                         R49 R49 K28 ["getNextOrder"]
      511 CALL                             R49 1 1
      512 SETTABLEKS                       R49 R48 K24 ["LayoutOrder"]
      514 DUPTABLE                         R49 K85 [{"ResetIconImage"}]
      515 GETUPVAL                         R50 1
      516 GETTABLEKS                       R50 R50 K20 ["createElement"]
      518 LOADK                            R51 K86 ["ImageLabel"]
      519 DUPTABLE                         R52 K34 [{"LayoutOrder"}]
      520 GETUPVAL                         R53 6
      521 NAMECALL                         R53 R53 K28 ["getNextOrder"]
      523 CALL                             R53 1 1
      524 SETTABLEKS                       R53 R52 K24 ["LayoutOrder"]
      526 CALL                             R50 2 1
      527 SETTABLEKS                       R50 R49 K84 ["ResetIconImage"]
      529 CALL                             R46 3 1
      530 SETTABLEKS                       R46 R45 K79 ["ResetPositionsButton"]
      532 CALL                             R42 3 1
      533 SETTABLEKS                       R42 R41 K61 ["ResetPositionsFrame"]
      535 CALL                             R38 3 1
      536 SETTABLEKS                       R38 R37 K37 ["ContainerFrame"]
      538 GETUPVAL                         R38 1
      539 GETTABLEKS                       R38 R38 K20 ["createElement"]
      541 LOADK                            R39 K21 ["Frame"]
      542 NEWTABLE                         R40 2 0
      544 GETUPVAL                         R41 1
      545 GETTABLEKS                       R41 R41 K22 ["Tag"]
      547 LOADK                            R42 K87 ["data-testid=TranslationSlider"]
      548 SETTABLE                         R42 R40 R41
      549 GETUPVAL                         R41 6
      550 NAMECALL                         R41 R41 K28 ["getNextOrder"]
      552 CALL                             R41 1 1
      553 SETTABLEKS                       R41 R40 K24 ["LayoutOrder"]
      555 DUPTABLE                         R41 K90 [{"SliderLabel", "TranslationSlider"}]
      556 GETUPVAL                         R42 1
      557 GETTABLEKS                       R42 R42 K20 ["createElement"]
      559 LOADK                            R43 K43 ["TextLabel"]
      560 NEWTABLE                         R44 4 0
      562 GETUPVAL                         R45 1
      563 GETTABLEKS                       R45 R45 K22 ["Tag"]
      565 LOADK                            R46 K27 ["CX-Invisible"]
      566 SETTABLE                         R46 R44 R45
      567 LOADK                            R47 K44 ["VRControls"]
      568 LOADK                            R48 K91 ["TranslationSensitivityLabel"]
      569 NAMECALL                         R45 R1 K46 ["getText"]
      571 CALL                             R45 3 1
      572 SETTABLEKS                       R45 R44 K47 ["Text"]
      574 GETUPVAL                         R45 6
      575 NAMECALL                         R45 R45 K28 ["getNextOrder"]
      577 CALL                             R45 1 1
      578 SETTABLEKS                       R45 R44 K24 ["LayoutOrder"]
      580 CALL                             R42 2 1
      581 SETTABLEKS                       R42 R41 K88 ["SliderLabel"]
      583 GETUPVAL                         R42 1
      584 GETTABLEKS                       R42 R42 K20 ["createElement"]
      586 GETUPVAL                         R43 9
      587 DUPTABLE                         R44 K104 [{["LayoutOrder"], ["AnchorPoint"], ["Disabled"] = False, ["Value"], ["Min"] = 1, ["Max"] = 10, ["OnValueChanged"], ["SnapIncrement"] = 1, ["VerticalDragTolerance"] = 0, ["ShowInput"] = True}]
      588 GETUPVAL                         R45 6
      589 NAMECALL                         R45 R45 K28 ["getNextOrder"]
      591 CALL                             R45 1 1
      592 SETTABLEKS                       R45 R44 K24 ["LayoutOrder"]
      594 GETIMPORT                        R45 K107 [Vector2.new]
      596 LOADN                            R46 0
      597 LOADN                            R47 0
      598 CALL                             R45 2 1
      599 SETTABLEKS                       R45 R44 K92 ["AnchorPoint"]
      601 SETTABLEKS                       R6 R44 K93 ["Value"]
      603 NEWCLOSURE                       R45 P14
      604 CAPTURE                          VAL R7
      605 CAPTURE                          VAL R5
      606 SETTABLEKS                       R45 R44 K98 ["OnValueChanged"]
      608 CALL                             R42 2 1
      609 SETTABLEKS                       R42 R41 K89 ["TranslationSlider"]
      611 CALL                             R38 3 1
      612 SETTABLEKS                       R38 R37 K38 ["SliderFrame"]
      614 CALL                             R34 3 1
      615 SETTABLEKS                       R34 R33 K30 ["Controls"]
      617 GETTABLEKS                       R34 R0 K78 ["inPlayClient"]
      619 JUMPIFNOT                        R34 ; [+27]
      620 MOVE                             R34 R10
      621 JUMPIFNOT                        R34 ; [+25]
      622 GETUPVAL                         R34 1
      623 GETTABLEKS                       R34 R34 K20 ["createElement"]
      625 LOADK                            R35 K43 ["TextLabel"]
      626 NEWTABLE                         R36 4 0
      628 GETUPVAL                         R37 1
      629 GETTABLEKS                       R37 R37 K22 ["Tag"]
      631 LOADK                            R38 K108 ["ResetPositionsTooltip data-testid=ResetPositionsTooltip"]
      632 SETTABLE                         R38 R36 R37
      633 LOADK                            R39 K44 ["VRControls"]
      634 LOADK                            R40 K109 ["ResetAllLabel"]
      635 NAMECALL                         R37 R1 K46 ["getText"]
      637 CALL                             R37 3 1
      638 SETTABLEKS                       R37 R36 K47 ["Text"]
      640 GETUPVAL                         R37 6
      641 NAMECALL                         R37 R37 K28 ["getNextOrder"]
      643 CALL                             R37 1 1
      644 SETTABLEKS                       R37 R36 K24 ["LayoutOrder"]
      646 CALL                             R34 2 1
      647 SETTABLEKS                       R34 R33 K31 ["ResetPositionsTooltip"]
      649 MOVE                             R34 R8
      650 JUMPIFNOT                        R34 ; [+208]
      651 GETUPVAL                         R34 1
      652 GETTABLEKS                       R34 R34 K20 ["createElement"]
      654 LOADK                            R35 K21 ["Frame"]
      655 NEWTABLE                         R36 1 0
      657 GETUPVAL                         R37 1
      658 GETTABLEKS                       R37 R37 K22 ["Tag"]
      660 LOADK                            R38 K110 ["data-testid=Tooltip"]
      661 SETTABLE                         R38 R36 R37
      662 DUPTABLE                         R37 K118 [{"MoveMapping", "FlyMapping", "RotateMapping", "TiltMapping", "ToggleCursorLock", "SwitchControllers", "MouseMapping1"}]
      663 GETUPVAL                         R38 1
      664 GETTABLEKS                       R38 R38 K20 ["createElement"]
      666 GETUPVAL                         R39 10
      667 DUPTABLE                         R40 K121 [{"leftText", "rightText", "LayoutOrder"}]
      668 LOADK                            R43 K44 ["VRControls"]
      669 LOADK                            R44 K122 ["MoveHelpLabel"]
      670 NAMECALL                         R41 R1 K46 ["getText"]
      672 CALL                             R41 3 1
      673 SETTABLEKS                       R41 R40 K119 ["leftText"]
      675 LOADK                            R43 K44 ["VRControls"]
      676 LOADK                            R44 K123 ["ShiftWASDLabel"]
      677 NAMECALL                         R41 R1 K46 ["getText"]
      679 CALL                             R41 3 1
      680 SETTABLEKS                       R41 R40 K120 ["rightText"]
      682 GETUPVAL                         R41 6
      683 NAMECALL                         R41 R41 K28 ["getNextOrder"]
      685 CALL                             R41 1 1
      686 SETTABLEKS                       R41 R40 K24 ["LayoutOrder"]
      688 CALL                             R38 2 1
      689 SETTABLEKS                       R38 R37 K111 ["MoveMapping"]
      691 GETUPVAL                         R38 1
      692 GETTABLEKS                       R38 R38 K20 ["createElement"]
      694 GETUPVAL                         R39 10
      695 DUPTABLE                         R40 K121 [{"leftText", "rightText", "LayoutOrder"}]
      696 LOADK                            R43 K44 ["VRControls"]
      697 LOADK                            R44 K124 ["FlyUpDownHelpLabel"]
      698 NAMECALL                         R41 R1 K46 ["getText"]
      700 CALL                             R41 3 1
      701 SETTABLEKS                       R41 R40 K119 ["leftText"]
      703 LOADK                            R43 K44 ["VRControls"]
      704 LOADK                            R44 K125 ["ShiftEQLabel"]
      705 NAMECALL                         R41 R1 K46 ["getText"]
      707 CALL                             R41 3 1
      708 SETTABLEKS                       R41 R40 K120 ["rightText"]
      710 GETUPVAL                         R41 6
      711 NAMECALL                         R41 R41 K28 ["getNextOrder"]
      713 CALL                             R41 1 1
      714 SETTABLEKS                       R41 R40 K24 ["LayoutOrder"]
      716 CALL                             R38 2 1
      717 SETTABLEKS                       R38 R37 K112 ["FlyMapping"]
      719 GETUPVAL                         R38 1
      720 GETTABLEKS                       R38 R38 K20 ["createElement"]
      722 GETUPVAL                         R39 10
      723 DUPTABLE                         R40 K121 [{"leftText", "rightText", "LayoutOrder"}]
      724 LOADK                            R43 K44 ["VRControls"]
      725 LOADK                            R44 K126 ["RotateHelpLabel"]
      726 NAMECALL                         R41 R1 K46 ["getText"]
      728 CALL                             R41 3 1
      729 SETTABLEKS                       R41 R40 K119 ["leftText"]
      731 LOADK                            R43 K44 ["VRControls"]
      732 LOADK                            R44 K127 ["MouseMoveHelpLabel"]
      733 NAMECALL                         R41 R1 K46 ["getText"]
      735 CALL                             R41 3 1
      736 SETTABLEKS                       R41 R40 K120 ["rightText"]
      738 GETUPVAL                         R41 6
      739 NAMECALL                         R41 R41 K28 ["getNextOrder"]
      741 CALL                             R41 1 1
      742 SETTABLEKS                       R41 R40 K24 ["LayoutOrder"]
      744 CALL                             R38 2 1
      745 SETTABLEKS                       R38 R37 K113 ["RotateMapping"]
      747 GETUPVAL                         R38 1
      748 GETTABLEKS                       R38 R38 K20 ["createElement"]
      750 GETUPVAL                         R39 10
      751 DUPTABLE                         R40 K121 [{"leftText", "rightText", "LayoutOrder"}]
      752 LOADK                            R43 K44 ["VRControls"]
      753 LOADK                            R44 K128 ["TiltHelpLabel"]
      754 NAMECALL                         R41 R1 K46 ["getText"]
      756 CALL                             R41 3 1
      757 SETTABLEKS                       R41 R40 K119 ["leftText"]
      759 LOADK                            R43 K44 ["VRControls"]
      760 LOADK                            R44 K129 ["RightClickAndMouseMoveHelpLabel"]
      761 NAMECALL                         R41 R1 K46 ["getText"]
      763 CALL                             R41 3 1
      764 SETTABLEKS                       R41 R40 K120 ["rightText"]
      766 GETUPVAL                         R41 6
      767 NAMECALL                         R41 R41 K28 ["getNextOrder"]
      769 CALL                             R41 1 1
      770 SETTABLEKS                       R41 R40 K24 ["LayoutOrder"]
      772 CALL                             R38 2 1
      773 SETTABLEKS                       R38 R37 K114 ["TiltMapping"]
      775 GETUPVAL                         R38 1
      776 GETTABLEKS                       R38 R38 K20 ["createElement"]
      778 GETUPVAL                         R39 10
      779 DUPTABLE                         R40 K121 [{"leftText", "rightText", "LayoutOrder"}]
      780 LOADK                            R43 K44 ["VRControls"]
      781 LOADK                            R44 K130 ["ToggleCursorLockLabel"]
      782 NAMECALL                         R41 R1 K46 ["getText"]
      784 CALL                             R41 3 1
      785 SETTABLEKS                       R41 R40 K119 ["leftText"]
      787 LOADK                            R43 K44 ["VRControls"]
      788 LOADK                            R44 K131 ["ToggleCursorShortcutLabel"]
      789 NAMECALL                         R41 R1 K46 ["getText"]
      791 CALL                             R41 3 1
      792 SETTABLEKS                       R41 R40 K120 ["rightText"]
      794 GETUPVAL                         R41 6
      795 NAMECALL                         R41 R41 K28 ["getNextOrder"]
      797 CALL                             R41 1 1
      798 SETTABLEKS                       R41 R40 K24 ["LayoutOrder"]
      800 CALL                             R38 2 1
      801 SETTABLEKS                       R38 R37 K115 ["ToggleCursorLock"]
      803 GETUPVAL                         R38 1
      804 GETTABLEKS                       R38 R38 K20 ["createElement"]
      806 GETUPVAL                         R39 10
      807 DUPTABLE                         R40 K121 [{"leftText", "rightText", "LayoutOrder"}]
      808 LOADK                            R43 K44 ["VRControls"]
      809 LOADK                            R44 K132 ["SwitchControllersLabel"]
      810 NAMECALL                         R41 R1 K46 ["getText"]
      812 CALL                             R41 3 1
      813 SETTABLEKS                       R41 R40 K119 ["leftText"]
      815 LOADK                            R43 K44 ["VRControls"]
      816 LOADK                            R44 K133 ["ShiftLeftRightLabel"]
      817 NAMECALL                         R41 R1 K46 ["getText"]
      819 CALL                             R41 3 1
      820 SETTABLEKS                       R41 R40 K120 ["rightText"]
      822 GETUPVAL                         R41 6
      823 NAMECALL                         R41 R41 K28 ["getNextOrder"]
      825 CALL                             R41 1 1
      826 SETTABLEKS                       R41 R40 K24 ["LayoutOrder"]
      828 CALL                             R38 2 1
      829 SETTABLEKS                       R38 R37 K116 ["SwitchControllers"]
      831 GETUPVAL                         R38 1
      832 GETTABLEKS                       R38 R38 K20 ["createElement"]
      834 LOADK                            R39 K43 ["TextLabel"]
      835 NEWTABLE                         R40 4 0
      837 GETUPVAL                         R41 1
      838 GETTABLEKS                       R41 R41 K22 ["Tag"]
      840 LOADK                            R42 K27 ["CX-Invisible"]
      841 SETTABLE                         R42 R40 R41
      842 LOADK                            R43 K44 ["VRControls"]
      843 LOADK                            R44 K134 ["MouseInteractionHelpLabel1"]
      844 NAMECALL                         R41 R1 K46 ["getText"]
      846 CALL                             R41 3 1
      847 SETTABLEKS                       R41 R40 K47 ["Text"]
      849 GETUPVAL                         R41 6
      850 NAMECALL                         R41 R41 K28 ["getNextOrder"]
      852 CALL                             R41 1 1
      853 SETTABLEKS                       R41 R40 K24 ["LayoutOrder"]
      855 CALL                             R38 2 1
      856 SETTABLEKS                       R38 R37 K117 ["MouseMapping1"]
      858 CALL                             R34 3 1
      859 SETTABLEKS                       R34 R33 K32 ["Tooltip"]
      861 CALL                             R30 3 1
      862 SETTABLEKS                       R30 R29 K25 ["InnerContainer"]
      864 CALL                             R26 3 -1
      865 RETURN                           R26 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["ControlsEmulator"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Framework"]
       13 CALL                             R1 1 1
       14 GETTABLEKS                       R2 R1 K8 ["ContextServices"]
       16 GETTABLEKS                       R2 R2 K9 ["Localization"]
       18 GETIMPORT                        R3 K5 [require]
       20 GETTABLEKS                       R4 R0 K6 ["Packages"]
       22 GETTABLEKS                       R4 R4 K10 ["React"]
       24 CALL                             R3 1 1
       25 GETIMPORT                        R4 K5 [require]
       27 GETTABLEKS                       R5 R0 K11 ["Src"]
       29 GETTABLEKS                       R5 R5 K12 ["Util"]
       31 GETTABLEKS                       R5 R5 K13 ["Constants"]
       33 CALL                             R4 1 1
       34 GETIMPORT                        R5 K5 [require]
       36 GETTABLEKS                       R6 R0 K11 ["Src"]
       38 GETTABLEKS                       R6 R6 K12 ["Util"]
       40 GETTABLEKS                       R6 R6 K14 ["MockableProxyPluginComponents"]
       42 CALL                             R5 1 1
       43 GETTABLEKS                       R5 R5 K15 ["StudioDeviceEmulator"]
       45 GETIMPORT                        R6 K5 [require]
       47 GETTABLEKS                       R7 R0 K11 ["Src"]
       49 GETTABLEKS                       R7 R7 K12 ["Util"]
       51 GETTABLEKS                       R7 R7 K16 ["MappingsContext"]
       53 CALL                             R6 1 1
       54 GETIMPORT                        R7 K5 [require]
       56 GETTABLEKS                       R8 R0 K11 ["Src"]
       58 GETTABLEKS                       R8 R8 K12 ["Util"]
       60 GETTABLEKS                       R8 R8 K17 ["MappingsActionsContext"]
       62 CALL                             R7 1 1
       63 GETTABLEKS                       R8 R1 K18 ["Styling"]
       65 GETTABLEKS                       R8 R8 K19 ["joinTags"]
       67 GETTABLEKS                       R9 R1 K20 ["UI"]
       69 GETTABLEKS                       R9 R9 K21 ["Checkbox"]
       71 GETTABLEKS                       R10 R1 K20 ["UI"]
       73 GETTABLEKS                       R10 R10 K22 ["Slider"]
       75 GETTABLEKS                       R11 R1 K12 ["Util"]
       77 GETTABLEKS                       R11 R11 K23 ["LayoutOrderIterator"]
       79 GETTABLEKS                       R12 R11 K24 ["new"]
       81 CALL                             R12 0 1
       82 GETTABLEKS                       R13 R4 K25 ["HAND_TRACKED_DEVICES"]
       84 DUPCLOSURE                       R14 K26 [PROTO_0]
       85 CAPTURE                          VAL R3
       86 CAPTURE                          VAL R12
       87 DUPCLOSURE                       R15 K27 [PROTO_17]
       88 CAPTURE                          VAL R2
       89 CAPTURE                          VAL R3
       90 CAPTURE                          VAL R6
       91 CAPTURE                          VAL R7
       92 CAPTURE                          VAL R13
       93 CAPTURE                          VAL R8
       94 CAPTURE                          VAL R12
       95 CAPTURE                          VAL R9
       96 CAPTURE                          VAL R5
       97 CAPTURE                          VAL R10
       98 CAPTURE                          VAL R14
       99 GETTABLEKS                       R16 R3 K28 ["memo"]
      101 MOVE                             R17 R15
      102 CALL                             R16 1 -1
      103 RETURN                           R16 -1
