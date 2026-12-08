PROTO_0:
        0 DUPTABLE                         R0 K3 [{"Interruptible", "Duration", "Curve"}]
        1 GETUPVAL                         R1 0
        2 GETTABLEKS                       R1 R1 K4 ["enum"]
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K5 ["PropertyLookup"]
        7 GETTABLEKS                       R2 R2 K6 ["DefaultInterruptible"]
        9 GETIMPORT                        R3 K10 [Enum.AnimationNodeInterruptible.Always]
       11 CALL                             R1 2 1
       12 SETTABLEKS                       R1 R0 K0 ["Interruptible"]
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
       46 RETURN                           R0 1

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
       13 JUMPIFNOT                        R2 ; [+21]
       14 GETUPVAL                         R2 0
       15 GETTABLEKS                       R2 R2 K3 ["OnPropertyChanged"]
       17 LOADK                            R3 K4 ["DefaultInterruptible"]
       18 GETTABLEKS                       R4 R1 K5 ["Interruptible"]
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
       35 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R2 0
        1 JUMPIFNOT                        R2 ; [+9]
        2 GETUPVAL                         R1 1
        3 GETTABLEKS                       R1 R1 K0 ["ContextServices"]
        5 GETTABLEKS                       R1 R1 K1 ["Localization"]
        7 NAMECALL                         R1 R1 K2 ["use"]
        9 CALL                             R1 1 1
       10 JUMP                             ; [+1]
       11 LOADNIL                          R1
       12 GETUPVAL                         R2 2
       13 DUPTABLE                         R3 K6 [{"GraphPayload", "Default", "TransitionFields"}]
       14 GETTABLEKS                       R4 R0 K3 ["GraphPayload"]
       16 SETTABLEKS                       R4 R3 K3 ["GraphPayload"]
       18 GETUPVAL                         R4 3
       19 SETTABLEKS                       R4 R3 K4 ["Default"]
       21 GETUPVAL                         R4 4
       22 SETTABLEKS                       R4 R3 K5 ["TransitionFields"]
       24 CALL                             R2 1 1
       25 GETUPVAL                         R3 5
       26 GETTABLEKS                       R3 R3 K7 ["useMemo"]
       28 NEWCLOSURE                       R4 P0
       29 CAPTURE                          UPVAL U6
       30 CAPTURE                          VAL R0
       31 CAPTURE                          UPVAL U7
       32 NEWTABLE                         R5 0 3
       34 GETTABLEKS                       R6 R0 K8 ["PropertyLookup"]
       36 GETTABLEKS                       R6 R6 K9 ["DefaultInterruptible"]
       38 GETTABLEKS                       R7 R0 K8 ["PropertyLookup"]
       40 GETTABLEKS                       R7 R7 K10 ["DefaultTransitionDuration"]
       42 GETTABLEKS                       R8 R0 K8 ["PropertyLookup"]
       44 GETTABLEKS                       R8 R8 K11 ["DefaultTransitionCurve"]
       46 SETLIST                          R5 R6 3 [1]
       48 CALL                             R3 2 1
       49 GETUPVAL                         R4 5
       50 GETTABLEKS                       R4 R4 K12 ["useCallback"]
       52 NEWCLOSURE                       R5 P1
       53 CAPTURE                          VAL R0
       54 NEWTABLE                         R6 0 1
       56 GETTABLEKS                       R7 R0 K13 ["OnPropertyChanged"]
       58 SETLIST                          R6 R7 1 [1]
       60 CALL                             R4 2 1
       61 GETUPVAL                         R5 8
       62 GETTABLEKS                       R5 R5 K14 ["CompositorNodeUtils"]
       64 GETTABLEKS                       R5 R5 K15 ["createPropertyHelpers"]
       66 MOVE                             R6 R0
       67 CALL                             R5 1 1
       68 DUPTABLE                         R6 K19 [{"Property_State", "Property_DefaultTransition", "InputPanel"}]
       69 GETTABLEKS                       R7 R5 K20 ["nextProperty"]
       71 DUPTABLE                         R8 K32 [{["Name"] = "State", ["Label"] = "State", ["Type"] = "String", ["Value"], ["DefaultValue"] = "", ["IsDisabled"] = True, ["HidePin"] = True}]
       72 GETTABLEKS                       R10 R0 K8 ["PropertyLookup"]
       74 GETTABLEKS                       R9 R10 K22 ["State"]
       76 SETTABLEKS                       R9 R8 K26 ["Value"]
       78 CALL                             R7 1 1
       79 SETTABLEKS                       R7 R6 K16 ["Property_State"]
       81 GETTABLEKS                       R7 R5 K20 ["nextProperty"]
       83 DUPTABLE                         R8 K37 [{["Name"] = "DefaultTransition", ["Label"], ["Type"] = "Transition", ["Value"], ["HidePin"] = True, ["ExtraProps"], ["OnChanged"]}]
       84 GETUPVAL                         R10 0
       85 JUMPIFNOT                        R10 ; [+8]
       86 LOADK                            R11 K38 ["Common"]
       87 LOADK                            R12 K39 ["AnimationEditor"]
       88 LOADK                            R13 K40 ["Properties"]
       89 LOADK                            R14 K33 ["DefaultTransition"]
       90 NAMECALL                         R9 R1 K41 ["getExternalText"]
       92 CALL                             R9 5 1
       93 JUMP                             ; [+1]
       94 LOADK                            R9 K42 ["Default Transition"]
       95 SETTABLEKS                       R9 R8 K23 ["Label"]
       97 SETTABLEKS                       R3 R8 K26 ["Value"]
       99 DUPTABLE                         R9 K47 [{["TransitionBuilder"], ["AllowReset"] = False, ["HideWeight"] = True}]
      100 GETUPVAL                         R10 9
      101 SETTABLEKS                       R10 R9 K43 ["TransitionBuilder"]
      103 SETTABLEKS                       R9 R8 K35 ["ExtraProps"]
      105 SETTABLEKS                       R4 R8 K36 ["OnChanged"]
      107 CALL                             R7 1 1
      108 SETTABLEKS                       R7 R6 K17 ["Property_DefaultTransition"]
      110 GETTABLEKS                       R7 R2 K48 ["makePropertyChild"]
      112 MOVE                             R8 R0
      113 MOVE                             R9 R5
      114 DUPTABLE                         R10 K51 [{"inputBuilder", "inputBuilderProps"}]
      115 GETUPVAL                         R11 10
      116 SETTABLEKS                       R11 R10 K49 ["inputBuilder"]
      118 DUPTABLE                         R11 K52 [{"DefaultTransition"}]
      119 SETTABLEKS                       R3 R11 K33 ["DefaultTransition"]
      121 SETTABLEKS                       R11 R10 K50 ["inputBuilderProps"]
      123 CALL                             R7 3 1
      124 SETTABLEKS                       R7 R6 K18 ["InputPanel"]
      126 GETUPVAL                         R7 5
      127 GETTABLEKS                       R7 R7 K53 ["createElement"]
      129 GETUPVAL                         R8 8
      130 GETTABLEKS                       R8 R8 K54 ["CompositorNode"]
      132 GETTABLEKS                       R9 R5 K55 ["nodeProps"]
      134 DUPTABLE                         R10 K58 [{"ContextToolbar", "OutputPin"}]
      135 GETTABLEKS                       R11 R5 K59 ["spotlightButton"]
      137 CALL                             R11 0 1
      138 SETTABLEKS                       R11 R10 K56 ["ContextToolbar"]
      140 GETTABLEKS                       R11 R5 K60 ["outputPin"]
      142 CALL                             R11 0 1
      143 SETTABLEKS                       R11 R10 K57 ["OutputPin"]
      145 CALL                             R9 1 1
      146 MOVE                             R10 R6
      147 CALL                             R7 3 -1
      148 RETURN                           R7 -1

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
       61 GETTABLEKS                       R8 R8 K18 ["PrioritySelectInput"]
       63 CALL                             R7 1 1
       64 GETIMPORT                        R8 K5 [require]
       66 GETTABLEKS                       R9 R0 K13 ["Components"]
       68 GETTABLEKS                       R9 R9 K14 ["NodeView"]
       70 GETTABLEKS                       R9 R9 K19 ["CompositorNodeTransition"]
       72 GETTABLEKS                       R9 R9 K20 ["PrioritySelectTransition"]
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
       93 GETIMPORT                        R11 K26 [table.freeze]
       95 DUPTABLE                         R12 K30 [{["InterruptibleTrigger"] = False, ["Trigger"] = False}]
       96 CALL                             R11 1 1
       97 GETIMPORT                        R12 K26 [table.freeze]
       99 NEWTABLE                         R13 0 3
      101 LOADK                            R14 K31 ["Interruptible"]
      102 LOADK                            R15 K32 ["Duration"]
      103 LOADK                            R16 K33 ["Curve"]
      104 SETLIST                          R13 R14 3 [1]
      106 CALL                             R12 1 1
      107 DUPCLOSURE                       R13 K34 [PROTO_2]
      108 CAPTURE                          VAL R3
      109 CAPTURE                          VAL R4
      110 CAPTURE                          VAL R10
      111 CAPTURE                          VAL R11
      112 CAPTURE                          VAL R12
      113 CAPTURE                          VAL R9
      114 CAPTURE                          VAL R2
      115 CAPTURE                          VAL R1
      116 CAPTURE                          VAL R6
      117 CAPTURE                          VAL R8
      118 CAPTURE                          VAL R7
      119 RETURN                           R13 1
