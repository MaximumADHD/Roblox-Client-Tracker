PROTO_0:
        0 GETTABLEKS                       R2 R0 K0 ["Label"]
        2 GETUPVAL                         R3 0
        3 GETTABLEKS                       R3 R3 K1 ["NEW_INPUT"]
        5 JUMPIFNOTEQ                      R2 R3 ; [+3]
        7 LOADK                            R1 K2 ["<New Input>"]
        8 JUMP                             ; [+6]
        9 GETTABLEKS                       R2 R0 K0 ["Label"]
       11 FASTCALL1                        TOSTRING R2 ; [+2]
       12 GETIMPORT                        R1 K4 [tostring]
       14 CALL                             R1 1 1
       15 GETUPVAL                         R2 1
       16 GETTABLEKS                       R2 R2 K5 ["useContext"]
       18 GETUPVAL                         R3 2
       19 GETTABLEKS                       R3 R3 K6 ["Context"]
       21 CALL                             R2 1 1
       22 GETUPVAL                         R3 1
       23 GETTABLEKS                       R3 R3 K5 ["useContext"]
       25 GETUPVAL                         R4 3
       26 GETTABLEKS                       R4 R4 K6 ["Context"]
       28 CALL                             R3 1 1
       29 GETTABLEKS                       R4 R2 K7 ["isPreviewEnabled"]
       31 JUMPIF                           R4 ; [+2]
       32 GETTABLEKS                       R4 R3 K8 ["isPreviewRunning"]
       34 GETUPVAL                         R5 4
       35 GETTABLEKS                       R5 R5 K9 ["useSignalState"]
       37 GETUPVAL                         R6 5
       38 GETTABLEKS                       R6 R6 K10 ["useObserveInputWeight"]
       40 GETUPVAL                         R8 6
       41 CALL                             R8 0 1
       42 JUMPIFNOT                        R8 ; [+7]
       43 GETTABLEKS                       R8 R0 K11 ["HideWeight"]
       45 JUMPIF                           R8 ; [+4]
       46 JUMPIFNOT                        R4 ; [+3]
       47 GETTABLEKS                       R7 R0 K12 ["NodeId"]
       49 JUMP                             ; [+1]
       50 LOADNIL                          R7
       51 GETTABLEKS                       R8 R0 K13 ["Input"]
       53 GETTABLEKS                       R8 R8 K14 ["Name"]
       55 CALL                             R6 2 -1
       56 CALL                             R5 -1 1
       57 JUMPIFEQKNIL                     R5 ; [+3]
       59 MOVE                             R6 R5
       60 JUMP                             ; [+4]
       61 GETTABLEKS                       R6 R0 K13 ["Input"]
       63 GETTABLEKS                       R6 R6 K15 ["Weight"]
       65 JUMPIFEQKNIL                     R6 ; [+13]
       67 GETTABLEKS                       R7 R0 K16 ["ClampWeight"]
       69 JUMPIFNOT                        R7 ; [+9]
       70 LOADN                            R9 0
       71 LOADN                            R10 1
       72 FASTCALL3                        MATH_CLAMP R6 R9 R10
       74 MOVE                             R8 R6
       75 GETIMPORT                        R7 K19 [math.clamp]
       77 CALL                             R7 3 1
       78 MOVE                             R6 R7
       79 GETUPVAL                         R7 1
       80 GETTABLEKS                       R7 R7 K20 ["createElement"]
       82 GETUPVAL                         R8 7
       83 GETTABLEKS                       R8 R8 K21 ["View"]
       85 DUPTABLE                         R9 K25 [{["tag"] = "row flex-x-between align-y-center gap-small size-full-700 auto-y padding-x-small", ["LayoutOrder"]}]
       86 GETTABLEKS                       R10 R0 K24 ["LayoutOrder"]
       88 SETTABLEKS                       R10 R9 K24 ["LayoutOrder"]
       90 DUPTABLE                         R10 K28 [{"InputLabelWeight", "PinChildren"}]
       91 GETUPVAL                         R11 1
       92 GETTABLEKS                       R11 R11 K20 ["createElement"]
       94 GETUPVAL                         R12 8
       95 DUPTABLE                         R13 K31 [{["Name"], [2], ["Weight"], ["HideWeight"], ["OnRename"], ["LayoutOrder"] = 1}]
       96 GETTABLEKS                       R14 R0 K13 ["Input"]
       98 GETTABLEKS                       R14 R14 K14 ["Name"]
      100 SETTABLEKS                       R14 R13 K14 ["Name"]
      102 GETTABLEKS                       R14 R0 K0 ["Label"]
      104 SETTABLEKS                       R14 R13 K0 ["Label"]
      106 SETTABLEKS                       R6 R13 K15 ["Weight"]
      108 GETTABLEKS                       R14 R0 K11 ["HideWeight"]
      110 SETTABLEKS                       R14 R13 K11 ["HideWeight"]
      112 GETTABLEKS                       R14 R0 K29 ["OnRename"]
      114 SETTABLEKS                       R14 R13 K29 ["OnRename"]
      116 CALL                             R11 2 1
      117 SETTABLEKS                       R11 R10 K26 ["InputLabelWeight"]
      119 GETUPVAL                         R11 1
      120 GETTABLEKS                       R11 R11 K20 ["createElement"]
      122 LOADK                            R12 K32 ["Folder"]
      123 NEWTABLE                         R13 0 0
      125 DUPTABLE                         R14 K34 [{"RenderedPinInput"}]
      126 GETUPVAL                         R15 1
      127 GETTABLEKS                       R15 R15 K20 ["createElement"]
      129 GETUPVAL                         R16 9
      130 GETTABLEKS                       R16 R16 K35 ["RenderedCompositorPin"]
      132 DUPTABLE                         R17 K44 [{["Position"], ["pinSide"] = "Input", ["pinDataType"], ["pinNodeId"], ["pinName"], ["pinInputId"], ["pinValue"], ["debugDisplayName"]}]
      133 GETIMPORT                        R18 K47 [UDim2.fromOffset]
      135 LOADN                            R19 -21
      136 LOADN                            R20 14
      137 CALL                             R18 2 1
      138 SETTABLEKS                       R18 R17 K36 ["Position"]
      140 GETUPVAL                         R18 9
      141 GETTABLEKS                       R18 R18 K48 ["DEFAULT_PIN_DATA_TYPE"]
      143 SETTABLEKS                       R18 R17 K38 ["pinDataType"]
      145 GETTABLEKS                       R18 R0 K12 ["NodeId"]
      147 SETTABLEKS                       R18 R17 K39 ["pinNodeId"]
      149 GETTABLEKS                       R18 R0 K13 ["Input"]
      151 GETTABLEKS                       R18 R18 K14 ["Name"]
      153 SETTABLEKS                       R18 R17 K40 ["pinName"]
      155 GETTABLEKS                       R18 R0 K13 ["Input"]
      157 GETTABLEKS                       R18 R18 K49 ["InputId"]
      159 SETTABLEKS                       R18 R17 K41 ["pinInputId"]
      161 GETTABLEKS                       R18 R0 K13 ["Input"]
      163 GETTABLEKS                       R18 R18 K50 ["Value"]
      165 SETTABLEKS                       R18 R17 K42 ["pinValue"]
      167 SETTABLEKS                       R1 R17 K43 ["debugDisplayName"]
      169 CALL                             R15 2 1
      170 SETTABLEKS                       R15 R14 K33 ["RenderedPinInput"]
      172 CALL                             R11 3 1
      173 SETTABLEKS                       R11 R10 K27 ["PinChildren"]
      175 CALL                             R7 3 -1
      176 RETURN                           R7 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AnimationEditor"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Components"]
       11 GETTABLEKS                       R2 R2 K7 ["NodeView"]
       13 GETTABLEKS                       R2 R2 K8 ["CompositorNodes"]
       15 GETTABLEKS                       R2 R2 K9 ["CompositorStateUtils"]
       17 CALL                             R1 1 1
       18 GETIMPORT                        R2 K5 [require]
       20 GETTABLEKS                       R3 R0 K10 ["Parent"]
       22 GETTABLEKS                       R3 R3 K11 ["Foundation"]
       24 CALL                             R2 1 1
       25 GETIMPORT                        R3 K5 [require]
       27 GETTABLEKS                       R4 R0 K12 ["Contexts"]
       29 GETTABLEKS                       R4 R4 K13 ["GraphPlayedContext"]
       31 CALL                             R3 1 1
       32 GETIMPORT                        R4 K5 [require]
       34 GETTABLEKS                       R5 R0 K6 ["Components"]
       36 GETTABLEKS                       R5 R5 K7 ["NodeView"]
       38 GETTABLEKS                       R5 R5 K14 ["CompositorNodeInput"]
       40 GETTABLEKS                       R5 R5 K15 ["InputLabelWeight"]
       42 CALL                             R4 1 1
       43 GETIMPORT                        R5 K5 [require]
       45 GETTABLEKS                       R6 R0 K6 ["Components"]
       47 GETTABLEKS                       R6 R6 K7 ["NodeView"]
       49 GETTABLEKS                       R6 R6 K14 ["CompositorNodeInput"]
       51 GETTABLEKS                       R6 R6 K16 ["InputPanelTypes"]
       53 CALL                             R5 1 1
       54 GETIMPORT                        R6 K5 [require]
       56 GETTABLEKS                       R7 R0 K10 ["Parent"]
       58 GETTABLEKS                       R7 R7 K17 ["NodeGraphing"]
       60 CALL                             R6 1 1
       61 GETIMPORT                        R7 K5 [require]
       63 GETTABLEKS                       R8 R0 K12 ["Contexts"]
       65 GETTABLEKS                       R8 R8 K18 ["PlayStateContext"]
       67 CALL                             R7 1 1
       68 GETIMPORT                        R8 K5 [require]
       70 GETTABLEKS                       R9 R0 K10 ["Parent"]
       72 GETTABLEKS                       R9 R9 K19 ["React"]
       74 CALL                             R8 1 1
       75 GETIMPORT                        R9 K5 [require]
       77 GETTABLEKS                       R10 R0 K10 ["Parent"]
       79 GETTABLEKS                       R10 R10 K20 ["SignalsReact"]
       81 CALL                             R9 1 1
       82 GETIMPORT                        R10 K5 [require]
       84 GETTABLEKS                       R11 R0 K10 ["Parent"]
       86 GETTABLEKS                       R11 R11 K21 ["Symbol"]
       88 CALL                             R10 1 1
       89 GETIMPORT                        R11 K5 [require]
       91 GETTABLEKS                       R12 R0 K22 ["Flags"]
       93 GETTABLEKS                       R12 R12 K23 ["getFFlagAnimGraphUI_AccurateInputWeights"]
       95 CALL                             R11 1 1
       96 DUPCLOSURE                       R12 K24 [PROTO_0]
       97 CAPTURE                          VAL R5
       98 CAPTURE                          VAL R8
       99 CAPTURE                          VAL R7
      100 CAPTURE                          VAL R3
      101 CAPTURE                          VAL R9
      102 CAPTURE                          VAL R1
      103 CAPTURE                          VAL R11
      104 CAPTURE                          VAL R2
      105 CAPTURE                          VAL R4
      106 CAPTURE                          VAL R6
      107 RETURN                           R12 1
