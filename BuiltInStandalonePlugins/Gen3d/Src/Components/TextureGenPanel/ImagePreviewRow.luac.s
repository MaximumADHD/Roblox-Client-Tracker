PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["onSelect"]
        3 GETUPVAL                         R1 1
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R1 0
        1 LOADB                            R2 1
        2 GETUPVAL                         R3 1
        3 GETTABLEKS                       R3 R3 K0 ["Enums"]
        5 GETTABLEKS                       R3 R3 K1 ["ControlState"]
        7 GETTABLEKS                       R3 R3 K2 ["Hover"]
        9 JUMPIFEQ                         R0 R3 ; [+12]
       11 GETUPVAL                         R3 1
       12 GETTABLEKS                       R3 R3 K0 ["Enums"]
       14 GETTABLEKS                       R3 R3 K1 ["ControlState"]
       16 GETTABLEKS                       R3 R3 K3 ["Pressed"]
       18 JUMPIFEQ                         R0 R3 ; [+2]
       20 LOADB                            R2 0 +1
       21 LOADB                            R2 1
       22 CALL                             R1 1 0
       23 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["Hooks"]
        3 GETTABLEKS                       R1 R1 K1 ["useTokens"]
        5 CALL                             R1 0 1
        6 GETUPVAL                         R2 1
        7 GETTABLEKS                       R2 R2 K2 ["useContext"]
        9 GETUPVAL                         R3 2
       10 GETTABLEKS                       R3 R3 K3 ["Context"]
       12 CALL                             R2 1 1
       13 GETUPVAL                         R3 1
       14 GETTABLEKS                       R3 R3 K4 ["useState"]
       16 LOADB                            R4 0
       17 CALL                             R3 1 2
       18 GETUPVAL                         R5 1
       19 GETTABLEKS                       R5 R5 K5 ["useRef"]
       21 LOADNIL                          R6
       22 CALL                             R5 1 1
       23 GETTABLEKS                       R6 R0 K6 ["slot"]
       25 GETTABLEKS                       R7 R0 K7 ["index"]
       27 LOADB                            R8 0
       28 GETTABLEKS                       R9 R6 K8 ["status"]
       30 JUMPIFNOTEQKS                    R9 K9 ["Ready"] ; [+7]
       32 GETTABLEKS                       R9 R6 K10 ["thumbnailContent"]
       34 JUMPIFNOTEQKNIL                  R9 ; [+2]
       36 LOADB                            R8 0 +1
       37 LOADB                            R8 1
       38 LOADB                            R9 1
       39 GETTABLEKS                       R10 R6 K8 ["status"]
       41 JUMPIFEQKS                       R10 K11 ["Failed"] ; [+7]
       43 GETTABLEKS                       R10 R6 K8 ["status"]
       45 JUMPIFEQKS                       R10 K12 ["Cancelled"] ; [+2]
       47 LOADB                            R9 0 +1
       48 LOADB                            R9 1
       49 GETUPVAL                         R10 1
       50 GETTABLEKS                       R10 R10 K13 ["createElement"]
       52 GETUPVAL                         R11 0
       53 GETTABLEKS                       R11 R11 K14 ["View"]
       55 DUPTABLE                         R12 K22 [{["ref"], ["LayoutOrder"], ["Size"], ["tag"] = "radius-medium bg-surface-200", ["stroke"], ["testId"]}]
       56 SETTABLEKS                       R5 R12 K15 ["ref"]
       58 SETTABLEKS                       R7 R12 K16 ["LayoutOrder"]
       60 GETIMPORT                        R13 K25 [UDim2.new]
       62 LOADK                            R14 K26 [0.3333333333333333]
       63 LOADN                            R15 -6
       64 LOADN                            R16 0
       65 LOADN                            R17 90
       66 CALL                             R13 4 1
       67 SETTABLEKS                       R13 R12 K17 ["Size"]
       69 GETTABLEKS                       R14 R0 K27 ["selected"]
       71 JUMPIFNOT                        R14 ; [+12]
       72 DUPTABLE                         R13 K31 [{["Color"], ["Thickness"] = 2}]
       73 GETTABLEKS                       R14 R1 K28 ["Color"]
       75 GETTABLEKS                       R14 R14 K32 ["Content"]
       77 GETTABLEKS                       R14 R14 K33 ["Emphasis"]
       79 GETTABLEKS                       R14 R14 K34 ["Color3"]
       81 SETTABLEKS                       R14 R13 K28 ["Color"]
       83 JUMP                             ; [+1]
       84 LOADNIL                          R13
       85 SETTABLEKS                       R13 R12 K20 ["stroke"]
       87 LOADK                            R13 K35 ["ImagePreviewSlot%*"]
       88 MOVE                             R15 R7
       89 NAMECALL                         R13 R13 K36 ["format"]
       91 CALL                             R13 2 1
       92 SETTABLEKS                       R13 R12 K21 ["testId"]
       94 DUPTABLE                         R13 K41 [{"Image", "HoverPreview", "Loading", "Error"}]
       95 JUMPIFNOT                        R8 ; [+27]
       96 GETUPVAL                         R14 1
       97 GETTABLEKS                       R14 R14 K13 ["createElement"]
       99 GETUPVAL                         R15 0
      100 GETTABLEKS                       R15 R15 K37 ["Image"]
      102 DUPTABLE                         R16 K46 [{["Image"], ["ScaleType"], ["tag"] = "size-full radius-medium", ["onActivated"], ["onStateChanged"]}]
      103 GETTABLEKS                       R17 R6 K10 ["thumbnailContent"]
      105 SETTABLEKS                       R17 R16 K37 ["Image"]
      107 GETIMPORT                        R17 K49 [Enum.ScaleType.Fit]
      109 SETTABLEKS                       R17 R16 K42 ["ScaleType"]
      111 NEWCLOSURE                       R17 P0
      112 CAPTURE                          VAL R0
      113 CAPTURE                          VAL R7
      114 SETTABLEKS                       R17 R16 K44 ["onActivated"]
      116 NEWCLOSURE                       R17 P1
      117 CAPTURE                          VAL R4
      118 CAPTURE                          UPVAL U0
      119 SETTABLEKS                       R17 R16 K45 ["onStateChanged"]
      121 CALL                             R14 2 1
      122 JUMP                             ; [+1]
      123 LOADNIL                          R14
      124 SETTABLEKS                       R14 R13 K37 ["Image"]
      126 JUMPIFNOT                        R8 ; [+84]
      127 JUMPIFNOT                        R3 ; [+83]
      128 GETUPVAL                         R14 1
      129 GETTABLEKS                       R14 R14 K13 ["createElement"]
      131 GETUPVAL                         R15 0
      132 GETTABLEKS                       R15 R15 K50 ["Popover"]
      134 GETTABLEKS                       R15 R15 K51 ["Root"]
      136 DUPTABLE                         R16 K54 [{["isOpen"] = True}]
      137 DUPTABLE                         R17 K56 [{"Anchor", "Content"}]
      138 GETUPVAL                         R18 1
      139 GETTABLEKS                       R18 R18 K13 ["createElement"]
      141 GETUPVAL                         R19 0
      142 GETTABLEKS                       R19 R19 K50 ["Popover"]
      144 GETTABLEKS                       R19 R19 K55 ["Anchor"]
      146 DUPTABLE                         R20 K58 [{"anchorRef"}]
      147 SETTABLEKS                       R5 R20 K57 ["anchorRef"]
      149 CALL                             R18 2 1
      150 SETTABLEKS                       R18 R17 K55 ["Anchor"]
      152 GETUPVAL                         R18 1
      153 GETTABLEKS                       R18 R18 K13 ["createElement"]
      155 GETUPVAL                         R19 0
      156 GETTABLEKS                       R19 R19 K50 ["Popover"]
      158 GETTABLEKS                       R19 R19 K32 ["Content"]
      160 DUPTABLE                         R20 K63 [{["side"], ["hasArrow"] = False, ["selectionGroup"] = False}]
      161 DUPTABLE                         R21 K67 [{["position"], ["offset"] = 16}]
      162 GETUPVAL                         R22 0
      163 GETTABLEKS                       R22 R22 K68 ["Enums"]
      165 GETTABLEKS                       R22 R22 K69 ["PopoverSide"]
      167 GETTABLEKS                       R22 R22 K70 ["Top"]
      169 SETTABLEKS                       R22 R21 K64 ["position"]
      171 SETTABLEKS                       R21 R20 K59 ["side"]
      173 DUPTABLE                         R21 K71 [{"Image"}]
      174 GETUPVAL                         R22 1
      175 GETTABLEKS                       R22 R22 K13 ["createElement"]
      177 GETUPVAL                         R23 0
      178 GETTABLEKS                       R23 R23 K37 ["Image"]
      180 DUPTABLE                         R24 K72 [{["Image"], ["ScaleType"], ["Size"], ["tag"] = "radius-medium bg-surface-200", ["testId"]}]
      181 GETTABLEKS                       R25 R6 K10 ["thumbnailContent"]
      183 SETTABLEKS                       R25 R24 K37 ["Image"]
      185 GETIMPORT                        R25 K49 [Enum.ScaleType.Fit]
      187 SETTABLEKS                       R25 R24 K42 ["ScaleType"]
      189 GETIMPORT                        R25 K74 [UDim2.fromOffset]
      191 LOADN                            R26 360
      192 LOADN                            R27 225
      193 CALL                             R25 2 1
      194 SETTABLEKS                       R25 R24 K17 ["Size"]
      196 LOADK                            R25 K75 ["ImagePreviewHover%*"]
      197 MOVE                             R27 R7
      198 NAMECALL                         R25 R25 K36 ["format"]
      200 CALL                             R25 2 1
      201 SETTABLEKS                       R25 R24 K21 ["testId"]
      203 CALL                             R22 2 1
      204 SETTABLEKS                       R22 R21 K37 ["Image"]
      206 CALL                             R18 3 1
      207 SETTABLEKS                       R18 R17 K32 ["Content"]
      209 CALL                             R14 3 1
      210 JUMP                             ; [+1]
      211 LOADNIL                          R14
      212 SETTABLEKS                       R14 R13 K38 ["HoverPreview"]
      214 JUMPIF                           R8 ; [+19]
      215 JUMPIF                           R9 ; [+18]
      216 GETUPVAL                         R14 1
      217 GETTABLEKS                       R14 R14 K13 ["createElement"]
      219 GETUPVAL                         R15 0
      220 GETTABLEKS                       R15 R15 K76 ["Skeleton"]
      222 DUPTABLE                         R16 K79 [{["tag"] = "size-full", ["radius"]}]
      223 GETUPVAL                         R17 0
      224 GETTABLEKS                       R17 R17 K68 ["Enums"]
      226 GETTABLEKS                       R17 R17 K80 ["Radius"]
      228 GETTABLEKS                       R17 R17 K81 ["Medium"]
      230 SETTABLEKS                       R17 R16 K78 ["radius"]
      232 CALL                             R14 2 1
      233 JUMP                             ; [+1]
      234 LOADNIL                          R14
      235 SETTABLEKS                       R14 R13 K39 ["Loading"]
      237 JUMPIFNOT                        R9 ; [+23]
      238 GETUPVAL                         R14 1
      239 GETTABLEKS                       R14 R14 K13 ["createElement"]
      241 GETUPVAL                         R15 0
      242 GETTABLEKS                       R15 R15 K82 ["Text"]
      244 DUPTABLE                         R16 K84 [{["Text"], ["tag"] = "size-full text-body-small text-wrap padding-small"}]
      245 GETTABLEKS                       R17 R6 K85 ["errorMessage"]
      247 JUMPIF                           R17 ; [+9]
      248 GETUPVAL                         R18 3
      249 JUMPIFNOT                        R18 ; [+6]
      250 LOADK                            R19 K86 ["Gen3d"]
      251 LOADK                            R20 K87 ["ImageUnavailable"]
      252 NAMECALL                         R17 R2 K88 ["getText"]
      254 CALL                             R17 3 1
      255 JUMP                             ; [+1]
      256 LOADK                            R17 K89 ["Image unavailable"]
      257 SETTABLEKS                       R17 R16 K82 ["Text"]
      259 CALL                             R14 2 1
      260 JUMP                             ; [+1]
      261 LOADNIL                          R14
      262 SETTABLEKS                       R14 R13 K40 ["Error"]
      264 CALL                             R10 3 -1
      265 RETURN                           R10 -1

PROTO_3:
        0 DUPTABLE                         R1 K1 [{"Layout"}]
        1 GETUPVAL                         R2 0
        2 GETTABLEKS                       R2 R2 K2 ["createElement"]
        4 LOADK                            R3 K3 ["UIListLayout"]
        5 DUPTABLE                         R4 K7 [{"FillDirection", "SortOrder", "Padding"}]
        6 GETIMPORT                        R5 K10 [Enum.FillDirection.Horizontal]
        8 SETTABLEKS                       R5 R4 K4 ["FillDirection"]
       10 GETIMPORT                        R5 K12 [Enum.SortOrder.LayoutOrder]
       12 SETTABLEKS                       R5 R4 K5 ["SortOrder"]
       14 GETIMPORT                        R5 K15 [UDim.new]
       16 LOADN                            R6 0
       17 LOADN                            R7 8
       18 CALL                             R5 2 1
       19 SETTABLEKS                       R5 R4 K6 ["Padding"]
       21 CALL                             R2 2 1
       22 SETTABLEKS                       R2 R1 K0 ["Layout"]
       24 LOADN                            R4 1
       25 LOADN                            R2 3
       26 LOADN                            R3 1
       27 FORNPREP                         R2
       28 LOADK                            R5 K16 ["Slot_%*"]
       29 MOVE                             R7 R4
       30 NAMECALL                         R5 R5 K17 ["format"]
       32 CALL                             R5 2 1
       33 GETUPVAL                         R6 0
       34 GETTABLEKS                       R6 R6 K2 ["createElement"]
       36 GETUPVAL                         R7 1
       37 DUPTABLE                         R8 K22 [{"slot", "index", "selected", "onSelect"}]
       38 GETTABLEKS                       R10 R0 K23 ["slots"]
       40 GETTABLE                         R9 R10 R4
       41 JUMPIF                           R9 ; [+1]
       42 DUPTABLE                         R9 K26 [{["status"] = "Pending"}]
       43 SETTABLEKS                       R9 R8 K18 ["slot"]
       45 SETTABLEKS                       R4 R8 K19 ["index"]
       47 GETTABLEKS                       R10 R0 K27 ["selectedIndex"]
       49 JUMPIFEQ                         R10 R4 ; [+2]
       51 LOADB                            R9 0 +1
       52 LOADB                            R9 1
       53 SETTABLEKS                       R9 R8 K20 ["selected"]
       55 GETTABLEKS                       R9 R0 K21 ["onSelect"]
       57 SETTABLEKS                       R9 R8 K21 ["onSelect"]
       59 CALL                             R6 2 1
       60 SETTABLE                         R6 R1 R5
       61 FORNLOOP                         R2
       62 GETUPVAL                         R2 0
       63 GETTABLEKS                       R2 R2 K2 ["createElement"]
       65 LOADK                            R3 K28 ["Frame"]
       66 DUPTABLE                         R4 K36 [{["Size"], ["BackgroundTransparency"] = 1, ["BorderSizePixel"] = 0, ["ClipsDescendants"] = False}]
       67 GETIMPORT                        R5 K38 [UDim2.new]
       69 LOADN                            R6 1
       70 LOADN                            R7 0
       71 LOADN                            R8 0
       72 LOADN                            R9 90
       73 CALL                             R5 4 1
       74 SETTABLEKS                       R5 R4 K29 ["Size"]
       76 MOVE                             R5 R1
       77 CALL                             R2 3 -1
       78 RETURN                           R2 -1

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
       18 GETTABLEKS                       R3 R3 K8 ["Foundation"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Packages"]
       25 GETTABLEKS                       R4 R4 K9 ["StudioFoundation"]
       27 CALL                             R3 1 1
       28 GETTABLEKS                       R3 R3 K10 ["Contexts"]
       30 GETTABLEKS                       R3 R3 K11 ["Localization"]
       32 GETIMPORT                        R4 K5 [require]
       34 GETTABLEKS                       R5 R0 K12 ["Bin"]
       36 GETTABLEKS                       R5 R5 K13 ["Common"]
       38 GETTABLEKS                       R5 R5 K14 ["defineLuaFlags"]
       40 CALL                             R4 1 1
       41 GETTABLEKS                       R5 R4 K15 ["getFFlagGen3dMeshGen"]
       43 CALL                             R5 0 1
       44 DUPCLOSURE                       R6 K16 [PROTO_2]
       45 CAPTURE                          VAL R2
       46 CAPTURE                          VAL R1
       47 CAPTURE                          VAL R3
       48 CAPTURE                          VAL R5
       49 DUPCLOSURE                       R7 K17 [PROTO_3]
       50 CAPTURE                          VAL R1
       51 CAPTURE                          VAL R6
       52 RETURN                           R7 1
