PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["observeNodePropsById"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["GraphPayload"]
        6 GETTABLEKS                       R1 R1 K2 ["id"]
        8 CALL                             R0 1 -1
        9 RETURN                           R0 -1

PROTO_1:
        0 GETTABLEKS                       R1 R0 K0 ["Value"]
        2 GETTABLEKS                       R1 R1 K1 ["Position"]
        4 RETURN                           R1 1

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["map"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["inputs"]
        6 DUPCLOSURE                       R2 K2 [PROTO_1]
        7 CALL                             R0 2 -1
        8 RETURN                           R0 -1

PROTO_3:
        0 GETTABLEKS                       R1 R0 K0 ["Name"]
        2 RETURN                           R1 1

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["map"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["inputs"]
        6 DUPCLOSURE                       R2 K2 [PROTO_3]
        7 CALL                             R0 2 -1
        8 RETURN                           R0 -1

PROTO_5:
        0 JUMPIFNOTEQKN                    R0 K0 [0] ; [+46]
        2 GETUPVAL                         R2 0
        3 GETTABLEKS                       R2 R2 K1 ["isPropertyParameterized"]
        5 GETUPVAL                         R3 1
        6 LOADK                            R4 K2 ["Position"]
        7 CALL                             R2 2 2
        8 JUMPIFNOT                        R2 ; [+26]
        9 JUMPIFNOT                        R3 ; [+25]
       10 GETUPVAL                         R4 2
       11 JUMPIFNOT                        R4 ; [+15]
       12 GETUPVAL                         R4 3
       13 GETTABLEKS                       R4 R4 K3 ["setNodeOverride"]
       15 GETUPVAL                         R5 4
       16 GETTABLEKS                       R5 R5 K4 ["GraphPayload"]
       18 GETTABLEKS                       R5 R5 K5 ["id"]
       20 LOADK                            R6 K2 ["Position"]
       21 LOADK                            R7 K6 [""]
       22 GETTABLEKS                       R8 R1 K7 ["X"]
       24 MOVE                             R9 R3
       25 CALL                             R4 5 0
       26 JUMP                             ; [+20]
       27 GETUPVAL                         R4 5
       28 GETTABLEKS                       R4 R4 K8 ["setParameterOverrideValue"]
       30 MOVE                             R5 R3
       31 GETTABLEKS                       R6 R1 K7 ["X"]
       33 CALL                             R4 2 0
       34 JUMP                             ; [+12]
       35 GETUPVAL                         R4 4
       36 GETTABLEKS                       R4 R4 K9 ["OnPropertyChanged"]
       38 JUMPIFEQKNIL                     R4 ; [+8]
       40 GETUPVAL                         R4 4
       41 GETTABLEKS                       R4 R4 K9 ["OnPropertyChanged"]
       43 LOADK                            R5 K2 ["Position"]
       44 GETTABLEKS                       R6 R1 K7 ["X"]
       46 CALL                             R4 2 0
       47 LOADN                            R2 0
       48 JUMPIFNOTLT                      R2 R0 ; [+11]
       50 GETUPVAL                         R2 6
       51 GETTABLEKS                       R2 R2 K10 ["onInputChanged"]
       53 MOVE                             R3 R0
       54 DUPTABLE                         R4 K11 [{"Position"}]
       55 GETTABLEKS                       R5 R1 K7 ["X"]
       57 SETTABLEKS                       R5 R4 K2 ["Position"]
       59 CALL                             R2 2 0
       60 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useContext"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["ParameterOverrideContext"]
        6 GETTABLEKS                       R2 R2 K2 ["Context"]
        8 CALL                             R1 1 1
        9 GETUPVAL                         R2 0
       10 GETTABLEKS                       R2 R2 K0 ["useContext"]
       12 GETUPVAL                         R3 2
       13 GETTABLEKS                       R3 R3 K2 ["Context"]
       15 CALL                             R2 1 1
       16 GETUPVAL                         R3 0
       17 GETTABLEKS                       R3 R3 K0 ["useContext"]
       19 GETUPVAL                         R4 1
       20 GETTABLEKS                       R4 R4 K3 ["GraphContext"]
       22 GETTABLEKS                       R4 R4 K2 ["Context"]
       24 CALL                             R3 1 1
       25 GETUPVAL                         R4 3
       26 CALL                             R4 0 1
       27 GETUPVAL                         R5 4
       28 DUPTABLE                         R6 K6 [{"GraphPayload", "Default"}]
       29 GETTABLEKS                       R7 R0 K4 ["GraphPayload"]
       31 SETTABLEKS                       R7 R6 K4 ["GraphPayload"]
       33 GETUPVAL                         R7 5
       34 SETTABLEKS                       R7 R6 K5 ["Default"]
       36 CALL                             R5 1 1
       37 GETUPVAL                         R6 0
       38 GETTABLEKS                       R6 R6 K7 ["useMemo"]
       40 NEWCLOSURE                       R7 P0
       41 CAPTURE                          VAL R3
       42 CAPTURE                          VAL R0
       43 NEWTABLE                         R8 0 2
       45 GETTABLEKS                       R9 R3 K8 ["observeNodePropsById"]
       47 GETTABLEKS                       R10 R0 K4 ["GraphPayload"]
       49 GETTABLEKS                       R10 R10 K9 ["id"]
       51 SETLIST                          R8 R9 2 [1]
       53 CALL                             R6 2 1
       54 GETUPVAL                         R7 6
       55 GETTABLEKS                       R7 R7 K10 ["useSignalState"]
       57 MOVE                             R8 R6
       58 CALL                             R7 1 1
       59 GETUPVAL                         R8 0
       60 GETTABLEKS                       R8 R8 K7 ["useMemo"]
       62 NEWCLOSURE                       R9 P1
       63 CAPTURE                          UPVAL U7
       64 CAPTURE                          VAL R5
       65 NEWTABLE                         R10 0 1
       67 GETTABLEKS                       R11 R5 K11 ["inputs"]
       69 SETLIST                          R10 R11 1 [1]
       71 CALL                             R8 2 1
       72 GETUPVAL                         R9 0
       73 GETTABLEKS                       R9 R9 K7 ["useMemo"]
       75 NEWCLOSURE                       R10 P2
       76 CAPTURE                          UPVAL U7
       77 CAPTURE                          VAL R5
       78 NEWTABLE                         R11 0 1
       80 GETTABLEKS                       R12 R5 K11 ["inputs"]
       82 SETLIST                          R11 R12 1 [1]
       84 CALL                             R9 2 1
       85 GETUPVAL                         R10 1
       86 GETTABLEKS                       R10 R10 K12 ["CompositorNodeUtils"]
       88 GETTABLEKS                       R10 R10 K13 ["createPropertyHelpers"]
       90 MOVE                             R11 R0
       91 CALL                             R10 1 1
       92 GETUPVAL                         R11 0
       93 GETTABLEKS                       R11 R11 K14 ["useCallback"]
       95 NEWCLOSURE                       R12 P3
       96 CAPTURE                          UPVAL U8
       97 CAPTURE                          VAL R7
       98 CAPTURE                          VAL R4
       99 CAPTURE                          VAL R2
      100 CAPTURE                          VAL R0
      101 CAPTURE                          VAL R1
      102 CAPTURE                          VAL R5
      103 NEWTABLE                         R13 0 7
      105 MOVE                             R14 R7
      106 GETTABLEKS                       R15 R0 K4 ["GraphPayload"]
      108 GETTABLEKS                       R15 R15 K9 ["id"]
      110 MOVE                             R16 R4
      111 GETTABLEKS                       R17 R0 K15 ["OnPropertyChanged"]
      113 GETTABLEKS                       R18 R0 K16 ["PropertyLookup"]
      115 GETTABLEKS                       R19 R1 K17 ["setParameterOverrideValue"]
      117 GETTABLEKS                       R20 R2 K18 ["setNodeOverride"]
      119 SETLIST                          R13 R14 7 [1]
      121 CALL                             R11 2 1
      122 GETTABLEKS                       R14 R0 K16 ["PropertyLookup"]
      124 GETTABLEKS                       R13 R14 K20 ["Position"]
      126 ORK                              R12 R13 K19 [0]
      127 DUPTABLE                         R13 K25 [{"Property_PhaseSync", "Property_Position", "Blend1DMap", "InputPanel"}]
      128 GETTABLEKS                       R14 R10 K26 ["nextProperty"]
      130 DUPTABLE                         R15 K35 [{["Name"] = "PhaseSync", ["Label"] = "Phase Sync", ["Type"] = "Enum.AnimationNodePhaseSync", ["Value"], ["DefaultValue"]}]
      131 GETTABLEKS                       R17 R0 K16 ["PropertyLookup"]
      133 GETTABLEKS                       R16 R17 K28 ["PhaseSync"]
      135 SETTABLEKS                       R16 R15 K33 ["Value"]
      137 GETIMPORT                        R16 K39 [Enum.AnimationNodePhaseSync.Synced]
      139 SETTABLEKS                       R16 R15 K34 ["DefaultValue"]
      141 CALL                             R14 1 1
      142 SETTABLEKS                       R14 R13 K21 ["Property_PhaseSync"]
      144 GETTABLEKS                       R14 R10 K26 ["nextProperty"]
      146 DUPTABLE                         R15 K41 [{["Name"] = "Position", ["Label"] = "Position", ["Type"] = "Number", ["Value"], ["Default"] = 0}]
      147 GETTABLEKS                       R17 R0 K16 ["PropertyLookup"]
      149 GETTABLEKS                       R16 R17 K20 ["Position"]
      151 SETTABLEKS                       R16 R15 K33 ["Value"]
      153 CALL                             R14 1 1
      154 SETTABLEKS                       R14 R13 K22 ["Property_Position"]
      156 GETUPVAL                         R14 0
      157 GETTABLEKS                       R14 R14 K42 ["createElement"]
      159 GETUPVAL                         R15 9
      160 DUPTABLE                         R16 K47 [{"LayoutOrder", "OnPinDragged", "PinLabels", "Position", "Pins"}]
      161 GETTABLEKS                       R17 R10 K48 ["nextOrder"]
      163 CALL                             R17 0 1
      164 SETTABLEKS                       R17 R16 K43 ["LayoutOrder"]
      166 SETTABLEKS                       R11 R16 K44 ["OnPinDragged"]
      168 SETTABLEKS                       R9 R16 K45 ["PinLabels"]
      170 SETTABLEKS                       R12 R16 K20 ["Position"]
      172 SETTABLEKS                       R8 R16 K46 ["Pins"]
      174 CALL                             R14 2 1
      175 SETTABLEKS                       R14 R13 K23 ["Blend1DMap"]
      177 GETTABLEKS                       R14 R5 K49 ["makePropertyChild"]
      179 MOVE                             R15 R0
      180 MOVE                             R16 R10
      181 DUPTABLE                         R17 K52 [{"inputBuilder", "inputBuilderProps"}]
      182 GETUPVAL                         R18 10
      183 SETTABLEKS                       R18 R17 K50 ["inputBuilder"]
      185 NEWTABLE                         R18 0 0
      187 SETTABLEKS                       R18 R17 K51 ["inputBuilderProps"]
      189 CALL                             R14 3 1
      190 SETTABLEKS                       R14 R13 K24 ["InputPanel"]
      192 GETUPVAL                         R14 0
      193 GETTABLEKS                       R14 R14 K42 ["createElement"]
      195 GETUPVAL                         R15 1
      196 GETTABLEKS                       R15 R15 K53 ["CompositorNode"]
      198 GETTABLEKS                       R16 R10 K54 ["nodeProps"]
      200 DUPTABLE                         R17 K57 [{"ContextToolbar", "OutputPin"}]
      201 GETTABLEKS                       R18 R10 K58 ["spotlightButton"]
      203 CALL                             R18 0 1
      204 SETTABLEKS                       R18 R17 K55 ["ContextToolbar"]
      206 GETTABLEKS                       R18 R10 K59 ["outputPin"]
      208 CALL                             R18 0 1
      209 SETTABLEKS                       R18 R17 K56 ["OutputPin"]
      211 CALL                             R16 1 1
      212 MOVE                             R17 R13
      213 CALL                             R14 3 -1
      214 RETURN                           R14 -1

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
       18 GETTABLEKS                       R3 R3 K8 ["NodeGraphing"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Parent"]
       25 GETTABLEKS                       R4 R4 K9 ["React"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K5 [require]
       30 GETTABLEKS                       R5 R0 K6 ["Parent"]
       32 GETTABLEKS                       R5 R5 K10 ["SignalsReact"]
       34 CALL                             R4 1 1
       35 GETIMPORT                        R5 K5 [require]
       37 GETTABLEKS                       R6 R0 K11 ["Components"]
       39 GETTABLEKS                       R6 R6 K12 ["NodeView"]
       41 GETTABLEKS                       R6 R6 K13 ["CompositorNodeInput"]
       43 GETTABLEKS                       R6 R6 K14 ["Blend1DInput"]
       45 CALL                             R5 1 1
       46 GETIMPORT                        R6 K5 [require]
       48 GETTABLEKS                       R7 R0 K11 ["Components"]
       50 GETTABLEKS                       R7 R7 K12 ["NodeView"]
       52 GETTABLEKS                       R7 R7 K15 ["CompositorNodeProperty"]
       54 GETTABLEKS                       R7 R7 K16 ["Blend1DMap"]
       56 CALL                             R6 1 1
       57 GETIMPORT                        R7 K5 [require]
       59 GETTABLEKS                       R8 R0 K11 ["Components"]
       61 GETTABLEKS                       R8 R8 K12 ["NodeView"]
       63 GETTABLEKS                       R8 R8 K13 ["CompositorNodeInput"]
       65 GETTABLEKS                       R8 R8 K17 ["InputPanelTypes"]
       67 CALL                             R7 1 1
       68 GETIMPORT                        R8 K5 [require]
       70 GETTABLEKS                       R9 R0 K11 ["Components"]
       72 GETTABLEKS                       R9 R9 K12 ["NodeView"]
       74 GETTABLEKS                       R9 R9 K15 ["CompositorNodeProperty"]
       76 GETTABLEKS                       R9 R9 K18 ["PropertyUtils"]
       78 CALL                             R8 1 1
       79 GETIMPORT                        R9 K5 [require]
       81 GETTABLEKS                       R10 R0 K11 ["Components"]
       83 GETTABLEKS                       R10 R10 K12 ["NodeView"]
       85 GETTABLEKS                       R10 R10 K19 ["CompositorNodes"]
       87 GETTABLEKS                       R10 R10 K20 ["useInputPanelHelper"]
       89 CALL                             R9 1 1
       90 GETIMPORT                        R10 K5 [require]
       92 GETTABLEKS                       R11 R0 K21 ["Flags"]
       94 GETTABLEKS                       R11 R11 K22 ["getFFlagAnimGraphUIPerNodeParameterOverride"]
       96 CALL                             R10 1 1
       97 GETTABLEKS                       R11 R2 K23 ["NodePropertyOverrideContext"]
       99 GETIMPORT                        R12 K26 [table.freeze]
      101 DUPTABLE                         R13 K29 [{["Position"] = 0}]
      102 CALL                             R12 1 1
      103 DUPCLOSURE                       R13 K30 [PROTO_6]
      104 CAPTURE                          VAL R3
      105 CAPTURE                          VAL R2
      106 CAPTURE                          VAL R11
      107 CAPTURE                          VAL R10
      108 CAPTURE                          VAL R9
      109 CAPTURE                          VAL R12
      110 CAPTURE                          VAL R4
      111 CAPTURE                          VAL R1
      112 CAPTURE                          VAL R8
      113 CAPTURE                          VAL R6
      114 CAPTURE                          VAL R5
      115 RETURN                           R13 1
