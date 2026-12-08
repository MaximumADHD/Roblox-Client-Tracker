PROTO_0:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["OnChanged"]
        3 JUMPIFEQKNIL                     R2 ; [+24]
        5 GETUPVAL                         R2 0
        6 GETTABLEKS                       R2 R2 K0 ["OnChanged"]
        8 GETUPVAL                         R3 1
        9 GETTABLEKS                       R3 R3 K1 ["join"]
       11 GETUPVAL                         R4 0
       12 GETTABLEKS                       R4 R4 K2 ["Input"]
       14 GETTABLEKS                       R4 R4 K3 ["Value"]
       16 NEWTABLE                         R5 1 0
       18 JUMPIFEQKNIL                     R1 ; [+3]
       20 MOVE                             R6 R1
       21 JUMP                             ; [+3]
       22 GETUPVAL                         R6 1
       23 GETTABLEKS                       R6 R6 K4 ["None"]
       25 SETTABLE                         R6 R5 R0
       26 CALL                             R3 2 -1
       27 CALL                             R2 -1 0
       28 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["Input"]
        3 GETTABLEKS                       R0 R0 K1 ["Value"]
        5 GETTABLEKS                       R0 R0 K2 ["Transition"]
        7 JUMPIFNOT                        R0 ; [+16]
        8 GETUPVAL                         R1 0
        9 GETTABLEKS                       R1 R1 K0 ["Input"]
       11 GETTABLEKS                       R1 R1 K1 ["Value"]
       13 GETTABLEKS                       R1 R1 K2 ["Transition"]
       15 GETTABLEKS                       R1 R1 K3 ["WaitFor"]
       17 GETIMPORT                        R2 K7 [Enum.AnimationNodeWaitFor.Trigger]
       19 JUMPIFEQ                         R1 R2 ; [+2]
       21 LOADB                            R0 0 +1
       22 LOADB                            R0 1
       23 RETURN                           R0 1
       24 GETUPVAL                         R0 0
       25 GETTABLEKS                       R0 R0 K8 ["InputBuilderProps"]
       27 GETTABLEKS                       R0 R0 K9 ["DefaultTransition"]
       29 JUMPIFNOT                        R0 ; [+14]
       30 GETUPVAL                         R1 0
       31 GETTABLEKS                       R1 R1 K8 ["InputBuilderProps"]
       33 GETTABLEKS                       R1 R1 K9 ["DefaultTransition"]
       35 GETTABLEKS                       R1 R1 K3 ["WaitFor"]
       37 GETIMPORT                        R2 K7 [Enum.AnimationNodeWaitFor.Trigger]
       39 JUMPIFEQ                         R1 R2 ; [+2]
       41 LOADB                            R0 0 +1
       42 LOADB                            R0 1
       43 RETURN                           R0 1
       44 LOADB                            R0 0
       45 RETURN                           R0 1

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["Input"]
        3 GETTABLEKS                       R0 R0 K1 ["Value"]
        5 GETTABLEKS                       R0 R0 K2 ["Transition"]
        7 JUMPIFEQKNIL                     R0 ; [+15]
        9 GETUPVAL                         R1 1
       10 CALL                             R1 0 1
       11 JUMPIFNOT                        R1 ; [+11]
       12 GETUPVAL                         R1 2
       13 GETTABLEKS                       R1 R1 K3 ["join"]
       15 GETUPVAL                         R2 0
       16 GETTABLEKS                       R2 R2 K4 ["InputBuilderProps"]
       18 GETTABLEKS                       R2 R2 K5 ["DefaultTransition"]
       20 MOVE                             R3 R0
       21 CALL                             R1 2 -1
       22 RETURN                           R1 -1
       23 RETURN                           R0 1

PROTO_3:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["CompositorNodeUtils"]
        3 GETTABLEKS                       R1 R1 K1 ["createPropertyHelpers"]
        5 MOVE                             R2 R0
        6 CALL                             R1 1 1
        7 GETUPVAL                         R2 1
        8 GETTABLEKS                       R2 R2 K2 ["useCallback"]
       10 NEWCLOSURE                       R3 P0
       11 CAPTURE                          VAL R0
       12 CAPTURE                          UPVAL U2
       13 NEWTABLE                         R4 0 2
       15 GETTABLEKS                       R5 R0 K3 ["OnChanged"]
       17 GETTABLEKS                       R6 R0 K4 ["Input"]
       19 SETLIST                          R4 R5 2 [1]
       21 CALL                             R2 2 1
       22 GETUPVAL                         R3 1
       23 GETTABLEKS                       R3 R3 K5 ["useMemo"]
       25 NEWCLOSURE                       R4 P1
       26 CAPTURE                          VAL R0
       27 NEWTABLE                         R5 0 2
       29 GETTABLEKS                       R6 R0 K4 ["Input"]
       31 GETTABLEKS                       R6 R6 K6 ["Value"]
       33 GETTABLEKS                       R6 R6 K7 ["Transition"]
       35 GETTABLEKS                       R7 R0 K8 ["InputBuilderProps"]
       37 GETTABLEKS                       R7 R7 K9 ["DefaultTransition"]
       39 SETLIST                          R5 R6 2 [1]
       41 CALL                             R3 2 1
       42 GETUPVAL                         R4 1
       43 GETTABLEKS                       R4 R4 K5 ["useMemo"]
       45 NEWCLOSURE                       R5 P2
       46 CAPTURE                          VAL R0
       47 CAPTURE                          UPVAL U3
       48 CAPTURE                          UPVAL U2
       49 NEWTABLE                         R6 0 2
       51 GETTABLEKS                       R7 R0 K4 ["Input"]
       53 GETTABLEKS                       R7 R7 K6 ["Value"]
       55 GETTABLEKS                       R7 R7 K7 ["Transition"]
       57 GETTABLEKS                       R8 R0 K8 ["InputBuilderProps"]
       59 GETTABLEKS                       R8 R8 K9 ["DefaultTransition"]
       61 SETLIST                          R6 R7 2 [1]
       63 CALL                             R4 2 1
       64 GETUPVAL                         R5 1
       65 GETTABLEKS                       R5 R5 K10 ["createElement"]
       67 GETUPVAL                         R6 4
       68 GETTABLEKS                       R6 R6 K11 ["View"]
       70 DUPTABLE                         R7 K15 [{["tag"] = "col gap-small size-full-700 auto-y", ["LayoutOrder"]}]
       71 GETTABLEKS                       R8 R0 K14 ["LayoutOrder"]
       73 SETTABLEKS                       R8 R7 K14 ["LayoutOrder"]
       75 DUPTABLE                         R8 K18 [{"Transition", "Trigger", "PinChildren"}]
       76 GETTABLEKS                       R9 R1 K19 ["nextProperty"]
       78 DUPTABLE                         R10 K25 [{["Name"] = "Transition", ["Label"], ["Type"] = "Transition", ["Value"], ["DefaultValue"], ["OnChanged"], ["ExtraProps"]}]
       79 GETTABLEKS                       R11 R0 K4 ["Input"]
       81 GETTABLEKS                       R11 R11 K26 ["ConnectedNodeName"]
       83 SETTABLEKS                       R11 R10 K21 ["Label"]
       85 SETTABLEKS                       R4 R10 K6 ["Value"]
       87 GETTABLEKS                       R11 R0 K8 ["InputBuilderProps"]
       89 GETTABLEKS                       R11 R11 K9 ["DefaultTransition"]
       91 SETTABLEKS                       R11 R10 K23 ["DefaultValue"]
       93 SETTABLEKS                       R2 R10 K3 ["OnChanged"]
       95 DUPTABLE                         R11 K34 [{"Weight", "TransitionBuilder", "IsHovered", "OnDelete", "OnRename", "InputName", "HasDuplicateName"}]
       96 GETUPVAL                         R13 5
       97 CALL                             R13 0 1
       98 JUMPIFNOT                        R13 ; [+5]
       99 GETTABLEKS                       R12 R0 K4 ["Input"]
      101 GETTABLEKS                       R12 R12 K27 ["Weight"]
      103 JUMP                             ; [+1]
      104 LOADNIL                          R12
      105 SETTABLEKS                       R12 R11 K27 ["Weight"]
      107 GETUPVAL                         R12 6
      108 SETTABLEKS                       R12 R11 K28 ["TransitionBuilder"]
      110 GETTABLEKS                       R12 R0 K29 ["IsHovered"]
      112 SETTABLEKS                       R12 R11 K29 ["IsHovered"]
      114 GETTABLEKS                       R12 R0 K30 ["OnDelete"]
      116 SETTABLEKS                       R12 R11 K30 ["OnDelete"]
      118 GETTABLEKS                       R12 R0 K31 ["OnRename"]
      120 SETTABLEKS                       R12 R11 K31 ["OnRename"]
      122 GETTABLEKS                       R12 R0 K4 ["Input"]
      124 GETTABLEKS                       R12 R12 K20 ["Name"]
      126 SETTABLEKS                       R12 R11 K32 ["InputName"]
      128 GETTABLEKS                       R12 R0 K33 ["HasDuplicateName"]
      130 SETTABLEKS                       R12 R11 K33 ["HasDuplicateName"]
      132 SETTABLEKS                       R11 R10 K24 ["ExtraProps"]
      134 CALL                             R9 1 1
      135 SETTABLEKS                       R9 R8 K7 ["Transition"]
      137 JUMPIFNOT                        R3 ; [+20]
      138 GETTABLEKS                       R9 R1 K19 ["nextProperty"]
      140 DUPTABLE                         R10 K38 [{["Name"] = "WaitForTrigger", ["Label"] = "Trigger", ["Type"] = "Boolean", ["Value"], ["OnChanged"], ["PinDynamicIndex"]}]
      141 GETTABLEKS                       R12 R0 K4 ["Input"]
      143 GETTABLEKS                       R12 R12 K6 ["Value"]
      145 GETTABLEKS                       R12 R12 K35 ["WaitForTrigger"]
      147 ORK                              R11 R12 K39 []
      148 SETTABLEKS                       R11 R10 K6 ["Value"]
      150 SETTABLEKS                       R2 R10 K3 ["OnChanged"]
      152 GETTABLEKS                       R11 R0 K40 ["InputIndex"]
      154 SETTABLEKS                       R11 R10 K37 ["PinDynamicIndex"]
      156 CALL                             R9 1 1
      157 JUMP                             ; [+1]
      158 LOADNIL                          R9
      159 SETTABLEKS                       R9 R8 K16 ["Trigger"]
      161 GETUPVAL                         R9 1
      162 GETTABLEKS                       R9 R9 K10 ["createElement"]
      164 LOADK                            R10 K41 ["Folder"]
      165 NEWTABLE                         R11 0 0
      167 DUPTABLE                         R12 K43 [{"RenderedPinInput"}]
      168 GETUPVAL                         R13 1
      169 GETTABLEKS                       R13 R13 K10 ["createElement"]
      171 GETUPVAL                         R14 0
      172 GETTABLEKS                       R14 R14 K44 ["RenderedCompositorPin"]
      174 DUPTABLE                         R15 K54 [{["Position"], ["pinSide"] = "Input", ["pinDataType"], ["pinNodeId"], ["pinName"], ["pinInputId"], ["pinValue"], ["pinDynamicIndex"], ["selected"]}]
      175 GETIMPORT                        R16 K57 [UDim2.fromOffset]
      177 LOADN                            R17 -13
      178 LOADN                            R18 14
      179 CALL                             R16 2 1
      180 SETTABLEKS                       R16 R15 K45 ["Position"]
      182 GETUPVAL                         R16 0
      183 GETTABLEKS                       R16 R16 K58 ["DEFAULT_PIN_DATA_TYPE"]
      185 SETTABLEKS                       R16 R15 K47 ["pinDataType"]
      187 GETTABLEKS                       R16 R0 K59 ["NodeId"]
      189 SETTABLEKS                       R16 R15 K48 ["pinNodeId"]
      191 GETTABLEKS                       R16 R0 K4 ["Input"]
      193 GETTABLEKS                       R16 R16 K20 ["Name"]
      195 SETTABLEKS                       R16 R15 K49 ["pinName"]
      197 GETTABLEKS                       R16 R0 K4 ["Input"]
      199 GETTABLEKS                       R16 R16 K60 ["InputId"]
      201 SETTABLEKS                       R16 R15 K50 ["pinInputId"]
      203 GETTABLEKS                       R16 R0 K4 ["Input"]
      205 GETTABLEKS                       R16 R16 K6 ["Value"]
      207 SETTABLEKS                       R16 R15 K51 ["pinValue"]
      209 GETTABLEKS                       R16 R0 K40 ["InputIndex"]
      211 SETTABLEKS                       R16 R15 K52 ["pinDynamicIndex"]
      213 GETTABLEKS                       R16 R0 K61 ["IsSelected"]
      215 SETTABLEKS                       R16 R15 K53 ["selected"]
      217 CALL                             R13 2 1
      218 SETTABLEKS                       R13 R12 K42 ["RenderedPinInput"]
      220 CALL                             R9 3 1
      221 SETTABLEKS                       R9 R8 K17 ["PinChildren"]
      223 CALL                             R5 3 -1
      224 RETURN                           R5 -1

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
       29 GETTABLEKS                       R4 R4 K12 ["InputPanelTypes"]
       31 CALL                             R3 1 1
       32 GETIMPORT                        R4 K5 [require]
       34 GETTABLEKS                       R5 R0 K6 ["Parent"]
       36 GETTABLEKS                       R5 R5 K13 ["NodeGraphing"]
       38 CALL                             R4 1 1
       39 GETIMPORT                        R5 K5 [require]
       41 GETTABLEKS                       R6 R0 K6 ["Parent"]
       43 GETTABLEKS                       R6 R6 K14 ["React"]
       45 CALL                             R5 1 1
       46 GETIMPORT                        R6 K5 [require]
       48 GETTABLEKS                       R7 R0 K9 ["Components"]
       50 GETTABLEKS                       R7 R7 K10 ["NodeView"]
       52 GETTABLEKS                       R7 R7 K15 ["CompositorNodeTransition"]
       54 GETTABLEKS                       R7 R7 K16 ["SequenceTransition"]
       56 CALL                             R6 1 1
       57 GETIMPORT                        R7 K5 [require]
       59 GETTABLEKS                       R8 R0 K17 ["Flags"]
       61 GETTABLEKS                       R8 R8 K18 ["getEngineFeatureAnimGraphTransitionBeforeFinish"]
       63 CALL                             R7 1 1
       64 GETIMPORT                        R8 K5 [require]
       66 GETTABLEKS                       R9 R0 K17 ["Flags"]
       68 GETTABLEKS                       R9 R9 K19 ["getFFlagAnimGraphUI_AccurateInputWeights"]
       70 CALL                             R8 1 1
       71 DUPCLOSURE                       R9 K20 [PROTO_3]
       72 CAPTURE                          VAL R4
       73 CAPTURE                          VAL R5
       74 CAPTURE                          VAL R1
       75 CAPTURE                          VAL R7
       76 CAPTURE                          VAL R2
       77 CAPTURE                          VAL R8
       78 CAPTURE                          VAL R6
       79 RETURN                           R9 1
