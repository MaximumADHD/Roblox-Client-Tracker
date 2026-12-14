PROTO_0:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["OnChanged"]
        3 JUMPIFEQKNIL                     R2 ; [+22]
        5 GETUPVAL                         R2 0
        6 GETTABLEKS                       R2 R2 K0 ["OnChanged"]
        8 GETUPVAL                         R3 1
        9 GETTABLEKS                       R3 R3 K1 ["join"]
       11 GETUPVAL                         R4 0
       12 GETTABLEKS                       R4 R4 K2 ["Input"]
       14 GETTABLEKS                       R4 R4 K3 ["Value"]
       16 DUPTABLE                         R5 K5 [{"Transition"}]
       17 MOVE                             R6 R1
       18 JUMPIF                           R6 ; [+3]
       19 GETUPVAL                         R6 1
       20 GETTABLEKS                       R6 R6 K6 ["None"]
       22 SETTABLEKS                       R6 R5 K4 ["Transition"]
       24 CALL                             R3 2 -1
       25 CALL                             R2 -1 0
       26 RETURN                           R0 0

PROTO_1:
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
       23 GETTABLEKS                       R3 R3 K5 ["createElement"]
       25 GETUPVAL                         R4 3
       26 GETTABLEKS                       R4 R4 K6 ["View"]
       28 DUPTABLE                         R5 K10 [{["tag"] = "col gap-small size-full-700 auto-y", ["LayoutOrder"]}]
       29 GETTABLEKS                       R6 R0 K9 ["LayoutOrder"]
       31 SETTABLEKS                       R6 R5 K9 ["LayoutOrder"]
       33 DUPTABLE                         R6 K13 [{"Transition", "PinChildren"}]
       34 GETTABLEKS                       R7 R1 K14 ["nextProperty"]
       36 DUPTABLE                         R8 K21 [{["Name"] = "Transition", ["Label"], ["Type"] = "Transition", ["Value"], ["DefaultValue"], ["OnChanged"], ["ExtraProps"]}]
       37 GETTABLEKS                       R9 R0 K4 ["Input"]
       39 GETTABLEKS                       R9 R9 K22 ["ConnectedNodeName"]
       41 SETTABLEKS                       R9 R8 K16 ["Label"]
       43 GETTABLEKS                       R9 R0 K4 ["Input"]
       45 GETTABLEKS                       R9 R9 K18 ["Value"]
       47 GETTABLEKS                       R9 R9 K11 ["Transition"]
       49 SETTABLEKS                       R9 R8 K18 ["Value"]
       51 GETTABLEKS                       R9 R0 K23 ["InputBuilderProps"]
       53 GETTABLEKS                       R9 R9 K24 ["DefaultTransition"]
       55 SETTABLEKS                       R9 R8 K19 ["DefaultValue"]
       57 SETTABLEKS                       R2 R8 K3 ["OnChanged"]
       59 DUPTABLE                         R9 K32 [{"Weight", "TransitionBuilder", "IsHovered", "OnDelete", "OnRename", "InputName", "HasDuplicateName"}]
       60 GETUPVAL                         R11 4
       61 CALL                             R11 0 1
       62 JUMPIFNOT                        R11 ; [+5]
       63 GETTABLEKS                       R10 R0 K4 ["Input"]
       65 GETTABLEKS                       R10 R10 K25 ["Weight"]
       67 JUMP                             ; [+1]
       68 LOADNIL                          R10
       69 SETTABLEKS                       R10 R9 K25 ["Weight"]
       71 GETUPVAL                         R10 5
       72 SETTABLEKS                       R10 R9 K26 ["TransitionBuilder"]
       74 GETTABLEKS                       R10 R0 K27 ["IsHovered"]
       76 SETTABLEKS                       R10 R9 K27 ["IsHovered"]
       78 GETTABLEKS                       R10 R0 K28 ["OnDelete"]
       80 SETTABLEKS                       R10 R9 K28 ["OnDelete"]
       82 GETTABLEKS                       R10 R0 K29 ["OnRename"]
       84 SETTABLEKS                       R10 R9 K29 ["OnRename"]
       86 GETTABLEKS                       R10 R0 K4 ["Input"]
       88 GETTABLEKS                       R10 R10 K15 ["Name"]
       90 SETTABLEKS                       R10 R9 K30 ["InputName"]
       92 GETTABLEKS                       R10 R0 K31 ["HasDuplicateName"]
       94 SETTABLEKS                       R10 R9 K31 ["HasDuplicateName"]
       96 SETTABLEKS                       R9 R8 K20 ["ExtraProps"]
       98 CALL                             R7 1 1
       99 SETTABLEKS                       R7 R6 K11 ["Transition"]
      101 GETUPVAL                         R7 1
      102 GETTABLEKS                       R7 R7 K5 ["createElement"]
      104 LOADK                            R8 K33 ["Folder"]
      105 NEWTABLE                         R9 0 0
      107 DUPTABLE                         R10 K35 [{"RenderedPinInput"}]
      108 GETUPVAL                         R11 1
      109 GETTABLEKS                       R11 R11 K5 ["createElement"]
      111 GETUPVAL                         R12 0
      112 GETTABLEKS                       R12 R12 K36 ["RenderedCompositorPin"]
      114 DUPTABLE                         R13 K45 [{["Position"], ["pinSide"] = "Input", ["pinDataType"], ["pinNodeId"], ["pinName"], ["pinInputId"], ["pinValue"], ["selected"]}]
      115 GETIMPORT                        R14 K48 [UDim2.fromOffset]
      117 LOADN                            R15 -13
      118 LOADN                            R16 14
      119 CALL                             R14 2 1
      120 SETTABLEKS                       R14 R13 K37 ["Position"]
      122 GETUPVAL                         R14 0
      123 GETTABLEKS                       R14 R14 K49 ["DEFAULT_PIN_DATA_TYPE"]
      125 SETTABLEKS                       R14 R13 K39 ["pinDataType"]
      127 GETTABLEKS                       R14 R0 K50 ["NodeId"]
      129 SETTABLEKS                       R14 R13 K40 ["pinNodeId"]
      131 GETTABLEKS                       R14 R0 K4 ["Input"]
      133 GETTABLEKS                       R14 R14 K15 ["Name"]
      135 SETTABLEKS                       R14 R13 K41 ["pinName"]
      137 GETTABLEKS                       R14 R0 K4 ["Input"]
      139 GETTABLEKS                       R14 R14 K51 ["InputId"]
      141 SETTABLEKS                       R14 R13 K42 ["pinInputId"]
      143 GETTABLEKS                       R14 R0 K4 ["Input"]
      145 GETTABLEKS                       R14 R14 K18 ["Value"]
      147 SETTABLEKS                       R14 R13 K43 ["pinValue"]
      149 GETTABLEKS                       R14 R0 K52 ["IsSelected"]
      151 SETTABLEKS                       R14 R13 K44 ["selected"]
      153 CALL                             R11 2 1
      154 SETTABLEKS                       R11 R10 K34 ["RenderedPinInput"]
      156 CALL                             R7 3 1
      157 SETTABLEKS                       R7 R6 K12 ["PinChildren"]
      159 CALL                             R3 3 -1
      160 RETURN                           R3 -1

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
       54 GETTABLEKS                       R7 R7 K16 ["SelectTransition"]
       56 CALL                             R6 1 1
       57 GETIMPORT                        R7 K5 [require]
       59 GETTABLEKS                       R8 R0 K17 ["Flags"]
       61 GETTABLEKS                       R8 R8 K18 ["getFFlagAnimGraphUI_AccurateInputWeights"]
       63 CALL                             R7 1 1
       64 DUPCLOSURE                       R8 K19 [PROTO_1]
       65 CAPTURE                          VAL R4
       66 CAPTURE                          VAL R5
       67 CAPTURE                          VAL R1
       68 CAPTURE                          VAL R2
       69 CAPTURE                          VAL R7
       70 CAPTURE                          VAL R6
       71 RETURN                           R8 1
