PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["openStateMachine"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["GraphPayload"]
        6 GETTABLEKS                       R1 R1 K2 ["id"]
        8 CALL                             R0 1 0
        9 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useContext"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["Context"]
        6 CALL                             R1 1 1
        7 GETUPVAL                         R2 2
        8 GETTABLEKS                       R2 R2 K2 ["ContextServices"]
       10 GETTABLEKS                       R2 R2 K3 ["Localization"]
       12 NAMECALL                         R2 R2 K4 ["use"]
       14 CALL                             R2 1 1
       15 GETUPVAL                         R3 3
       16 DUPTABLE                         R4 K7 [{"GraphPayload", "Default"}]
       17 GETTABLEKS                       R5 R0 K5 ["GraphPayload"]
       19 SETTABLEKS                       R5 R4 K5 ["GraphPayload"]
       21 GETUPVAL                         R5 4
       22 SETTABLEKS                       R5 R4 K6 ["Default"]
       24 CALL                             R3 1 1
       25 GETUPVAL                         R4 0
       26 GETTABLEKS                       R4 R4 K8 ["useCallback"]
       28 NEWCLOSURE                       R5 P0
       29 CAPTURE                          VAL R1
       30 CAPTURE                          VAL R0
       31 NEWTABLE                         R6 0 2
       33 GETTABLEKS                       R7 R1 K9 ["openStateMachine"]
       35 GETTABLEKS                       R8 R0 K5 ["GraphPayload"]
       37 GETTABLEKS                       R8 R8 K10 ["id"]
       39 SETLIST                          R6 R7 2 [1]
       41 CALL                             R4 2 1
       42 GETUPVAL                         R5 5
       43 GETTABLEKS                       R5 R5 K11 ["CompositorNodeUtils"]
       45 GETTABLEKS                       R5 R5 K12 ["createPropertyHelpers"]
       47 MOVE                             R6 R0
       48 CALL                             R5 1 1
       49 DUPTABLE                         R6 K16 [{"OpenButton", "Property_State", "InputPanel"}]
       50 GETUPVAL                         R7 0
       51 GETTABLEKS                       R7 R7 K17 ["createElement"]
       53 GETUPVAL                         R8 6
       54 GETTABLEKS                       R8 R8 K18 ["View"]
       56 DUPTABLE                         R9 K22 [{["tag"] = "row align-x-center size-full-700 auto-y padding-small", ["LayoutOrder"]}]
       57 GETTABLEKS                       R10 R5 K23 ["nextOrder"]
       59 CALL                             R10 0 1
       60 SETTABLEKS                       R10 R9 K21 ["LayoutOrder"]
       62 DUPTABLE                         R10 K25 [{"Button"}]
       63 GETUPVAL                         R11 0
       64 GETTABLEKS                       R11 R11 K17 ["createElement"]
       66 GETUPVAL                         R12 6
       67 GETTABLEKS                       R12 R12 K24 ["Button"]
       69 DUPTABLE                         R13 K31 [{"text", "fillBehavior", "size", "variant", "onActivated"}]
       70 LOADK                            R16 K32 ["Common"]
       71 LOADK                            R17 K33 ["AnimationEditor"]
       72 LOADK                            R18 K34 ["StateMachine"]
       73 LOADK                            R19 K35 ["Open"]
       74 NAMECALL                         R14 R2 K36 ["getExternalText"]
       76 CALL                             R14 5 1
       77 SETTABLEKS                       R14 R13 K26 ["text"]
       79 GETUPVAL                         R14 6
       80 GETTABLEKS                       R14 R14 K37 ["Enums"]
       82 GETTABLEKS                       R14 R14 K38 ["FillBehavior"]
       84 GETTABLEKS                       R14 R14 K39 ["Fill"]
       86 SETTABLEKS                       R14 R13 K27 ["fillBehavior"]
       88 GETUPVAL                         R14 6
       89 GETTABLEKS                       R14 R14 K37 ["Enums"]
       91 GETTABLEKS                       R14 R14 K40 ["InputSize"]
       93 GETTABLEKS                       R14 R14 K41 ["XSmall"]
       95 SETTABLEKS                       R14 R13 K28 ["size"]
       97 GETUPVAL                         R14 6
       98 GETTABLEKS                       R14 R14 K37 ["Enums"]
      100 GETTABLEKS                       R14 R14 K42 ["ButtonVariant"]
      102 GETTABLEKS                       R14 R14 K43 ["Standard"]
      104 SETTABLEKS                       R14 R13 K29 ["variant"]
      106 SETTABLEKS                       R4 R13 K30 ["onActivated"]
      108 CALL                             R11 2 1
      109 SETTABLEKS                       R11 R10 K24 ["Button"]
      111 CALL                             R7 3 1
      112 SETTABLEKS                       R7 R6 K13 ["OpenButton"]
      114 GETTABLEKS                       R7 R5 K44 ["nextProperty"]
      116 DUPTABLE                         R8 K56 [{["Name"] = "State", ["Label"] = "State", ["Type"] = "String", ["Value"], ["DefaultValue"] = "", ["IsDisabled"] = True, ["HidePin"] = True}]
      117 GETTABLEKS                       R10 R0 K57 ["StateLookup"]
      119 GETTABLEKS                       R9 R10 K46 ["State"]
      121 SETTABLEKS                       R9 R8 K50 ["Value"]
      123 CALL                             R7 1 1
      124 SETTABLEKS                       R7 R6 K14 ["Property_State"]
      126 GETTABLEKS                       R7 R3 K58 ["makePropertyChild"]
      128 MOVE                             R8 R0
      129 MOVE                             R9 R5
      130 DUPTABLE                         R10 K62 [{"inputBuilder", "inputBuilderProps", "allowAddInput"}]
      131 GETUPVAL                         R11 7
      132 SETTABLEKS                       R11 R10 K59 ["inputBuilder"]
      134 NEWTABLE                         R11 0 0
      136 SETTABLEKS                       R11 R10 K60 ["inputBuilderProps"]
      138 GETUPVAL                         R11 8
      139 CALL                             R11 0 1
      140 JUMPIFNOT                        R11 ; [+2]
      141 GETUPVAL                         R11 9
      142 CALL                             R11 0 1
      143 SETTABLEKS                       R11 R10 K61 ["allowAddInput"]
      145 CALL                             R7 3 1
      146 SETTABLEKS                       R7 R6 K15 ["InputPanel"]
      148 GETUPVAL                         R7 0
      149 GETTABLEKS                       R7 R7 K17 ["createElement"]
      151 GETUPVAL                         R8 5
      152 GETTABLEKS                       R8 R8 K63 ["CompositorNode"]
      154 GETTABLEKS                       R9 R5 K64 ["nodeProps"]
      156 DUPTABLE                         R10 K67 [{"ContextToolbar", "OutputPin"}]
      157 GETTABLEKS                       R11 R5 K68 ["spotlightButton"]
      159 CALL                             R11 0 1
      160 SETTABLEKS                       R11 R10 K65 ["ContextToolbar"]
      162 GETTABLEKS                       R11 R5 K69 ["outputPin"]
      164 CALL                             R11 0 1
      165 SETTABLEKS                       R11 R10 K66 ["OutputPin"]
      167 CALL                             R9 1 1
      168 MOVE                             R10 R6
      169 CALL                             R7 3 -1
      170 RETURN                           R7 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AnimationEditor"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Parent"]
       11 GETTABLEKS                       R2 R2 K7 ["Foundation"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Parent"]
       18 GETTABLEKS                       R3 R3 K8 ["Framework"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Parent"]
       25 GETTABLEKS                       R4 R4 K9 ["NodeGraphing"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K5 [require]
       30 GETTABLEKS                       R5 R0 K6 ["Parent"]
       32 GETTABLEKS                       R5 R5 K10 ["React"]
       34 CALL                             R4 1 1
       35 GETIMPORT                        R5 K5 [require]
       37 GETTABLEKS                       R6 R0 K6 ["Parent"]
       39 GETTABLEKS                       R6 R6 K11 ["StateMachineGraphing"]
       41 CALL                             R5 1 1
       42 GETIMPORT                        R6 K5 [require]
       44 GETTABLEKS                       R7 R0 K12 ["Components"]
       46 GETTABLEKS                       R7 R7 K13 ["NodeView"]
       48 GETTABLEKS                       R7 R7 K14 ["CompositorNodeInput"]
       50 GETTABLEKS                       R7 R7 K15 ["PoseStateMachineInput"]
       52 CALL                             R6 1 1
       53 GETIMPORT                        R7 K5 [require]
       55 GETTABLEKS                       R8 R0 K12 ["Components"]
       57 GETTABLEKS                       R8 R8 K13 ["NodeView"]
       59 GETTABLEKS                       R8 R8 K16 ["CompositorNodes"]
       61 GETTABLEKS                       R8 R8 K17 ["useInputPanelHelper"]
       63 CALL                             R7 1 1
       64 GETIMPORT                        R8 K5 [require]
       66 GETTABLEKS                       R9 R0 K18 ["Flags"]
       68 GETTABLEKS                       R9 R9 K19 ["getFFlagAnimGraphUIInputIds"]
       70 CALL                             R8 1 1
       71 GETIMPORT                        R9 K5 [require]
       73 GETTABLEKS                       R10 R0 K18 ["Flags"]
       75 GETTABLEKS                       R10 R10 K20 ["getFFlagAnimGraphUINewStateInput"]
       77 CALL                             R9 1 1
       78 GETTABLEKS                       R10 R5 K21 ["NavContext"]
       80 GETIMPORT                        R11 K24 [table.freeze]
       82 NEWTABLE                         R12 0 0
       84 CALL                             R11 1 1
       85 DUPCLOSURE                       R12 K25 [PROTO_1]
       86 CAPTURE                          VAL R4
       87 CAPTURE                          VAL R10
       88 CAPTURE                          VAL R2
       89 CAPTURE                          VAL R7
       90 CAPTURE                          VAL R11
       91 CAPTURE                          VAL R3
       92 CAPTURE                          VAL R1
       93 CAPTURE                          VAL R6
       94 CAPTURE                          VAL R9
       95 CAPTURE                          VAL R8
       96 RETURN                           R12 1
