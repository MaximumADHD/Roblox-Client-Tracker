PROTO_0:
        0 DUPTABLE                         R0 K2 [{"Duration", "Curve"}]
        1 GETUPVAL                         R1 0
        2 GETTABLEKS                       R1 R1 K3 ["number"]
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K4 ["PropertyLookup"]
        7 GETTABLEKS                       R2 R2 K5 ["DefaultTransitionDuration"]
        9 GETUPVAL                         R3 2
       10 GETTABLEKS                       R3 R3 K6 ["DEFAULT_TRANSITION"]
       12 GETTABLEKS                       R3 R3 K0 ["Duration"]
       14 CALL                             R1 2 1
       15 SETTABLEKS                       R1 R0 K0 ["Duration"]
       17 GETUPVAL                         R1 0
       18 GETTABLEKS                       R1 R1 K7 ["enum"]
       20 GETUPVAL                         R2 1
       21 GETTABLEKS                       R2 R2 K4 ["PropertyLookup"]
       23 GETTABLEKS                       R2 R2 K8 ["DefaultTransitionCurve"]
       25 GETUPVAL                         R3 2
       26 GETTABLEKS                       R3 R3 K6 ["DEFAULT_TRANSITION"]
       28 GETTABLEKS                       R3 R3 K1 ["Curve"]
       30 CALL                             R1 2 1
       31 SETTABLEKS                       R1 R0 K1 ["Curve"]
       33 GETUPVAL                         R1 3
       34 CALL                             R1 0 1
       35 JUMPIFNOT                        R1 ; [+13]
       36 GETUPVAL                         R1 0
       37 GETTABLEKS                       R1 R1 K7 ["enum"]
       39 GETUPVAL                         R2 1
       40 GETTABLEKS                       R2 R2 K4 ["PropertyLookup"]
       42 GETTABLEKS                       R2 R2 K9 ["DefaultTransitionWhen"]
       44 GETIMPORT                        R3 K13 [Enum.AnimationNodeTransitionWhen.Finished]
       46 CALL                             R1 2 1
       47 SETTABLEKS                       R1 R0 K14 ["When"]
       49 RETURN                           R0 1

PROTO_1:
        0 JUMPIFNOTEQKNIL                  R1 ; [+2]
        2 LOADB                            R3 0 +1
        3 LOADB                            R3 1
        4 FASTCALL2K                       ASSERT R3 K0 ; [+4]
        6 LOADK                            R4 K0 ["newValue. must be a random sequence transition"]
        7 GETIMPORT                        R2 K2 [assert]
        9 CALL                             R2 2 0
       10 GETUPVAL                         R2 0
       11 GETTABLEKS                       R2 R2 K3 ["OnPropertyChanged"]
       13 JUMPIFNOT                        R2 ; [+28]
       14 GETUPVAL                         R2 0
       15 GETTABLEKS                       R2 R2 K3 ["OnPropertyChanged"]
       17 LOADK                            R3 K4 ["DefaultTransitionDuration"]
       18 GETTABLEKS                       R4 R1 K5 ["Duration"]
       20 CALL                             R2 2 0
       21 GETUPVAL                         R2 0
       22 GETTABLEKS                       R2 R2 K3 ["OnPropertyChanged"]
       24 LOADK                            R3 K6 ["DefaultTransitionCurve"]
       25 GETTABLEKS                       R4 R1 K7 ["Curve"]
       27 CALL                             R2 2 0
       28 GETUPVAL                         R2 1
       29 CALL                             R2 0 1
       30 JUMPIFNOT                        R2 ; [+11]
       31 GETTABLEKS                       R2 R1 K8 ["When"]
       33 JUMPIFEQKNIL                     R2 ; [+8]
       35 GETUPVAL                         R2 0
       36 GETTABLEKS                       R2 R2 K3 ["OnPropertyChanged"]
       38 LOADK                            R3 K9 ["DefaultTransitionWhen"]
       39 GETTABLEKS                       R4 R1 K8 ["When"]
       41 CALL                             R2 2 0
       42 RETURN                           R0 0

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
        0 JUMPIFNOTEQKN                    R0 K0 [-1] ; [+10]
        2 GETUPVAL                         R1 0
        3 LOADK                            R3 K1 ["Common"]
        4 LOADK                            R4 K2 ["AnimationEditor"]
        5 LOADK                            R5 K3 ["Property"]
        6 LOADK                            R6 K4 ["Random"]
        7 NAMECALL                         R1 R1 K5 ["getExternalText"]
        9 CALL                             R1 5 -1
       10 RETURN                           R1 -1
       11 FASTCALL1                        TOSTRING R0 ; [+3]
       12 MOVE                             R2 R0
       13 GETIMPORT                        R1 K7 [tostring]
       15 CALL                             R1 1 1
       16 RETURN                           R1 1

PROTO_4:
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
       34 NEWTABLE                         R5 0 3
       36 GETTABLEKS                       R6 R0 K8 ["PropertyLookup"]
       38 GETTABLEKS                       R6 R6 K9 ["DefaultTransitionDuration"]
       40 GETTABLEKS                       R7 R0 K8 ["PropertyLookup"]
       42 GETTABLEKS                       R7 R7 K10 ["DefaultTransitionCurve"]
       44 GETTABLEKS                       R8 R0 K8 ["PropertyLookup"]
       46 GETTABLEKS                       R8 R8 K11 ["DefaultTransitionWhen"]
       48 SETLIST                          R5 R6 3 [1]
       50 CALL                             R3 2 1
       51 GETUPVAL                         R4 6
       52 GETTABLEKS                       R4 R4 K12 ["useCallback"]
       54 NEWCLOSURE                       R5 P1
       55 CAPTURE                          VAL R0
       56 CAPTURE                          UPVAL U3
       57 NEWTABLE                         R6 0 1
       59 GETTABLEKS                       R7 R0 K13 ["OnPropertyChanged"]
       61 SETLIST                          R6 R7 1 [1]
       63 CALL                             R4 2 1
       64 GETUPVAL                         R5 9
       65 GETTABLEKS                       R5 R5 K14 ["CompositorNodeUtils"]
       67 GETTABLEKS                       R5 R5 K15 ["createPropertyHelpers"]
       69 MOVE                             R6 R0
       70 CALL                             R5 1 1
       71 DUPTABLE                         R6 K21 [{"Property_State", "Property_Playcount", "Property_Seed", "Property_DefaultTransition", "InputPanel"}]
       72 GETTABLEKS                       R7 R5 K22 ["nextProperty"]
       74 DUPTABLE                         R8 K34 [{["Name"] = "State", ["Label"] = "State", ["Type"] = "String", ["Value"], ["DefaultValue"] = "", ["IsDisabled"] = True, ["HidePin"] = True}]
       75 GETTABLEKS                       R10 R0 K35 ["StateLookup"]
       77 GETTABLEKS                       R9 R10 K24 ["State"]
       79 SETTABLEKS                       R9 R8 K28 ["Value"]
       81 CALL                             R7 1 1
       82 SETTABLEKS                       R7 R6 K16 ["Property_State"]
       84 GETTABLEKS                       R7 R5 K22 ["nextProperty"]
       86 DUPTABLE                         R8 K43 [{["Name"] = "PlayCount", ["Label"] = "Play Count", ["Type"] = "Number", ["Value"], ["DefaultValue"] = 0, ["Precision"], ["Step"], ["ExtraProps"]}]
       87 GETTABLEKS                       R10 R0 K8 ["PropertyLookup"]
       89 GETTABLEKS                       R9 R10 K36 ["PlayCount"]
       91 SETTABLEKS                       R9 R8 K28 ["Value"]
       93 GETUPVAL                         R9 8
       94 GETTABLEKS                       R9 R9 K44 ["NUMBER_PRECISION"]
       96 GETTABLEKS                       R9 R9 K45 ["Integer"]
       98 SETTABLEKS                       R9 R8 K40 ["Precision"]
      100 GETUPVAL                         R9 8
      101 GETTABLEKS                       R9 R9 K46 ["NUMBER_STEP"]
      103 GETTABLEKS                       R9 R9 K45 ["Integer"]
      105 SETTABLEKS                       R9 R8 K41 ["Step"]
      107 DUPTABLE                         R9 K49 [{["FormatAsString"], ["Minimum"] = 0}]
      108 NEWCLOSURE                       R10 P2
      109 CAPTURE                          VAL R1
      110 SETTABLEKS                       R10 R9 K47 ["FormatAsString"]
      112 SETTABLEKS                       R9 R8 K42 ["ExtraProps"]
      114 CALL                             R7 1 1
      115 SETTABLEKS                       R7 R6 K17 ["Property_Playcount"]
      117 GETTABLEKS                       R7 R5 K22 ["nextProperty"]
      119 DUPTABLE                         R8 K52 [{["Name"] = "Seed", ["Label"] = "Seed", ["Type"] = "Number", ["Value"], ["DefaultValue"] = -1, ["Precision"], ["Step"], ["ExtraProps"]}]
      120 GETTABLEKS                       R10 R0 K8 ["PropertyLookup"]
      122 GETTABLEKS                       R9 R10 K50 ["Seed"]
      124 SETTABLEKS                       R9 R8 K28 ["Value"]
      126 GETUPVAL                         R9 8
      127 GETTABLEKS                       R9 R9 K44 ["NUMBER_PRECISION"]
      129 GETTABLEKS                       R9 R9 K45 ["Integer"]
      131 SETTABLEKS                       R9 R8 K40 ["Precision"]
      133 GETUPVAL                         R9 8
      134 GETTABLEKS                       R9 R9 K46 ["NUMBER_STEP"]
      136 GETTABLEKS                       R9 R9 K45 ["Integer"]
      138 SETTABLEKS                       R9 R8 K41 ["Step"]
      140 DUPTABLE                         R9 K53 [{"FormatAsString"}]
      141 NEWCLOSURE                       R10 P3
      142 CAPTURE                          VAL R1
      143 SETTABLEKS                       R10 R9 K47 ["FormatAsString"]
      145 SETTABLEKS                       R9 R8 K42 ["ExtraProps"]
      147 CALL                             R7 1 1
      148 SETTABLEKS                       R7 R6 K18 ["Property_Seed"]
      150 GETTABLEKS                       R7 R5 K22 ["nextProperty"]
      152 DUPTABLE                         R8 K57 [{["Name"] = "DefaultTransition", ["Label"], ["Type"] = "Transition", ["Value"], ["HidePin"] = True, ["ExtraProps"], ["OnChanged"]}]
      153 GETUPVAL                         R10 10
      154 JUMPIFNOT                        R10 ; [+8]
      155 LOADK                            R11 K58 ["Common"]
      156 LOADK                            R12 K59 ["AnimationEditor"]
      157 LOADK                            R13 K60 ["Properties"]
      158 LOADK                            R14 K54 ["DefaultTransition"]
      159 NAMECALL                         R9 R1 K61 ["getExternalText"]
      161 CALL                             R9 5 1
      162 JUMP                             ; [+1]
      163 LOADK                            R9 K62 ["Default Transition"]
      164 SETTABLEKS                       R9 R8 K25 ["Label"]
      166 SETTABLEKS                       R3 R8 K28 ["Value"]
      168 DUPTABLE                         R9 K67 [{["TransitionBuilder"], ["AllowReset"] = False, ["HideWeight"] = True}]
      169 GETUPVAL                         R10 11
      170 SETTABLEKS                       R10 R9 K63 ["TransitionBuilder"]
      172 SETTABLEKS                       R9 R8 K42 ["ExtraProps"]
      174 SETTABLEKS                       R4 R8 K56 ["OnChanged"]
      176 CALL                             R7 1 1
      177 SETTABLEKS                       R7 R6 K19 ["Property_DefaultTransition"]
      179 GETTABLEKS                       R7 R2 K68 ["makePropertyChild"]
      181 MOVE                             R8 R0
      182 MOVE                             R9 R5
      183 DUPTABLE                         R10 K71 [{"inputBuilder", "inputBuilderProps"}]
      184 GETUPVAL                         R11 12
      185 SETTABLEKS                       R11 R10 K69 ["inputBuilder"]
      187 DUPTABLE                         R11 K72 [{"DefaultTransition"}]
      188 SETTABLEKS                       R3 R11 K54 ["DefaultTransition"]
      190 SETTABLEKS                       R11 R10 K70 ["inputBuilderProps"]
      192 CALL                             R7 3 1
      193 SETTABLEKS                       R7 R6 K20 ["InputPanel"]
      195 GETUPVAL                         R7 6
      196 GETTABLEKS                       R7 R7 K73 ["createElement"]
      198 GETUPVAL                         R8 9
      199 GETTABLEKS                       R8 R8 K74 ["CompositorNode"]
      201 GETTABLEKS                       R9 R5 K75 ["nodeProps"]
      203 DUPTABLE                         R10 K78 [{"ContextToolbar", "OutputPin"}]
      204 GETTABLEKS                       R11 R5 K79 ["spotlightButton"]
      206 CALL                             R11 0 1
      207 SETTABLEKS                       R11 R10 K76 ["ContextToolbar"]
      209 GETTABLEKS                       R11 R5 K80 ["outputPin"]
      211 CALL                             R11 0 1
      212 SETTABLEKS                       R11 R10 K77 ["OutputPin"]
      214 CALL                             R9 1 1
      215 MOVE                             R10 R6
      216 CALL                             R7 3 -1
      217 RETURN                           R7 -1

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
       55 GETTABLEKS                       R8 R0 K13 ["Components"]
       57 GETTABLEKS                       R8 R8 K14 ["NodeView"]
       59 GETTABLEKS                       R8 R8 K15 ["CompositorNodeInput"]
       61 GETTABLEKS                       R8 R8 K18 ["RandomSequenceInput"]
       63 CALL                             R7 1 1
       64 GETIMPORT                        R8 K5 [require]
       66 GETTABLEKS                       R9 R0 K13 ["Components"]
       68 GETTABLEKS                       R9 R9 K14 ["NodeView"]
       70 GETTABLEKS                       R9 R9 K19 ["CompositorNodeTransition"]
       72 GETTABLEKS                       R9 R9 K20 ["RandomSequenceTransition"]
       74 CALL                             R8 1 1
       75 GETIMPORT                        R9 K5 [require]
       77 GETTABLEKS                       R10 R0 K11 ["Parent"]
       79 GETTABLEKS                       R10 R10 K21 ["React"]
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
      102 DUPTABLE                         R13 K30 [{["Weight"] = 1}]
      103 CALL                             R12 1 1
      104 GETIMPORT                        R13 K27 [table.freeze]
      106 NEWTABLE                         R14 0 2
      108 LOADK                            R15 K31 ["Duration"]
      109 LOADK                            R16 K32 ["Curve"]
      110 SETLIST                          R14 R15 2 [1]
      112 CALL                             R13 1 1
      113 GETIMPORT                        R14 K27 [table.freeze]
      115 NEWTABLE                         R15 0 3
      117 LOADK                            R16 K31 ["Duration"]
      118 LOADK                            R17 K32 ["Curve"]
      119 LOADK                            R18 K33 ["When"]
      120 SETLIST                          R15 R16 3 [1]
      122 CALL                             R14 1 1
      123 DUPCLOSURE                       R15 K34 [PROTO_4]
      124 CAPTURE                          VAL R4
      125 CAPTURE                          VAL R10
      126 CAPTURE                          VAL R12
      127 CAPTURE                          VAL R11
      128 CAPTURE                          VAL R14
      129 CAPTURE                          VAL R13
      130 CAPTURE                          VAL R9
      131 CAPTURE                          VAL R2
      132 CAPTURE                          VAL R1
      133 CAPTURE                          VAL R6
      134 CAPTURE                          VAL R3
      135 CAPTURE                          VAL R8
      136 CAPTURE                          VAL R7
      137 RETURN                           R15 1
