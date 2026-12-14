PROTO_0:
        0 NEWTABLE                         R3 1 0
        2 JUMPIFEQKNIL                     R2 ; [+3]
        4 MOVE                             R4 R2
        5 JUMP                             ; [+3]
        6 GETUPVAL                         R4 0
        7 GETTABLEKS                       R4 R4 K0 ["None"]
        9 SETTABLE                         R4 R3 R1
       10 LOADB                            R4 0
       11 JUMPIFNOTEQKS                    R1 K1 ["Extrapolate"] ; [+2]
       13 NOT                              R4 R2
       14 JUMPIFNOT                        R4 ; [+18]
       15 GETTABLEKS                       R6 R0 K2 ["Weight"]
       17 FASTCALL1                        TYPEOF R6 ; [+2]
       18 GETIMPORT                        R5 K4 [typeof]
       20 CALL                             R5 1 1
       21 JUMPIFNOTEQKS                    R5 K5 ["number"] ; [+11]
       23 GETTABLEKS                       R6 R0 K2 ["Weight"]
       25 LOADN                            R7 0
       26 LOADN                            R8 1
       27 FASTCALL                         MATH_CLAMP ; [+2]
       28 GETIMPORT                        R5 K8 [math.clamp]
       30 CALL                             R5 3 1
       31 SETTABLEKS                       R5 R3 K2 ["Weight"]
       33 RETURN                           R3 1

PROTO_1:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["OnChanged"]
        3 JUMPIFNOTEQKNIL                  R2 ; [+2]
        5 RETURN                           R0 0
        6 GETUPVAL                         R2 1
        7 GETUPVAL                         R3 0
        8 GETTABLEKS                       R3 R3 K1 ["Input"]
       10 GETTABLEKS                       R3 R3 K2 ["Value"]
       12 MOVE                             R4 R0
       13 MOVE                             R5 R1
       14 CALL                             R2 3 1
       15 GETUPVAL                         R3 0
       16 GETTABLEKS                       R3 R3 K0 ["OnChanged"]
       18 GETUPVAL                         R4 2
       19 GETTABLEKS                       R4 R4 K3 ["join"]
       21 GETUPVAL                         R5 0
       22 GETTABLEKS                       R5 R5 K1 ["Input"]
       24 GETTABLEKS                       R5 R5 K2 ["Value"]
       26 MOVE                             R6 R2
       27 CALL                             R4 2 -1
       28 CALL                             R3 -1 0
       29 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["CompositorNodeUtils"]
        3 GETTABLEKS                       R1 R1 K1 ["createPropertyHelpers"]
        5 MOVE                             R2 R0
        6 CALL                             R1 1 1
        7 GETTABLEKS                       R2 R0 K2 ["Input"]
        9 GETTABLEKS                       R2 R2 K3 ["Value"]
       11 GETTABLEKS                       R2 R2 K4 ["Weight"]
       13 GETUPVAL                         R3 1
       14 GETTABLEKS                       R3 R3 K5 ["useCallback"]
       16 NEWCLOSURE                       R4 P0
       17 CAPTURE                          VAL R0
       18 CAPTURE                          UPVAL U2
       19 CAPTURE                          UPVAL U3
       20 NEWTABLE                         R5 0 2
       22 GETTABLEKS                       R6 R0 K6 ["OnChanged"]
       24 GETTABLEKS                       R7 R0 K2 ["Input"]
       26 SETLIST                          R5 R6 2 [1]
       28 CALL                             R3 2 1
       29 GETUPVAL                         R4 1
       30 GETTABLEKS                       R4 R4 K7 ["createElement"]
       32 GETUPVAL                         R5 4
       33 GETTABLEKS                       R5 R5 K8 ["View"]
       35 DUPTABLE                         R6 K12 [{["tag"] = "col gap-none size-full-700 auto-y", ["LayoutOrder"]}]
       36 GETTABLEKS                       R7 R0 K11 ["LayoutOrder"]
       38 SETTABLEKS                       R7 R6 K11 ["LayoutOrder"]
       40 DUPTABLE                         R7 K16 [{"Header", "Weight", "BlendMode", "Extrapolate"}]
       41 GETUPVAL                         R8 1
       42 GETTABLEKS                       R8 R8 K7 ["createElement"]
       44 GETUPVAL                         R9 4
       45 GETTABLEKS                       R9 R9 K8 ["View"]
       47 DUPTABLE                         R10 K18 [{["tag"] = "row flex-x-between align-y-center gap-small size-full-700 auto-y padding-x-small", ["LayoutOrder"]}]
       48 GETTABLEKS                       R11 R1 K19 ["nextOrder"]
       50 CALL                             R11 0 1
       51 SETTABLEKS                       R11 R10 K11 ["LayoutOrder"]
       53 DUPTABLE                         R11 K22 [{"Label", "PinChildren"}]
       54 GETUPVAL                         R12 1
       55 GETTABLEKS                       R12 R12 K7 ["createElement"]
       57 GETUPVAL                         R13 5
       58 DUPTABLE                         R14 K28 [{"Name", "Label", "Weight", "OnDelete", "OnRename", "IsHovered", "HasDuplicateName"}]
       59 GETTABLEKS                       R15 R0 K2 ["Input"]
       61 GETTABLEKS                       R15 R15 K23 ["Name"]
       63 SETTABLEKS                       R15 R14 K23 ["Name"]
       65 GETTABLEKS                       R15 R0 K2 ["Input"]
       67 GETTABLEKS                       R15 R15 K29 ["ConnectedNodeName"]
       69 SETTABLEKS                       R15 R14 K20 ["Label"]
       71 GETTABLEKS                       R15 R0 K2 ["Input"]
       73 GETTABLEKS                       R15 R15 K4 ["Weight"]
       75 SETTABLEKS                       R15 R14 K4 ["Weight"]
       77 GETTABLEKS                       R15 R0 K24 ["OnDelete"]
       79 SETTABLEKS                       R15 R14 K24 ["OnDelete"]
       81 GETTABLEKS                       R15 R0 K25 ["OnRename"]
       83 SETTABLEKS                       R15 R14 K25 ["OnRename"]
       85 GETTABLEKS                       R15 R0 K26 ["IsHovered"]
       87 SETTABLEKS                       R15 R14 K26 ["IsHovered"]
       89 GETTABLEKS                       R15 R0 K27 ["HasDuplicateName"]
       91 SETTABLEKS                       R15 R14 K27 ["HasDuplicateName"]
       93 CALL                             R12 2 1
       94 SETTABLEKS                       R12 R11 K20 ["Label"]
       96 GETUPVAL                         R12 1
       97 GETTABLEKS                       R12 R12 K7 ["createElement"]
       99 LOADK                            R13 K30 ["Folder"]
      100 NEWTABLE                         R14 0 0
      102 DUPTABLE                         R15 K32 [{"RenderedPinInput"}]
      103 GETUPVAL                         R16 1
      104 GETTABLEKS                       R16 R16 K7 ["createElement"]
      106 GETUPVAL                         R17 0
      107 GETTABLEKS                       R17 R17 K33 ["RenderedCompositorPin"]
      109 DUPTABLE                         R18 K42 [{["Position"], ["pinSide"] = "Input", ["pinDataType"], ["pinNodeId"], ["pinName"], ["pinInputId"], ["pinValue"], ["selected"]}]
      110 GETIMPORT                        R19 K45 [UDim2.fromOffset]
      112 LOADN                            R20 -21
      113 LOADN                            R21 14
      114 CALL                             R19 2 1
      115 SETTABLEKS                       R19 R18 K34 ["Position"]
      117 GETUPVAL                         R19 0
      118 GETTABLEKS                       R19 R19 K46 ["DEFAULT_PIN_DATA_TYPE"]
      120 SETTABLEKS                       R19 R18 K36 ["pinDataType"]
      122 GETTABLEKS                       R19 R0 K47 ["NodeId"]
      124 SETTABLEKS                       R19 R18 K37 ["pinNodeId"]
      126 GETTABLEKS                       R19 R0 K2 ["Input"]
      128 GETTABLEKS                       R19 R19 K23 ["Name"]
      130 SETTABLEKS                       R19 R18 K38 ["pinName"]
      132 GETTABLEKS                       R19 R0 K2 ["Input"]
      134 GETTABLEKS                       R19 R19 K48 ["InputId"]
      136 SETTABLEKS                       R19 R18 K39 ["pinInputId"]
      138 GETTABLEKS                       R19 R0 K2 ["Input"]
      140 GETTABLEKS                       R19 R19 K3 ["Value"]
      142 SETTABLEKS                       R19 R18 K40 ["pinValue"]
      144 GETTABLEKS                       R19 R0 K49 ["IsSelected"]
      146 SETTABLEKS                       R19 R18 K41 ["selected"]
      148 CALL                             R16 2 1
      149 SETTABLEKS                       R16 R15 K31 ["RenderedPinInput"]
      151 CALL                             R12 3 1
      152 SETTABLEKS                       R12 R11 K21 ["PinChildren"]
      154 CALL                             R8 3 1
      155 SETTABLEKS                       R8 R7 K13 ["Header"]
      157 GETTABLEKS                       R8 R1 K50 ["nextProperty"]
      159 DUPTABLE                         R9 K55 [{["Name"] = "Weight", ["Label"] = "Weight", ["Type"] = "Number", ["Value"], ["OnChanged"], ["PinDynamicIndex"], ["ExtraProps"]}]
      160 GETTABLEKS                       R11 R0 K2 ["Input"]
      162 GETTABLEKS                       R11 R11 K3 ["Value"]
      164 GETTABLEKS                       R11 R11 K15 ["Extrapolate"]
      166 JUMPIF                           R11 ; [+16]
      167 FASTCALL1                        TYPEOF R2 ; [+3]
      168 MOVE                             R12 R2
      169 GETIMPORT                        R11 K57 [typeof]
      171 CALL                             R11 1 1
      172 JUMPIFNOTEQKS                    R11 K58 ["number"] ; [+10]
      174 LOADN                            R12 0
      175 LOADN                            R13 1
      176 FASTCALL3                        MATH_CLAMP R2 R12 R13
      178 MOVE                             R11 R2
      179 GETIMPORT                        R10 K61 [math.clamp]
      181 CALL                             R10 3 1
      182 JUMP                             ; [+1]
      183 MOVE                             R10 R2
      184 SETTABLEKS                       R10 R9 K3 ["Value"]
      186 SETTABLEKS                       R3 R9 K6 ["OnChanged"]
      188 GETTABLEKS                       R10 R0 K2 ["Input"]
      190 GETTABLEKS                       R10 R10 K62 ["PinIndex"]
      192 SETTABLEKS                       R10 R9 K53 ["PinDynamicIndex"]
      194 GETTABLEKS                       R11 R0 K2 ["Input"]
      196 GETTABLEKS                       R11 R11 K3 ["Value"]
      198 GETTABLEKS                       R11 R11 K15 ["Extrapolate"]
      200 JUMPIFNOT                        R11 ; [+2]
      201 LOADNIL                          R10
      202 JUMP                             ; [+1]
      203 DUPTABLE                         R10 K69 [{["Minimum"] = 0, ["Maximum"] = 1, ["ClampOverride"] = True}]
      204 SETTABLEKS                       R10 R9 K54 ["ExtraProps"]
      206 CALL                             R8 1 1
      207 SETTABLEKS                       R8 R7 K4 ["Weight"]
      209 GETTABLEKS                       R8 R1 K50 ["nextProperty"]
      211 DUPTABLE                         R9 K72 [{["Name"] = "BlendMode", ["Label"] = "Blend Mode", ["Type"] = "Enum.AnimationNodeBlendMode", ["Value"], ["OnChanged"], ["PinDynamicIndex"]}]
      212 GETTABLEKS                       R10 R0 K2 ["Input"]
      214 GETTABLEKS                       R10 R10 K3 ["Value"]
      216 GETTABLEKS                       R10 R10 K14 ["BlendMode"]
      218 SETTABLEKS                       R10 R9 K3 ["Value"]
      220 SETTABLEKS                       R3 R9 K6 ["OnChanged"]
      222 GETTABLEKS                       R10 R0 K2 ["Input"]
      224 GETTABLEKS                       R10 R10 K62 ["PinIndex"]
      226 SETTABLEKS                       R10 R9 K53 ["PinDynamicIndex"]
      228 CALL                             R8 1 1
      229 SETTABLEKS                       R8 R7 K14 ["BlendMode"]
      231 GETTABLEKS                       R8 R1 K50 ["nextProperty"]
      233 DUPTABLE                         R9 K74 [{["Name"] = "Extrapolate", ["Label"] = "Extrapolate", ["Type"] = "Boolean", ["Value"], ["OnChanged"], ["PinDynamicIndex"]}]
      234 GETTABLEKS                       R10 R0 K2 ["Input"]
      236 GETTABLEKS                       R10 R10 K3 ["Value"]
      238 GETTABLEKS                       R10 R10 K15 ["Extrapolate"]
      240 SETTABLEKS                       R10 R9 K3 ["Value"]
      242 SETTABLEKS                       R3 R9 K6 ["OnChanged"]
      244 GETTABLEKS                       R10 R0 K2 ["Input"]
      246 GETTABLEKS                       R10 R10 K62 ["PinIndex"]
      248 SETTABLEKS                       R10 R9 K53 ["PinDynamicIndex"]
      250 CALL                             R8 1 1
      251 SETTABLEKS                       R8 R7 K15 ["Extrapolate"]
      253 CALL                             R4 3 1
      254 RETURN                           R4 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AnimationEditor"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Parent"]
       11 GETTABLEKS                       R2 R2 K7 ["Dash"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Parent"]
       18 GETTABLEKS                       R3 R3 K8 ["Foundation"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K9 ["Components"]
       25 GETTABLEKS                       R4 R4 K10 ["NodeView"]
       27 GETTABLEKS                       R4 R4 K11 ["CompositorNodeInput"]
       29 GETTABLEKS                       R4 R4 K12 ["InputLabelWeight"]
       31 CALL                             R3 1 1
       32 GETIMPORT                        R4 K5 [require]
       34 GETTABLEKS                       R5 R0 K9 ["Components"]
       36 GETTABLEKS                       R5 R5 K10 ["NodeView"]
       38 GETTABLEKS                       R5 R5 K11 ["CompositorNodeInput"]
       40 GETTABLEKS                       R5 R5 K13 ["InputPanelTypes"]
       42 CALL                             R4 1 1
       43 GETIMPORT                        R5 K5 [require]
       45 GETTABLEKS                       R6 R0 K6 ["Parent"]
       47 GETTABLEKS                       R6 R6 K14 ["NodeGraphing"]
       49 CALL                             R5 1 1
       50 GETIMPORT                        R6 K5 [require]
       52 GETTABLEKS                       R7 R0 K6 ["Parent"]
       54 GETTABLEKS                       R7 R7 K15 ["React"]
       56 CALL                             R6 1 1
       57 DUPCLOSURE                       R7 K16 [PROTO_0]
       58 CAPTURE                          VAL R1
       59 DUPCLOSURE                       R8 K17 [PROTO_2]
       60 CAPTURE                          VAL R5
       61 CAPTURE                          VAL R6
       62 CAPTURE                          VAL R7
       63 CAPTURE                          VAL R1
       64 CAPTURE                          VAL R2
       65 CAPTURE                          VAL R3
       66 RETURN                           R8 1
