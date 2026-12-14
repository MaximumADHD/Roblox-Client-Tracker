PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["observeNodePropsById"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["GraphPayload"]
        6 GETTABLEKS                       R1 R1 K2 ["id"]
        8 CALL                             R0 1 -1
        9 RETURN                           R0 -1

PROTO_1:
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

PROTO_2:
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
       56 GETTABLEKS                       R10 R0 K13 ["PropertyLookup"]
       58 GETTABLEKS                       R9 R10 K12 ["Weight"]
       60 ORK                              R8 R9 K11 [1]
       61 GETUPVAL                         R9 1
       62 GETTABLEKS                       R9 R9 K14 ["useCallback"]
       64 NEWCLOSURE                       R10 P1
       65 CAPTURE                          UPVAL U5
       66 CAPTURE                          VAL R7
       67 CAPTURE                          VAL R5
       68 CAPTURE                          VAL R3
       69 CAPTURE                          VAL R0
       70 CAPTURE                          VAL R2
       71 NEWTABLE                         R11 0 7
       73 MOVE                             R12 R7
       74 MOVE                             R13 R5
       75 GETTABLEKS                       R14 R0 K8 ["GraphPayload"]
       77 GETTABLEKS                       R14 R14 K9 ["id"]
       79 GETTABLEKS                       R15 R0 K15 ["OnPropertyChanged"]
       81 GETTABLEKS                       R16 R0 K13 ["PropertyLookup"]
       83 GETTABLEKS                       R17 R2 K16 ["setParameterOverrideValue"]
       85 GETTABLEKS                       R18 R3 K17 ["setNodeOverride"]
       87 SETLIST                          R11 R12 7 [1]
       89 CALL                             R9 2 1
       90 LOADNIL                          R10
       91 LOADNIL                          R11
       92 GETUPVAL                         R12 6
       93 CALL                             R12 0 1
       94 JUMPIFNOT                        R12 ; [+55]
       95 GETUPVAL                         R12 7
       96 GETTABLEKS                       R12 R12 K18 ["ReplacesBase"]
       98 JUMPIFNOT                        R12 ; [+17]
       99 DUPTABLE                         R12 K21 [{"Input", "ExtraProps"}]
      100 DUPTABLE                         R13 K23 [{"Name", "Weight"}]
      101 GETUPVAL                         R14 7
      102 GETTABLEKS                       R14 R14 K24 ["BaseInput"]
      104 SETTABLEKS                       R14 R13 K22 ["Name"]
      106 SUBRK                            R14 K11 [1] R8
      107 SETTABLEKS                       R14 R13 K12 ["Weight"]
      109 SETTABLEKS                       R13 R12 K19 ["Input"]
      111 DUPTABLE                         R13 K27 [{["ClampWeight"] = True}]
      112 SETTABLEKS                       R13 R12 K20 ["ExtraProps"]
      114 MOVE                             R10 R12
      115 JUMP                             ; [+13]
      116 DUPTABLE                         R12 K21 [{"Input", "ExtraProps"}]
      117 DUPTABLE                         R13 K28 [{"Name"}]
      118 GETUPVAL                         R14 7
      119 GETTABLEKS                       R14 R14 K24 ["BaseInput"]
      121 SETTABLEKS                       R14 R13 K22 ["Name"]
      123 SETTABLEKS                       R13 R12 K19 ["Input"]
      125 DUPTABLE                         R13 K30 [{["HideWeight"] = True}]
      126 SETTABLEKS                       R13 R12 K20 ["ExtraProps"]
      128 MOVE                             R10 R12
      129 DUPTABLE                         R12 K21 [{"Input", "ExtraProps"}]
      130 DUPTABLE                         R13 K23 [{"Name", "Weight"}]
      131 GETUPVAL                         R14 7
      132 GETTABLEKS                       R14 R14 K31 ["WeightedInput"]
      134 SETTABLEKS                       R14 R13 K22 ["Name"]
      136 SETTABLEKS                       R8 R13 K12 ["Weight"]
      138 SETTABLEKS                       R13 R12 K19 ["Input"]
      140 DUPTABLE                         R13 K32 [{"ClampWeight"}]
      141 GETUPVAL                         R14 7
      142 GETTABLEKS                       R14 R14 K18 ["ReplacesBase"]
      144 SETTABLEKS                       R14 R13 K25 ["ClampWeight"]
      146 SETTABLEKS                       R13 R12 K20 ["ExtraProps"]
      148 MOVE                             R11 R12
      149 JUMP                             ; [+38]
      150 DUPTABLE                         R12 K33 [{"Input"}]
      151 DUPTABLE                         R13 K23 [{"Name", "Weight"}]
      152 GETUPVAL                         R14 7
      153 GETTABLEKS                       R14 R14 K24 ["BaseInput"]
      155 SETTABLEKS                       R14 R13 K22 ["Name"]
      157 GETUPVAL                         R15 7
      158 GETTABLEKS                       R15 R15 K34 ["LegacyInputWeights"]
      160 JUMPIFNOT                        R15 ; [+2]
      161 SUBRK                            R14 K11 [1] R8
      162 JUMP                             ; [+1]
      163 LOADNIL                          R14
      164 SETTABLEKS                       R14 R13 K12 ["Weight"]
      166 SETTABLEKS                       R13 R12 K19 ["Input"]
      168 MOVE                             R10 R12
      169 DUPTABLE                         R12 K33 [{"Input"}]
      170 DUPTABLE                         R13 K23 [{"Name", "Weight"}]
      171 GETUPVAL                         R14 7
      172 GETTABLEKS                       R14 R14 K31 ["WeightedInput"]
      174 SETTABLEKS                       R14 R13 K22 ["Name"]
      176 GETUPVAL                         R15 7
      177 GETTABLEKS                       R15 R15 K34 ["LegacyInputWeights"]
      179 JUMPIFNOT                        R15 ; [+2]
      180 MOVE                             R14 R8
      181 JUMP                             ; [+1]
      182 LOADNIL                          R14
      183 SETTABLEKS                       R14 R13 K12 ["Weight"]
      185 SETTABLEKS                       R13 R12 K19 ["Input"]
      187 MOVE                             R11 R12
      188 NEWTABLE                         R12 4 0
      190 GETTABLEKS                       R13 R1 K35 ["nextProperty"]
      192 DUPTABLE                         R14 K40 [{["Name"] = "Weight", ["Type"] = "Number", ["Value"], ["DefaultValue"] = 1}]
      193 GETTABLEKS                       R16 R0 K13 ["PropertyLookup"]
      195 GETTABLEKS                       R15 R16 K12 ["Weight"]
      197 SETTABLEKS                       R15 R14 K38 ["Value"]
      199 CALL                             R13 1 1
      200 SETTABLEKS                       R13 R12 K41 ["Property_Weight"]
      202 GETUPVAL                         R13 1
      203 GETTABLEKS                       R13 R13 K42 ["createElement"]
      205 GETUPVAL                         R14 8
      206 DUPTABLE                         R15 K48 [{["LayoutOrder"], ["OnPinDragged"], ["Position"], ["HidePins"] = True, ["Pins"]}]
      207 GETTABLEKS                       R16 R1 K49 ["nextOrder"]
      209 CALL                             R16 0 1
      210 SETTABLEKS                       R16 R15 K43 ["LayoutOrder"]
      212 SETTABLEKS                       R9 R15 K44 ["OnPinDragged"]
      214 SETTABLEKS                       R8 R15 K45 ["Position"]
      216 NEWTABLE                         R16 0 2
      218 LOADN                            R17 0
      219 LOADN                            R18 1
      220 SETLIST                          R16 R17 2 [1]
      222 SETTABLEKS                       R16 R15 K47 ["Pins"]
      224 CALL                             R13 2 1
      225 SETTABLEKS                       R13 R12 K50 ["WeightSlider"]
      227 LOADK                            R13 K51 ["Input_%*"]
      228 GETUPVAL                         R15 7
      229 GETTABLEKS                       R15 R15 K24 ["BaseInput"]
      231 NAMECALL                         R13 R13 K52 ["format"]
      233 CALL                             R13 2 1
      234 GETTABLEKS                       R14 R1 K53 ["nextInput"]
      236 DUPTABLE                         R15 K55 [{"Input", "ExtraProps", "Builder"}]
      237 GETTABLEKS                       R16 R10 K19 ["Input"]
      239 SETTABLEKS                       R16 R15 K19 ["Input"]
      241 GETTABLEKS                       R16 R10 K20 ["ExtraProps"]
      243 SETTABLEKS                       R16 R15 K20 ["ExtraProps"]
      245 GETUPVAL                         R16 9
      246 SETTABLEKS                       R16 R15 K54 ["Builder"]
      248 CALL                             R14 1 1
      249 SETTABLE                         R14 R12 R13
      250 LOADK                            R13 K51 ["Input_%*"]
      251 GETUPVAL                         R15 7
      252 GETTABLEKS                       R15 R15 K31 ["WeightedInput"]
      254 NAMECALL                         R13 R13 K52 ["format"]
      256 CALL                             R13 2 1
      257 GETTABLEKS                       R14 R1 K53 ["nextInput"]
      259 DUPTABLE                         R15 K55 [{"Input", "ExtraProps", "Builder"}]
      260 GETTABLEKS                       R16 R11 K19 ["Input"]
      262 SETTABLEKS                       R16 R15 K19 ["Input"]
      264 GETTABLEKS                       R16 R11 K20 ["ExtraProps"]
      266 SETTABLEKS                       R16 R15 K20 ["ExtraProps"]
      268 GETUPVAL                         R16 9
      269 SETTABLEKS                       R16 R15 K54 ["Builder"]
      271 CALL                             R14 1 1
      272 SETTABLE                         R14 R12 R13
      273 GETUPVAL                         R13 1
      274 GETTABLEKS                       R13 R13 K42 ["createElement"]
      276 GETUPVAL                         R14 0
      277 GETTABLEKS                       R14 R14 K56 ["CompositorNode"]
      279 GETTABLEKS                       R15 R1 K57 ["nodeProps"]
      281 DUPTABLE                         R16 K60 [{"ContextToolbar", "OutputPin"}]
      282 GETTABLEKS                       R17 R1 K61 ["spotlightButton"]
      284 CALL                             R17 0 1
      285 SETTABLEKS                       R17 R16 K58 ["ContextToolbar"]
      287 GETTABLEKS                       R17 R1 K62 ["outputPin"]
      289 CALL                             R17 0 1
      290 SETTABLEKS                       R17 R16 K59 ["OutputPin"]
      292 CALL                             R15 1 1
      293 MOVE                             R16 R12
      294 CALL                             R13 3 -1
      295 RETURN                           R13 -1

PROTO_3:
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
       79 DUPCLOSURE                       R11 K21 [PROTO_3]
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
