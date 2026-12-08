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
       33 RETURN                           R0 1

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
       13 JUMPIFNOT                        R2 ; [+14]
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
       28 RETURN                           R0 0

PROTO_2:
        0 NEWTABLE                         R0 0 0
        2 GETUPVAL                         R1 0
        3 GETTABLEKS                       R1 R1 K0 ["inputs"]
        5 LOADNIL                          R2
        6 LOADNIL                          R3
        7 FORGPREP                         R1
        8 GETTABLEKS                       R8 R5 K1 ["Name"]
       10 FASTCALL2                        TABLE_INSERT R0 R8 ; [+4]
       12 MOVE                             R7 R0
       13 GETIMPORT                        R6 K4 [table.insert]
       15 CALL                             R6 2 0
       16 FORGLOOP                         R1 2 ; [-9]
       18 RETURN                           R0 1

PROTO_3:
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
       32 NEWTABLE                         R5 0 2
       34 GETTABLEKS                       R6 R0 K8 ["PropertyLookup"]
       36 GETTABLEKS                       R6 R6 K9 ["DefaultTransitionDuration"]
       38 GETTABLEKS                       R7 R0 K8 ["PropertyLookup"]
       40 GETTABLEKS                       R7 R7 K10 ["DefaultTransitionCurve"]
       42 SETLIST                          R5 R6 2 [1]
       44 CALL                             R3 2 1
       45 GETUPVAL                         R4 5
       46 GETTABLEKS                       R4 R4 K11 ["useCallback"]
       48 NEWCLOSURE                       R5 P1
       49 CAPTURE                          VAL R0
       50 NEWTABLE                         R6 0 1
       52 GETTABLEKS                       R7 R0 K12 ["OnPropertyChanged"]
       54 SETLIST                          R6 R7 1 [1]
       56 CALL                             R4 2 1
       57 GETUPVAL                         R5 8
       58 GETTABLEKS                       R5 R5 K13 ["CompositorNodeUtils"]
       60 GETTABLEKS                       R5 R5 K14 ["createPropertyHelpers"]
       62 MOVE                             R6 R0
       63 CALL                             R5 1 1
       64 GETUPVAL                         R6 5
       65 GETTABLEKS                       R6 R6 K7 ["useMemo"]
       67 NEWCLOSURE                       R7 P2
       68 CAPTURE                          VAL R2
       69 NEWTABLE                         R8 0 1
       71 GETTABLEKS                       R9 R2 K15 ["inputs"]
       73 SETLIST                          R8 R9 1 [1]
       75 CALL                             R6 2 1
       76 DUPTABLE                         R7 K19 [{"Property_Selection", "Property_DefaultTransition", "InputPanel"}]
       77 GETTABLEKS                       R8 R5 K20 ["nextProperty"]
       79 DUPTABLE                         R9 K30 [{["Name"] = "Selection", ["Label"] = "Selection", ["Type"] = "String", ["Value"], ["ExtraProps"], ["DefaultValue"] = ""}]
       80 GETTABLEKS                       R11 R0 K8 ["PropertyLookup"]
       82 GETTABLEKS                       R10 R11 K22 ["Selection"]
       84 SETTABLEKS                       R10 R9 K26 ["Value"]
       86 DUPTABLE                         R10 K32 [{"Options"}]
       87 SETTABLEKS                       R6 R10 K31 ["Options"]
       89 SETTABLEKS                       R10 R9 K27 ["ExtraProps"]
       91 CALL                             R8 1 1
       92 SETTABLEKS                       R8 R7 K16 ["Property_Selection"]
       94 GETTABLEKS                       R8 R5 K20 ["nextProperty"]
       96 DUPTABLE                         R9 K38 [{["Name"] = "DefaultTransition", ["Label"], ["Type"] = "Transition", ["Value"], ["HidePin"] = True, ["ExtraProps"], ["OnChanged"]}]
       97 GETUPVAL                         R11 0
       98 JUMPIFNOT                        R11 ; [+8]
       99 LOADK                            R12 K39 ["Common"]
      100 LOADK                            R13 K40 ["AnimationEditor"]
      101 LOADK                            R14 K41 ["Properties"]
      102 LOADK                            R15 K33 ["DefaultTransition"]
      103 NAMECALL                         R10 R1 K42 ["getExternalText"]
      105 CALL                             R10 5 1
      106 JUMP                             ; [+1]
      107 LOADK                            R10 K43 ["Default Transition"]
      108 SETTABLEKS                       R10 R9 K23 ["Label"]
      110 SETTABLEKS                       R3 R9 K26 ["Value"]
      112 DUPTABLE                         R10 K48 [{["TransitionBuilder"], ["AllowReset"] = False, ["HideWeight"] = True}]
      113 GETUPVAL                         R11 9
      114 SETTABLEKS                       R11 R10 K44 ["TransitionBuilder"]
      116 SETTABLEKS                       R10 R9 K27 ["ExtraProps"]
      118 SETTABLEKS                       R4 R9 K37 ["OnChanged"]
      120 CALL                             R8 1 1
      121 SETTABLEKS                       R8 R7 K17 ["Property_DefaultTransition"]
      123 GETTABLEKS                       R8 R2 K49 ["makePropertyChild"]
      125 MOVE                             R9 R0
      126 MOVE                             R10 R5
      127 DUPTABLE                         R11 K52 [{"inputBuilder", "inputBuilderProps"}]
      128 GETUPVAL                         R12 10
      129 SETTABLEKS                       R12 R11 K50 ["inputBuilder"]
      131 DUPTABLE                         R12 K53 [{"DefaultTransition"}]
      132 SETTABLEKS                       R3 R12 K33 ["DefaultTransition"]
      134 SETTABLEKS                       R12 R11 K51 ["inputBuilderProps"]
      136 CALL                             R8 3 1
      137 SETTABLEKS                       R8 R7 K18 ["InputPanel"]
      139 GETUPVAL                         R8 5
      140 GETTABLEKS                       R8 R8 K54 ["createElement"]
      142 GETUPVAL                         R9 8
      143 GETTABLEKS                       R9 R9 K55 ["CompositorNode"]
      145 GETTABLEKS                       R10 R5 K56 ["nodeProps"]
      147 DUPTABLE                         R11 K59 [{"ContextToolbar", "OutputPin"}]
      148 GETTABLEKS                       R12 R5 K60 ["spotlightButton"]
      150 CALL                             R12 0 1
      151 SETTABLEKS                       R12 R11 K57 ["ContextToolbar"]
      153 GETTABLEKS                       R12 R5 K61 ["outputPin"]
      155 CALL                             R12 0 1
      156 SETTABLEKS                       R12 R11 K58 ["OutputPin"]
      158 CALL                             R10 1 1
      159 MOVE                             R11 R7
      160 CALL                             R8 3 -1
      161 RETURN                           R8 -1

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
       68 GETTABLEKS                       R9 R9 K19 ["SelectInput"]
       70 CALL                             R8 1 1
       71 GETIMPORT                        R9 K5 [require]
       73 GETTABLEKS                       R10 R0 K13 ["Components"]
       75 GETTABLEKS                       R10 R10 K14 ["NodeView"]
       77 GETTABLEKS                       R10 R10 K20 ["CompositorNodeTransition"]
       79 GETTABLEKS                       R10 R10 K21 ["SelectTransition"]
       81 CALL                             R9 1 1
       82 GETIMPORT                        R10 K5 [require]
       84 GETTABLEKS                       R11 R0 K13 ["Components"]
       86 GETTABLEKS                       R11 R11 K14 ["NodeView"]
       88 GETTABLEKS                       R11 R11 K22 ["CompositorNodes"]
       90 GETTABLEKS                       R11 R11 K23 ["useInputPanelHelper"]
       92 CALL                             R10 1 1
       93 GETIMPORT                        R11 K26 [table.freeze]
       95 NEWTABLE                         R12 0 0
       97 CALL                             R11 1 1
       98 GETIMPORT                        R12 K26 [table.freeze]
      100 NEWTABLE                         R13 0 2
      102 LOADK                            R14 K27 ["Duration"]
      103 LOADK                            R15 K28 ["Curve"]
      104 SETLIST                          R13 R14 2 [1]
      106 CALL                             R12 1 1
      107 DUPCLOSURE                       R13 K29 [PROTO_3]
      108 CAPTURE                          VAL R3
      109 CAPTURE                          VAL R4
      110 CAPTURE                          VAL R10
      111 CAPTURE                          VAL R11
      112 CAPTURE                          VAL R12
      113 CAPTURE                          VAL R7
      114 CAPTURE                          VAL R2
      115 CAPTURE                          VAL R1
      116 CAPTURE                          VAL R6
      117 CAPTURE                          VAL R9
      118 CAPTURE                          VAL R8
      119 RETURN                           R13 1
