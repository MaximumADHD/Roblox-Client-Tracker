PROTO_0:
        0 DUPTABLE                         R0 K3 [{"WaitFor", "Duration", "Curve"}]
        1 GETUPVAL                         R1 0
        2 GETTABLEKS                       R1 R1 K4 ["enum"]
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K5 ["PropertyLookup"]
        7 GETTABLEKS                       R2 R2 K6 ["DefaultWaitFor"]
        9 GETIMPORT                        R3 K10 [Enum.AnimationNodeWaitFor.Finished]
       11 CALL                             R1 2 1
       12 SETTABLEKS                       R1 R0 K0 ["WaitFor"]
       14 GETUPVAL                         R1 0
       15 GETTABLEKS                       R1 R1 K11 ["number"]
       17 GETUPVAL                         R2 1
       18 GETTABLEKS                       R2 R2 K5 ["PropertyLookup"]
       20 GETTABLEKS                       R2 R2 K12 ["DefaultTransitionDuration"]
       22 GETUPVAL                         R3 2
       23 GETTABLEKS                       R3 R3 K13 ["DEFAULT_TRANSITION"]
       25 GETTABLEKS                       R3 R3 K1 ["Duration"]
       27 CALL                             R1 2 1
       28 SETTABLEKS                       R1 R0 K1 ["Duration"]
       30 GETUPVAL                         R1 0
       31 GETTABLEKS                       R1 R1 K4 ["enum"]
       33 GETUPVAL                         R2 1
       34 GETTABLEKS                       R2 R2 K5 ["PropertyLookup"]
       36 GETTABLEKS                       R2 R2 K14 ["DefaultTransitionCurve"]
       38 GETUPVAL                         R3 2
       39 GETTABLEKS                       R3 R3 K13 ["DEFAULT_TRANSITION"]
       41 GETTABLEKS                       R3 R3 K2 ["Curve"]
       43 CALL                             R1 2 1
       44 SETTABLEKS                       R1 R0 K2 ["Curve"]
       46 GETUPVAL                         R1 3
       47 CALL                             R1 0 1
       48 JUMPIFNOT                        R1 ; [+13]
       49 GETUPVAL                         R1 0
       50 GETTABLEKS                       R1 R1 K4 ["enum"]
       52 GETUPVAL                         R2 1
       53 GETTABLEKS                       R2 R2 K5 ["PropertyLookup"]
       55 GETTABLEKS                       R2 R2 K15 ["DefaultTransitionWhen"]
       57 GETIMPORT                        R3 K17 [Enum.AnimationNodeTransitionWhen.Finished]
       59 CALL                             R1 2 1
       60 SETTABLEKS                       R1 R0 K18 ["When"]
       62 RETURN                           R0 1

PROTO_1:
        0 JUMPIFNOTEQKNIL                  R1 ; [+2]
        2 LOADB                            R3 0 +1
        3 LOADB                            R3 1
        4 FASTCALL2K                       ASSERT R3 K0 ; [+4]
        6 LOADK                            R4 K0 ["Bad newValue"]
        7 GETIMPORT                        R2 K2 [assert]
        9 CALL                             R2 2 0
       10 GETUPVAL                         R2 0
       11 GETTABLEKS                       R2 R2 K3 ["OnPropertyChanged"]
       13 JUMPIFNOT                        R2 ; [+35]
       14 GETUPVAL                         R2 0
       15 GETTABLEKS                       R2 R2 K3 ["OnPropertyChanged"]
       17 LOADK                            R3 K4 ["DefaultWaitFor"]
       18 GETTABLEKS                       R4 R1 K5 ["WaitFor"]
       20 CALL                             R2 2 0
       21 GETUPVAL                         R2 0
       22 GETTABLEKS                       R2 R2 K3 ["OnPropertyChanged"]
       24 LOADK                            R3 K6 ["DefaultTransitionDuration"]
       25 GETTABLEKS                       R4 R1 K7 ["Duration"]
       27 CALL                             R2 2 0
       28 GETUPVAL                         R2 0
       29 GETTABLEKS                       R2 R2 K3 ["OnPropertyChanged"]
       31 LOADK                            R3 K8 ["DefaultTransitionCurve"]
       32 GETTABLEKS                       R4 R1 K9 ["Curve"]
       34 CALL                             R2 2 0
       35 GETUPVAL                         R2 1
       36 CALL                             R2 0 1
       37 JUMPIFNOT                        R2 ; [+11]
       38 GETTABLEKS                       R2 R1 K10 ["When"]
       40 JUMPIFEQKNIL                     R2 ; [+8]
       42 GETUPVAL                         R2 0
       43 GETTABLEKS                       R2 R2 K3 ["OnPropertyChanged"]
       45 LOADK                            R3 K11 ["DefaultTransitionWhen"]
       46 GETTABLEKS                       R4 R1 K10 ["When"]
       48 CALL                             R2 2 0
       49 RETURN                           R0 0

PROTO_2:
        0 JUMPIFNOTEQKN                    R0 K0 [0] ; [+10]
        2 GETUPVAL                         R1 0
        3 LOADK                            R3 K1 ["Common"]
        4 LOADK                            R4 K2 ["AnimationEditor"]
        5 LOADK                            R5 K3 ["Property"]
        6 LOADK                            R6 K4 ["Infinity"]
        7 NAMECALL                         R1 R1 K5 ["getExternalText"]
        9 CALL                             R1 5 -1
       10 RETURN                           R1 -1
       11 FASTCALL1                        TOSTRING R0 ; [+3]
       12 MOVE                             R2 R0
       13 GETIMPORT                        R1 K7 [tostring]
       15 CALL                             R1 1 1
       16 RETURN                           R1 1

PROTO_3:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["ContextServices"]
        3 GETTABLEKS                       R1 R1 K1 ["Localization"]
        5 GETTABLEKS                       R1 R1 K2 ["use"]
        7 CALL                             R1 0 1
        8 GETUPVAL                         R2 1
        9 DUPTABLE                         R3 K6 [{"GraphPayload", "Default", "TransitionFields"}]
       10 GETTABLEKS                       R4 R0 K3 ["GraphPayload"]
       12 SETTABLEKS                       R4 R3 K3 ["GraphPayload"]
       14 GETUPVAL                         R4 2
       15 SETTABLEKS                       R4 R3 K4 ["Default"]
       17 GETUPVAL                         R5 3
       18 CALL                             R5 0 1
       19 JUMPIFNOT                        R5 ; [+2]
       20 GETUPVAL                         R4 4
       21 JUMP                             ; [+1]
       22 GETUPVAL                         R4 5
       23 SETTABLEKS                       R4 R3 K5 ["TransitionFields"]
       25 CALL                             R2 1 1
       26 GETUPVAL                         R3 6
       27 GETTABLEKS                       R3 R3 K7 ["useMemo"]
       29 NEWCLOSURE                       R4 P0
       30 CAPTURE                          UPVAL U7
       31 CAPTURE                          VAL R0
       32 CAPTURE                          UPVAL U8
       33 CAPTURE                          UPVAL U3
       34 NEWTABLE                         R5 0 4
       36 GETTABLEKS                       R6 R0 K8 ["PropertyLookup"]
       38 GETTABLEKS                       R6 R6 K9 ["DefaultWaitFor"]
       40 GETTABLEKS                       R7 R0 K8 ["PropertyLookup"]
       42 GETTABLEKS                       R7 R7 K10 ["DefaultTransitionDuration"]
       44 GETTABLEKS                       R8 R0 K8 ["PropertyLookup"]
       46 GETTABLEKS                       R8 R8 K11 ["DefaultTransitionCurve"]
       48 GETTABLEKS                       R9 R0 K8 ["PropertyLookup"]
       50 GETTABLEKS                       R9 R9 K12 ["DefaultTransitionWhen"]
       52 SETLIST                          R5 R6 4 [1]
       54 CALL                             R3 2 1
       55 GETUPVAL                         R4 6
       56 GETTABLEKS                       R4 R4 K13 ["useCallback"]
       58 NEWCLOSURE                       R5 P1
       59 CAPTURE                          VAL R0
       60 CAPTURE                          UPVAL U3
       61 NEWTABLE                         R6 0 1
       63 GETTABLEKS                       R7 R0 K14 ["OnPropertyChanged"]
       65 SETLIST                          R6 R7 1 [1]
       67 CALL                             R4 2 1
       68 GETUPVAL                         R5 9
       69 GETTABLEKS                       R5 R5 K15 ["CompositorNodeUtils"]
       71 GETTABLEKS                       R5 R5 K16 ["createPropertyHelpers"]
       73 MOVE                             R6 R0
       74 CALL                             R5 1 1
       75 DUPTABLE                         R6 K21 [{"Property_State", "Property_LoopCount", "Property_DefaultTransition", "InputPanel"}]
       76 GETTABLEKS                       R7 R5 K22 ["nextProperty"]
       78 DUPTABLE                         R8 K34 [{["Name"] = "State", ["Label"] = "State", ["Type"] = "String", ["Value"], ["DefaultValue"] = "", ["IsDisabled"] = True, ["HidePin"] = True}]
       79 GETTABLEKS                       R10 R0 K35 ["StateLookup"]
       81 GETTABLEKS                       R9 R10 K24 ["State"]
       83 SETTABLEKS                       R9 R8 K28 ["Value"]
       85 CALL                             R7 1 1
       86 SETTABLEKS                       R7 R6 K17 ["Property_State"]
       88 GETTABLEKS                       R7 R5 K22 ["nextProperty"]
       90 DUPTABLE                         R8 K43 [{["Name"] = "LoopCount", ["Label"] = "Loop Count", ["Type"] = "Number", ["Value"], ["DefaultValue"] = 0, ["Step"], ["Precision"], ["ExtraProps"]}]
       91 GETTABLEKS                       R10 R0 K8 ["PropertyLookup"]
       93 GETTABLEKS                       R9 R10 K36 ["LoopCount"]
       95 SETTABLEKS                       R9 R8 K28 ["Value"]
       97 GETUPVAL                         R9 8
       98 GETTABLEKS                       R9 R9 K44 ["NUMBER_STEP"]
      100 GETTABLEKS                       R9 R9 K45 ["Integer"]
      102 SETTABLEKS                       R9 R8 K40 ["Step"]
      104 GETUPVAL                         R9 8
      105 GETTABLEKS                       R9 R9 K46 ["NUMBER_PRECISION"]
      107 GETTABLEKS                       R9 R9 K45 ["Integer"]
      109 SETTABLEKS                       R9 R8 K41 ["Precision"]
      111 DUPTABLE                         R9 K49 [{["FormatAsString"], ["Minimum"] = 0}]
      112 NEWCLOSURE                       R10 P2
      113 CAPTURE                          VAL R1
      114 SETTABLEKS                       R10 R9 K47 ["FormatAsString"]
      116 SETTABLEKS                       R9 R8 K42 ["ExtraProps"]
      118 CALL                             R7 1 1
      119 SETTABLEKS                       R7 R6 K18 ["Property_LoopCount"]
      121 GETTABLEKS                       R7 R5 K22 ["nextProperty"]
      123 DUPTABLE                         R8 K53 [{["Name"] = "DefaultTransition", ["Label"], ["Type"] = "Transition", ["Value"], ["HidePin"] = True, ["ExtraProps"], ["OnChanged"]}]
      124 GETUPVAL                         R10 10
      125 JUMPIFNOT                        R10 ; [+8]
      126 LOADK                            R11 K54 ["Common"]
      127 LOADK                            R12 K55 ["AnimationEditor"]
      128 LOADK                            R13 K56 ["Properties"]
      129 LOADK                            R14 K50 ["DefaultTransition"]
      130 NAMECALL                         R9 R1 K57 ["getExternalText"]
      132 CALL                             R9 5 1
      133 JUMP                             ; [+1]
      134 LOADK                            R9 K58 ["Default Transition"]
      135 SETTABLEKS                       R9 R8 K25 ["Label"]
      137 SETTABLEKS                       R3 R8 K28 ["Value"]
      139 DUPTABLE                         R9 K63 [{["TransitionBuilder"], ["AllowReset"] = False, ["HideWeight"] = True}]
      140 GETUPVAL                         R10 11
      141 SETTABLEKS                       R10 R9 K59 ["TransitionBuilder"]
      143 SETTABLEKS                       R9 R8 K42 ["ExtraProps"]
      145 SETTABLEKS                       R4 R8 K52 ["OnChanged"]
      147 CALL                             R7 1 1
      148 SETTABLEKS                       R7 R6 K19 ["Property_DefaultTransition"]
      150 GETTABLEKS                       R7 R2 K64 ["makePropertyChild"]
      152 MOVE                             R8 R0
      153 MOVE                             R9 R5
      154 DUPTABLE                         R10 K67 [{"inputBuilder", "inputBuilderProps"}]
      155 GETUPVAL                         R11 12
      156 SETTABLEKS                       R11 R10 K65 ["inputBuilder"]
      158 DUPTABLE                         R11 K68 [{"DefaultTransition"}]
      159 SETTABLEKS                       R3 R11 K50 ["DefaultTransition"]
      161 SETTABLEKS                       R11 R10 K66 ["inputBuilderProps"]
      163 CALL                             R7 3 1
      164 SETTABLEKS                       R7 R6 K20 ["InputPanel"]
      166 GETUPVAL                         R7 6
      167 GETTABLEKS                       R7 R7 K69 ["createElement"]
      169 GETUPVAL                         R8 9
      170 GETTABLEKS                       R8 R8 K70 ["CompositorNode"]
      172 GETTABLEKS                       R9 R5 K71 ["nodeProps"]
      174 DUPTABLE                         R10 K74 [{"ContextToolbar", "OutputPin"}]
      175 GETTABLEKS                       R11 R5 K75 ["spotlightButton"]
      177 CALL                             R11 0 1
      178 SETTABLEKS                       R11 R10 K72 ["ContextToolbar"]
      180 GETTABLEKS                       R11 R5 K76 ["outputPin"]
      182 CALL                             R11 0 1
      183 SETTABLEKS                       R11 R10 K73 ["OutputPin"]
      185 CALL                             R9 1 1
      186 MOVE                             R10 R6
      187 CALL                             R7 3 -1
      188 RETURN                           R7 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AnimationEditor"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Util"]
       11 GETTABLEKS                       R2 R2 K7 ["Constants"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Util"]
       18 GETTABLEKS                       R3 R3 K8 ["ExpectType"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K9 ["Flags"]
       25 GETTABLEKS                       R4 R4 K10 ["FFlagAnimGraphUI_ImprovedTranslations"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K5 [require]
       30 GETTABLEKS                       R5 R0 K11 ["Parent"]
       32 GETTABLEKS                       R5 R5 K12 ["Framework"]
       34 CALL                             R4 1 1
       35 GETIMPORT                        R5 K5 [require]
       37 GETTABLEKS                       R6 R0 K13 ["Components"]
       39 GETTABLEKS                       R6 R6 K14 ["NodeView"]
       41 GETTABLEKS                       R6 R6 K15 ["CompositorNodeInput"]
       43 GETTABLEKS                       R6 R6 K16 ["InputPanelTypes"]
       45 CALL                             R5 1 1
       46 GETIMPORT                        R6 K5 [require]
       48 GETTABLEKS                       R7 R0 K11 ["Parent"]
       50 GETTABLEKS                       R7 R7 K17 ["NodeGraphing"]
       52 CALL                             R6 1 1
       53 GETIMPORT                        R7 K5 [require]
       55 GETTABLEKS                       R8 R0 K11 ["Parent"]
       57 GETTABLEKS                       R8 R8 K18 ["React"]
       59 CALL                             R7 1 1
       60 GETIMPORT                        R8 K5 [require]
       62 GETTABLEKS                       R9 R0 K13 ["Components"]
       64 GETTABLEKS                       R9 R9 K14 ["NodeView"]
       66 GETTABLEKS                       R9 R9 K15 ["CompositorNodeInput"]
       68 GETTABLEKS                       R9 R9 K19 ["SequenceInput"]
       70 CALL                             R8 1 1
       71 GETIMPORT                        R9 K5 [require]
       73 GETTABLEKS                       R10 R0 K13 ["Components"]
       75 GETTABLEKS                       R10 R10 K14 ["NodeView"]
       77 GETTABLEKS                       R10 R10 K20 ["CompositorNodeTransition"]
       79 GETTABLEKS                       R10 R10 K21 ["SequenceTransition"]
       81 CALL                             R9 1 1
       82 GETIMPORT                        R10 K5 [require]
       84 GETTABLEKS                       R11 R0 K13 ["Components"]
       86 GETTABLEKS                       R11 R11 K14 ["NodeView"]
       88 GETTABLEKS                       R11 R11 K22 ["CompositorNodes"]
       90 GETTABLEKS                       R11 R11 K23 ["useInputPanelHelper"]
       92 CALL                             R10 1 1
       93 GETIMPORT                        R11 K5 [require]
       95 GETTABLEKS                       R12 R0 K9 ["Flags"]
       97 GETTABLEKS                       R12 R12 K24 ["getEngineFeatureAnimGraphTransitionBeforeFinish"]
       99 CALL                             R11 1 1
      100 GETIMPORT                        R12 K27 [table.freeze]
      102 DUPTABLE                         R13 K30 [{["WaitForTrigger"] = False}]
      103 CALL                             R12 1 1
      104 GETIMPORT                        R13 K27 [table.freeze]
      106 NEWTABLE                         R14 0 3
      108 LOADK                            R15 K31 ["WaitFor"]
      109 LOADK                            R16 K32 ["Duration"]
      110 LOADK                            R17 K33 ["Curve"]
      111 SETLIST                          R14 R15 3 [1]
      113 CALL                             R13 1 1
      114 GETIMPORT                        R14 K27 [table.freeze]
      116 NEWTABLE                         R15 0 4
      118 LOADK                            R16 K31 ["WaitFor"]
      119 LOADK                            R17 K32 ["Duration"]
      120 LOADK                            R18 K33 ["Curve"]
      121 LOADK                            R19 K34 ["When"]
      122 SETLIST                          R15 R16 4 [1]
      124 CALL                             R14 1 1
      125 DUPCLOSURE                       R15 K35 [PROTO_3]
      126 CAPTURE                          VAL R4
      127 CAPTURE                          VAL R10
      128 CAPTURE                          VAL R12
      129 CAPTURE                          VAL R11
      130 CAPTURE                          VAL R14
      131 CAPTURE                          VAL R13
      132 CAPTURE                          VAL R7
      133 CAPTURE                          VAL R2
      134 CAPTURE                          VAL R1
      135 CAPTURE                          VAL R6
      136 CAPTURE                          VAL R3
      137 CAPTURE                          VAL R9
      138 CAPTURE                          VAL R8
      139 RETURN                           R15 1
