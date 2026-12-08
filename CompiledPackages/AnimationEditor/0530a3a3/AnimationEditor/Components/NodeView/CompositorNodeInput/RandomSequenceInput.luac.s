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

PROTO_2:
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
       27 CAPTURE                          UPVAL U3
       28 CAPTURE                          UPVAL U2
       29 NEWTABLE                         R5 0 2
       31 GETTABLEKS                       R6 R0 K4 ["Input"]
       33 GETTABLEKS                       R6 R6 K6 ["Value"]
       35 GETTABLEKS                       R6 R6 K7 ["Transition"]
       37 GETTABLEKS                       R7 R0 K8 ["InputBuilderProps"]
       39 GETTABLEKS                       R7 R7 K9 ["DefaultTransition"]
       41 SETLIST                          R5 R6 2 [1]
       43 CALL                             R3 2 1
       44 GETUPVAL                         R4 1
       45 GETTABLEKS                       R4 R4 K10 ["createElement"]
       47 GETUPVAL                         R5 4
       48 GETTABLEKS                       R5 R5 K11 ["View"]
       50 DUPTABLE                         R6 K15 [{["tag"] = "col gap-none size-full-700 auto-y", ["LayoutOrder"]}]
       51 GETTABLEKS                       R7 R0 K14 ["LayoutOrder"]
       53 SETTABLEKS                       R7 R6 K14 ["LayoutOrder"]
       55 DUPTABLE                         R7 K18 [{"Transition", "Weight", "PinChildren"}]
       56 GETTABLEKS                       R8 R1 K19 ["nextProperty"]
       58 DUPTABLE                         R9 K25 [{["Name"] = "Transition", ["Label"], ["Type"] = "Transition", ["Value"], ["DefaultValue"], ["OnChanged"], ["ExtraProps"]}]
       59 GETTABLEKS                       R10 R0 K4 ["Input"]
       61 GETTABLEKS                       R10 R10 K26 ["ConnectedNodeName"]
       63 SETTABLEKS                       R10 R9 K21 ["Label"]
       65 SETTABLEKS                       R3 R9 K6 ["Value"]
       67 GETTABLEKS                       R10 R0 K8 ["InputBuilderProps"]
       69 GETTABLEKS                       R10 R10 K9 ["DefaultTransition"]
       71 SETTABLEKS                       R10 R9 K23 ["DefaultValue"]
       73 SETTABLEKS                       R2 R9 K3 ["OnChanged"]
       75 DUPTABLE                         R10 K33 [{"Weight", "TransitionBuilder", "IsHovered", "OnDelete", "OnRename", "InputName", "HasDuplicateName"}]
       76 GETUPVAL                         R12 5
       77 CALL                             R12 0 1
       78 JUMPIFNOT                        R12 ; [+5]
       79 GETTABLEKS                       R11 R0 K4 ["Input"]
       81 GETTABLEKS                       R11 R11 K16 ["Weight"]
       83 JUMP                             ; [+1]
       84 LOADNIL                          R11
       85 SETTABLEKS                       R11 R10 K16 ["Weight"]
       87 GETUPVAL                         R11 6
       88 SETTABLEKS                       R11 R10 K27 ["TransitionBuilder"]
       90 GETTABLEKS                       R11 R0 K28 ["IsHovered"]
       92 SETTABLEKS                       R11 R10 K28 ["IsHovered"]
       94 GETTABLEKS                       R11 R0 K29 ["OnDelete"]
       96 SETTABLEKS                       R11 R10 K29 ["OnDelete"]
       98 GETTABLEKS                       R11 R0 K30 ["OnRename"]
      100 SETTABLEKS                       R11 R10 K30 ["OnRename"]
      102 GETTABLEKS                       R11 R0 K4 ["Input"]
      104 GETTABLEKS                       R11 R11 K20 ["Name"]
      106 SETTABLEKS                       R11 R10 K31 ["InputName"]
      108 GETTABLEKS                       R11 R0 K32 ["HasDuplicateName"]
      110 SETTABLEKS                       R11 R10 K32 ["HasDuplicateName"]
      112 SETTABLEKS                       R10 R9 K24 ["ExtraProps"]
      114 CALL                             R8 1 1
      115 SETTABLEKS                       R8 R7 K7 ["Transition"]
      117 GETTABLEKS                       R8 R1 K19 ["nextProperty"]
      119 DUPTABLE                         R9 K38 [{["Name"] = "Weight", ["Label"] = "Weight", ["Type"] = "Number", ["Value"], ["OnChanged"], ["Default"] = 1, ["PinDynamicIndex"]}]
      120 GETTABLEKS                       R10 R0 K4 ["Input"]
      122 GETTABLEKS                       R10 R10 K6 ["Value"]
      124 GETTABLEKS                       R10 R10 K16 ["Weight"]
      126 SETTABLEKS                       R10 R9 K6 ["Value"]
      128 SETTABLEKS                       R2 R9 K3 ["OnChanged"]
      130 GETTABLEKS                       R10 R0 K39 ["InputIndex"]
      132 SETTABLEKS                       R10 R9 K37 ["PinDynamicIndex"]
      134 CALL                             R8 1 1
      135 SETTABLEKS                       R8 R7 K16 ["Weight"]
      137 GETUPVAL                         R8 1
      138 GETTABLEKS                       R8 R8 K10 ["createElement"]
      140 LOADK                            R9 K40 ["Folder"]
      141 NEWTABLE                         R10 0 0
      143 DUPTABLE                         R11 K42 [{"RenderedPinInput"}]
      144 GETUPVAL                         R12 1
      145 GETTABLEKS                       R12 R12 K10 ["createElement"]
      147 GETUPVAL                         R13 0
      148 GETTABLEKS                       R13 R13 K43 ["RenderedCompositorPin"]
      150 DUPTABLE                         R14 K53 [{["Position"], ["pinSide"] = "Input", ["pinDataType"], ["pinNodeId"], ["pinName"], ["pinInputId"], ["pinValue"], ["pinDynamicIndex"], ["selected"]}]
      151 GETIMPORT                        R15 K56 [UDim2.fromOffset]
      153 LOADN                            R16 -13
      154 LOADN                            R17 14
      155 CALL                             R15 2 1
      156 SETTABLEKS                       R15 R14 K44 ["Position"]
      158 GETUPVAL                         R15 0
      159 GETTABLEKS                       R15 R15 K57 ["DEFAULT_PIN_DATA_TYPE"]
      161 SETTABLEKS                       R15 R14 K46 ["pinDataType"]
      163 GETTABLEKS                       R15 R0 K58 ["NodeId"]
      165 SETTABLEKS                       R15 R14 K47 ["pinNodeId"]
      167 GETTABLEKS                       R15 R0 K4 ["Input"]
      169 GETTABLEKS                       R15 R15 K20 ["Name"]
      171 SETTABLEKS                       R15 R14 K48 ["pinName"]
      173 GETTABLEKS                       R15 R0 K4 ["Input"]
      175 GETTABLEKS                       R15 R15 K59 ["InputId"]
      177 SETTABLEKS                       R15 R14 K49 ["pinInputId"]
      179 GETTABLEKS                       R15 R0 K4 ["Input"]
      181 GETTABLEKS                       R15 R15 K6 ["Value"]
      183 SETTABLEKS                       R15 R14 K50 ["pinValue"]
      185 GETTABLEKS                       R15 R0 K39 ["InputIndex"]
      187 SETTABLEKS                       R15 R14 K51 ["pinDynamicIndex"]
      189 GETTABLEKS                       R15 R0 K60 ["IsSelected"]
      191 SETTABLEKS                       R15 R14 K52 ["selected"]
      193 CALL                             R12 2 1
      194 SETTABLEKS                       R12 R11 K41 ["RenderedPinInput"]
      196 CALL                             R8 3 1
      197 SETTABLEKS                       R8 R7 K17 ["PinChildren"]
      199 CALL                             R4 3 -1
      200 RETURN                           R4 -1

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
       41 GETTABLEKS                       R6 R0 K9 ["Components"]
       43 GETTABLEKS                       R6 R6 K10 ["NodeView"]
       45 GETTABLEKS                       R6 R6 K14 ["CompositorNodeTransition"]
       47 GETTABLEKS                       R6 R6 K15 ["RandomSequenceTransition"]
       49 CALL                             R5 1 1
       50 GETIMPORT                        R6 K5 [require]
       52 GETTABLEKS                       R7 R0 K6 ["Parent"]
       54 GETTABLEKS                       R7 R7 K16 ["React"]
       56 CALL                             R6 1 1
       57 GETIMPORT                        R7 K5 [require]
       59 GETTABLEKS                       R8 R0 K17 ["Flags"]
       61 GETTABLEKS                       R8 R8 K18 ["getEngineFeatureAnimGraphTransitionBeforeFinish"]
       63 CALL                             R7 1 1
       64 GETIMPORT                        R8 K5 [require]
       66 GETTABLEKS                       R9 R0 K17 ["Flags"]
       68 GETTABLEKS                       R9 R9 K19 ["getFFlagAnimGraphUI_AccurateInputWeights"]
       70 CALL                             R8 1 1
       71 DUPCLOSURE                       R9 K20 [PROTO_2]
       72 CAPTURE                          VAL R4
       73 CAPTURE                          VAL R6
       74 CAPTURE                          VAL R1
       75 CAPTURE                          VAL R7
       76 CAPTURE                          VAL R2
       77 CAPTURE                          VAL R8
       78 CAPTURE                          VAL R5
       79 RETURN                           R9 1
