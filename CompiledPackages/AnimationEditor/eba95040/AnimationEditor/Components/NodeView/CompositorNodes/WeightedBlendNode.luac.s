PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["observeNodePropsById"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["GraphPayload"]
        6 GETTABLEKS                       R1 R1 K2 ["id"]
        8 CALL                             R0 1 -1
        9 RETURN                           R0 -1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["getFFlagAnimGraphUI_ValueNodeDebugOutputs"]
        3 CALL                             R0 0 1
        4 JUMPIFNOT                        R0 ; [+7]
        5 GETUPVAL                         R2 1
        6 GETTABLEKS                       R2 R2 K3 ["PropertyLookup"]
        8 GETTABLEKS                       R1 R2 K2 ["Weight"]
       10 ORK                              R0 R1 K1 [1]
       11 RETURN                           R0 1
       12 GETUPVAL                         R0 2
       13 GETTABLEKS                       R0 R0 K4 ["isPropertyParameterized"]
       15 GETUPVAL                         R1 3
       16 LOADK                            R2 K2 ["Weight"]
       17 CALL                             R0 2 2
       18 LOADNIL                          R2
       19 JUMPIFNOT                        R1 ; [+26]
       20 GETUPVAL                         R3 4
       21 JUMPIFNOT                        R3 ; [+20]
       22 GETUPVAL                         R3 5
       23 GETTABLEKS                       R3 R3 K5 ["getNodeOverride"]
       25 GETUPVAL                         R4 6
       26 GETTABLEKS                       R4 R4 K6 ["nodeOverrides"]
       28 GETUPVAL                         R5 1
       29 GETTABLEKS                       R5 R5 K7 ["GraphPayload"]
       31 GETTABLEKS                       R5 R5 K8 ["id"]
       33 LOADK                            R6 K2 ["Weight"]
       34 LOADK                            R7 K9 [""]
       35 CALL                             R3 4 1
       36 JUMPIFNOT                        R3 ; [+3]
       37 GETTABLEKS                       R2 R3 K10 ["value"]
       39 JUMP                             ; [+6]
       40 LOADNIL                          R2
       41 JUMP                             ; [+4]
       42 GETUPVAL                         R3 7
       43 GETTABLEKS                       R3 R3 K11 ["parameterOverrides"]
       45 GETTABLE                         R2 R3 R1
       46 MOVE                             R3 R2
       47 JUMPIF                           R3 ; [+7]
       48 GETUPVAL                         R4 1
       49 GETTABLEKS                       R4 R4 K3 ["PropertyLookup"]
       51 GETTABLEKS                       R3 R4 K2 ["Weight"]
       53 JUMPIF                           R3 ; [+1]
       54 LOADN                            R3 1
       55 RETURN                           R3 1

PROTO_2:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["isPropertyParameterized"]
        3 GETUPVAL                         R3 1
        4 LOADK                            R4 K1 ["Weight"]
        5 CALL                             R2 2 2
        6 JUMPIFNOT                        R2 ; [+26]
        7 JUMPIFNOT                        R3 ; [+25]
        8 GETUPVAL                         R4 2
        9 JUMPIFNOT                        R4 ; [+15]
       10 GETUPVAL                         R4 3
       11 GETTABLEKS                       R4 R4 K2 ["setNodeOverride"]
       13 GETUPVAL                         R5 4
       14 GETTABLEKS                       R5 R5 K3 ["GraphPayload"]
       16 GETTABLEKS                       R5 R5 K4 ["id"]
       18 LOADK                            R6 K1 ["Weight"]
       19 LOADK                            R7 K5 [""]
       20 GETTABLEKS                       R8 R1 K6 ["X"]
       22 MOVE                             R9 R3
       23 CALL                             R4 5 0
       24 RETURN                           R0 0
       25 GETUPVAL                         R4 5
       26 GETTABLEKS                       R4 R4 K7 ["setParameterOverrideValue"]
       28 MOVE                             R5 R3
       29 GETTABLEKS                       R6 R1 K6 ["X"]
       31 CALL                             R4 2 0
       32 RETURN                           R0 0
       33 GETUPVAL                         R4 4
       34 GETTABLEKS                       R4 R4 K8 ["OnPropertyChanged"]
       36 JUMPIFEQKNIL                     R4 ; [+8]
       38 GETUPVAL                         R4 4
       39 GETTABLEKS                       R4 R4 K8 ["OnPropertyChanged"]
       41 LOADK                            R5 K1 ["Weight"]
       42 GETTABLEKS                       R6 R1 K6 ["X"]
       44 CALL                             R4 2 0
       45 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["CompositorNodeUtils"]
        3 GETTABLEKS                       R1 R1 K1 ["createPropertyHelpers"]
        5 MOVE                             R2 R0
        6 CALL                             R1 1 1
        7 GETUPVAL                         R2 1
        8 GETTABLEKS                       R2 R2 K2 ["useContext"]
       10 GETUPVAL                         R3 0
       11 GETTABLEKS                       R3 R3 K3 ["ParameterOverrideContext"]
       13 GETTABLEKS                       R3 R3 K4 ["Context"]
       15 CALL                             R2 1 1
       16 GETUPVAL                         R3 1
       17 GETTABLEKS                       R3 R3 K2 ["useContext"]
       19 GETUPVAL                         R4 2
       20 GETTABLEKS                       R4 R4 K4 ["Context"]
       22 CALL                             R3 1 1
       23 GETUPVAL                         R4 1
       24 GETTABLEKS                       R4 R4 K2 ["useContext"]
       26 GETUPVAL                         R5 0
       27 GETTABLEKS                       R5 R5 K5 ["GraphContext"]
       29 GETTABLEKS                       R5 R5 K4 ["Context"]
       31 CALL                             R4 1 1
       32 GETUPVAL                         R5 3
       33 CALL                             R5 0 1
       34 GETUPVAL                         R6 1
       35 GETTABLEKS                       R6 R6 K6 ["useMemo"]
       37 NEWCLOSURE                       R7 P0
       38 CAPTURE                          VAL R4
       39 CAPTURE                          VAL R0
       40 NEWTABLE                         R8 0 2
       42 GETTABLEKS                       R9 R4 K7 ["observeNodePropsById"]
       44 GETTABLEKS                       R10 R0 K8 ["GraphPayload"]
       46 GETTABLEKS                       R10 R10 K9 ["id"]
       48 SETLIST                          R8 R9 2 [1]
       50 CALL                             R6 2 1
       51 GETUPVAL                         R7 4
       52 GETTABLEKS                       R7 R7 K10 ["useSignalState"]
       54 MOVE                             R8 R6
       55 CALL                             R7 1 1
       56 GETUPVAL                         R8 1
       57 GETTABLEKS                       R8 R8 K6 ["useMemo"]
       59 NEWCLOSURE                       R9 P1
       60 CAPTURE                          UPVAL U0
       61 CAPTURE                          VAL R0
       62 CAPTURE                          UPVAL U5
       63 CAPTURE                          VAL R7
       64 CAPTURE                          VAL R5
       65 CAPTURE                          UPVAL U2
       66 CAPTURE                          VAL R3
       67 CAPTURE                          VAL R2
       68 NEWTABLE                         R10 0 6
       70 MOVE                             R11 R7
       71 MOVE                             R12 R5
       72 GETTABLEKS                       R13 R0 K8 ["GraphPayload"]
       74 GETTABLEKS                       R13 R13 K9 ["id"]
       76 GETTABLEKS                       R14 R2 K11 ["parameterOverrides"]
       78 GETTABLEKS                       R15 R3 K12 ["nodeOverrides"]
       80 GETTABLEKS                       R17 R0 K14 ["PropertyLookup"]
       82 GETTABLEKS                       R16 R17 K13 ["Weight"]
       84 SETLIST                          R10 R11 6 [1]
       86 CALL                             R8 2 1
       87 GETUPVAL                         R9 1
       88 GETTABLEKS                       R9 R9 K15 ["useCallback"]
       90 NEWCLOSURE                       R10 P2
       91 CAPTURE                          UPVAL U5
       92 CAPTURE                          VAL R7
       93 CAPTURE                          VAL R5
       94 CAPTURE                          VAL R3
       95 CAPTURE                          VAL R0
       96 CAPTURE                          VAL R2
       97 NEWTABLE                         R11 0 7
       99 MOVE                             R12 R7
      100 MOVE                             R13 R5
      101 GETTABLEKS                       R14 R0 K8 ["GraphPayload"]
      103 GETTABLEKS                       R14 R14 K9 ["id"]
      105 GETTABLEKS                       R15 R0 K16 ["OnPropertyChanged"]
      107 GETTABLEKS                       R16 R0 K14 ["PropertyLookup"]
      109 GETTABLEKS                       R17 R2 K17 ["setParameterOverrideValue"]
      111 GETTABLEKS                       R18 R3 K18 ["setNodeOverride"]
      113 SETLIST                          R11 R12 7 [1]
      115 CALL                             R9 2 1
      116 GETTABLEKS                       R11 R0 K8 ["GraphPayload"]
      118 GETTABLEKS                       R11 R11 K19 ["inputPinToConnectionMap"]
      120 GETTABLEKS                       R10 R11 K13 ["Weight"]
      122 GETUPVAL                         R12 0
      123 GETTABLEKS                       R12 R12 K20 ["getFFlagAnimGraphUI_ValueNodeDebugOutputs"]
      125 CALL                             R12 0 1
      126 NOT                              R11 R12
      127 JUMPIFNOT                        R11 ; [+9]
      128 LOADB                            R11 0
      129 JUMPIFEQKNIL                     R10 ; [+7]
      131 GETTABLEKS                       R12 R10 K21 ["isValueNodeConnection"]
      133 JUMPIFEQKB                       R12 TRUE ; [+2]
      135 LOADB                            R11 0 +1
      136 LOADB                            R11 1
      137 JUMPIFNOT                        R11 ; [+2]
      138 LOADNIL                          R12
      139 JUMP                             ; [+1]
      140 MOVE                             R12 R8
      141 LOADNIL                          R13
      142 LOADNIL                          R14
      143 GETUPVAL                         R15 6
      144 CALL                             R15 0 1
      145 JUMPIFNOT                        R15 ; [+59]
      146 GETUPVAL                         R15 7
      147 GETTABLEKS                       R15 R15 K22 ["ReplacesBase"]
      149 JUMPIFNOT                        R15 ; [+21]
      150 DUPTABLE                         R15 K25 [{"Input", "ExtraProps"}]
      151 DUPTABLE                         R16 K27 [{"Name", "Weight"}]
      152 GETUPVAL                         R17 7
      153 GETTABLEKS                       R17 R17 K28 ["BaseInput"]
      155 SETTABLEKS                       R17 R16 K26 ["Name"]
      157 JUMPIFEQKNIL                     R12 ; [+3]
      159 SUBRK                            R17 K29 [1] R12
      160 JUMP                             ; [+1]
      161 LOADNIL                          R17
      162 SETTABLEKS                       R17 R16 K13 ["Weight"]
      164 SETTABLEKS                       R16 R15 K23 ["Input"]
      166 DUPTABLE                         R16 K32 [{["ClampWeight"] = True}]
      167 SETTABLEKS                       R16 R15 K24 ["ExtraProps"]
      169 MOVE                             R13 R15
      170 JUMP                             ; [+13]
      171 DUPTABLE                         R15 K25 [{"Input", "ExtraProps"}]
      172 DUPTABLE                         R16 K33 [{"Name"}]
      173 GETUPVAL                         R17 7
      174 GETTABLEKS                       R17 R17 K28 ["BaseInput"]
      176 SETTABLEKS                       R17 R16 K26 ["Name"]
      178 SETTABLEKS                       R16 R15 K23 ["Input"]
      180 DUPTABLE                         R16 K35 [{["HideWeight"] = True}]
      181 SETTABLEKS                       R16 R15 K24 ["ExtraProps"]
      183 MOVE                             R13 R15
      184 DUPTABLE                         R15 K25 [{"Input", "ExtraProps"}]
      185 DUPTABLE                         R16 K27 [{"Name", "Weight"}]
      186 GETUPVAL                         R17 7
      187 GETTABLEKS                       R17 R17 K36 ["WeightedInput"]
      189 SETTABLEKS                       R17 R16 K26 ["Name"]
      191 SETTABLEKS                       R12 R16 K13 ["Weight"]
      193 SETTABLEKS                       R16 R15 K23 ["Input"]
      195 DUPTABLE                         R16 K37 [{"ClampWeight"}]
      196 GETUPVAL                         R17 7
      197 GETTABLEKS                       R17 R17 K22 ["ReplacesBase"]
      199 SETTABLEKS                       R17 R16 K30 ["ClampWeight"]
      201 SETTABLEKS                       R16 R15 K24 ["ExtraProps"]
      203 MOVE                             R14 R15
      204 JUMP                             ; [+38]
      205 DUPTABLE                         R15 K38 [{"Input"}]
      206 DUPTABLE                         R16 K27 [{"Name", "Weight"}]
      207 GETUPVAL                         R17 7
      208 GETTABLEKS                       R17 R17 K28 ["BaseInput"]
      210 SETTABLEKS                       R17 R16 K26 ["Name"]
      212 GETUPVAL                         R18 7
      213 GETTABLEKS                       R18 R18 K39 ["LegacyInputWeights"]
      215 JUMPIFNOT                        R18 ; [+2]
      216 SUBRK                            R17 K29 [1] R8
      217 JUMP                             ; [+1]
      218 LOADNIL                          R17
      219 SETTABLEKS                       R17 R16 K13 ["Weight"]
      221 SETTABLEKS                       R16 R15 K23 ["Input"]
      223 MOVE                             R13 R15
      224 DUPTABLE                         R15 K38 [{"Input"}]
      225 DUPTABLE                         R16 K27 [{"Name", "Weight"}]
      226 GETUPVAL                         R17 7
      227 GETTABLEKS                       R17 R17 K36 ["WeightedInput"]
      229 SETTABLEKS                       R17 R16 K26 ["Name"]
      231 GETUPVAL                         R18 7
      232 GETTABLEKS                       R18 R18 K39 ["LegacyInputWeights"]
      234 JUMPIFNOT                        R18 ; [+2]
      235 MOVE                             R17 R8
      236 JUMP                             ; [+1]
      237 LOADNIL                          R17
      238 SETTABLEKS                       R17 R16 K13 ["Weight"]
      240 SETTABLEKS                       R16 R15 K23 ["Input"]
      242 MOVE                             R14 R15
      243 NEWTABLE                         R15 4 0
      245 GETTABLEKS                       R16 R1 K40 ["nextProperty"]
      247 DUPTABLE                         R17 K45 [{["Name"] = "Weight", ["Type"] = "Number", ["Value"], ["DefaultValue"] = 1}]
      248 GETTABLEKS                       R19 R0 K14 ["PropertyLookup"]
      250 GETTABLEKS                       R18 R19 K13 ["Weight"]
      252 SETTABLEKS                       R18 R17 K43 ["Value"]
      254 CALL                             R16 1 1
      255 SETTABLEKS                       R16 R15 K46 ["Property_Weight"]
      257 GETUPVAL                         R16 1
      258 GETTABLEKS                       R16 R16 K47 ["createElement"]
      260 GETUPVAL                         R17 8
      261 DUPTABLE                         R18 K53 [{["LayoutOrder"], ["OnPinDragged"], ["Position"], ["HidePins"] = True, ["Pins"]}]
      262 GETTABLEKS                       R19 R1 K54 ["nextOrder"]
      264 CALL                             R19 0 1
      265 SETTABLEKS                       R19 R18 K48 ["LayoutOrder"]
      267 SETTABLEKS                       R9 R18 K49 ["OnPinDragged"]
      269 SETTABLEKS                       R8 R18 K50 ["Position"]
      271 NEWTABLE                         R19 0 2
      273 LOADN                            R20 0
      274 LOADN                            R21 1
      275 SETLIST                          R19 R20 2 [1]
      277 SETTABLEKS                       R19 R18 K52 ["Pins"]
      279 CALL                             R16 2 1
      280 SETTABLEKS                       R16 R15 K55 ["WeightSlider"]
      282 LOADK                            R16 K56 ["Input_%*"]
      283 GETUPVAL                         R18 7
      284 GETTABLEKS                       R18 R18 K28 ["BaseInput"]
      286 NAMECALL                         R16 R16 K57 ["format"]
      288 CALL                             R16 2 1
      289 GETTABLEKS                       R17 R1 K58 ["nextInput"]
      291 DUPTABLE                         R18 K60 [{"Input", "ExtraProps", "Builder"}]
      292 GETTABLEKS                       R19 R13 K23 ["Input"]
      294 SETTABLEKS                       R19 R18 K23 ["Input"]
      296 GETTABLEKS                       R19 R13 K24 ["ExtraProps"]
      298 SETTABLEKS                       R19 R18 K24 ["ExtraProps"]
      300 GETUPVAL                         R19 9
      301 SETTABLEKS                       R19 R18 K59 ["Builder"]
      303 CALL                             R17 1 1
      304 SETTABLE                         R17 R15 R16
      305 LOADK                            R16 K56 ["Input_%*"]
      306 GETUPVAL                         R18 7
      307 GETTABLEKS                       R18 R18 K36 ["WeightedInput"]
      309 NAMECALL                         R16 R16 K57 ["format"]
      311 CALL                             R16 2 1
      312 GETTABLEKS                       R17 R1 K58 ["nextInput"]
      314 DUPTABLE                         R18 K60 [{"Input", "ExtraProps", "Builder"}]
      315 GETTABLEKS                       R19 R14 K23 ["Input"]
      317 SETTABLEKS                       R19 R18 K23 ["Input"]
      319 GETTABLEKS                       R19 R14 K24 ["ExtraProps"]
      321 SETTABLEKS                       R19 R18 K24 ["ExtraProps"]
      323 GETUPVAL                         R19 9
      324 SETTABLEKS                       R19 R18 K59 ["Builder"]
      326 CALL                             R17 1 1
      327 SETTABLE                         R17 R15 R16
      328 GETUPVAL                         R16 1
      329 GETTABLEKS                       R16 R16 K47 ["createElement"]
      331 GETUPVAL                         R17 0
      332 GETTABLEKS                       R17 R17 K61 ["CompositorNode"]
      334 GETTABLEKS                       R18 R1 K62 ["nodeProps"]
      336 DUPTABLE                         R19 K65 [{"ContextToolbar", "OutputPin"}]
      337 GETTABLEKS                       R20 R1 K66 ["spotlightButton"]
      339 CALL                             R20 0 1
      340 SETTABLEKS                       R20 R19 K63 ["ContextToolbar"]
      342 GETTABLEKS                       R20 R1 K67 ["outputPin"]
      344 CALL                             R20 0 1
      345 SETTABLEKS                       R20 R19 K64 ["OutputPin"]
      347 CALL                             R18 1 1
      348 MOVE                             R19 R15
      349 CALL                             R16 3 -1
      350 RETURN                           R16 -1

PROTO_4:
        0 NEWCLOSURE                       R1 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          UPVAL U1
        3 CAPTURE                          UPVAL U2
        4 CAPTURE                          UPVAL U3
        5 CAPTURE                          UPVAL U4
        6 CAPTURE                          UPVAL U5
        7 CAPTURE                          UPVAL U6
        8 CAPTURE                          VAL R0
        9 CAPTURE                          UPVAL U7
       10 CAPTURE                          UPVAL U8
       11 RETURN                           R1 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AnimationEditor"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Parent"]
       11 GETTABLEKS                       R2 R2 K7 ["React"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Parent"]
       18 GETTABLEKS                       R3 R3 K8 ["SignalsReact"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K9 ["Components"]
       25 GETTABLEKS                       R4 R4 K10 ["NodeView"]
       27 GETTABLEKS                       R4 R4 K11 ["CompositorNodeProperty"]
       29 GETTABLEKS                       R4 R4 K12 ["Blend1DMap"]
       31 CALL                             R3 1 1
       32 GETIMPORT                        R4 K5 [require]
       34 GETTABLEKS                       R5 R0 K6 ["Parent"]
       36 GETTABLEKS                       R5 R5 K13 ["NodeGraphing"]
       38 CALL                             R4 1 1
       39 GETIMPORT                        R5 K5 [require]
       41 GETTABLEKS                       R6 R0 K9 ["Components"]
       43 GETTABLEKS                       R6 R6 K10 ["NodeView"]
       45 GETTABLEKS                       R6 R6 K11 ["CompositorNodeProperty"]
       47 GETTABLEKS                       R6 R6 K14 ["PropertyUtils"]
       49 CALL                             R5 1 1
       50 GETIMPORT                        R6 K5 [require]
       52 GETTABLEKS                       R7 R0 K9 ["Components"]
       54 GETTABLEKS                       R7 R7 K10 ["NodeView"]
       56 GETTABLEKS                       R7 R7 K15 ["CompositorNodeInput"]
       58 GETTABLEKS                       R7 R7 K16 ["SimpleInput"]
       60 CALL                             R6 1 1
       61 GETIMPORT                        R7 K5 [require]
       63 GETTABLEKS                       R8 R0 K17 ["Flags"]
       65 GETTABLEKS                       R8 R8 K18 ["getFFlagAnimGraphUIPerNodeParameterOverride"]
       67 CALL                             R7 1 1
       68 GETIMPORT                        R8 K5 [require]
       70 GETTABLEKS                       R9 R0 K17 ["Flags"]
       72 GETTABLEKS                       R9 R9 K19 ["getFFlagAnimGraphUI_AccurateInputWeights"]
       74 CALL                             R8 1 1
       75 GETTABLEKS                       R9 R4 K20 ["NodePropertyOverrideContext"]
       77 NEWTABLE                         R10 1 0
       79 DUPCLOSURE                       R11 K21 [PROTO_4]
       80 CAPTURE                          VAL R4
       81 CAPTURE                          VAL R1
       82 CAPTURE                          VAL R9
       83 CAPTURE                          VAL R7
       84 CAPTURE                          VAL R2
       85 CAPTURE                          VAL R5
       86 CAPTURE                          VAL R8
       87 CAPTURE                          VAL R3
       88 CAPTURE                          VAL R6
       89 SETTABLEKS                       R11 R10 K22 ["create"]
       91 RETURN                           R10 1
