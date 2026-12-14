PROTO_0:
        0 GETUPVAL                         R1 0
        1 DUPTABLE                         R2 K4 [{[1], ["Default"], ["PreserveParameterBindings"] = True}]
        2 GETTABLEKS                       R3 R0 K0 ["GraphPayload"]
        4 SETTABLEKS                       R3 R2 K0 ["GraphPayload"]
        6 GETUPVAL                         R3 1
        7 SETTABLEKS                       R3 R2 K1 ["Default"]
        9 CALL                             R1 1 1
       10 GETUPVAL                         R2 2
       11 GETTABLEKS                       R2 R2 K5 ["CompositorNodeUtils"]
       13 GETTABLEKS                       R2 R2 K6 ["createPropertyHelpers"]
       15 MOVE                             R3 R0
       16 CALL                             R2 1 1
       17 DUPTABLE                         R3 K9 [{"BaseInput", "InputPanel"}]
       18 GETTABLEKS                       R4 R2 K10 ["nextInput"]
       20 DUPTABLE                         R5 K14 [{"Input", "ExtraProps", "Builder"}]
       21 DUPTABLE                         R6 K17 [{["Name"] = "Base"}]
       22 SETTABLEKS                       R6 R5 K11 ["Input"]
       24 DUPTABLE                         R6 K19 [{["HideWeight"] = True}]
       25 SETTABLEKS                       R6 R5 K12 ["ExtraProps"]
       27 GETUPVAL                         R6 3
       28 SETTABLEKS                       R6 R5 K13 ["Builder"]
       30 CALL                             R4 1 1
       31 SETTABLEKS                       R4 R3 K7 ["BaseInput"]
       33 GETTABLEKS                       R4 R1 K20 ["makePropertyChild"]
       35 MOVE                             R5 R0
       36 MOVE                             R6 R2
       37 DUPTABLE                         R7 K24 [{"inputBuilder", "inputBuilderProps", "allowAddInput"}]
       38 GETUPVAL                         R8 4
       39 SETTABLEKS                       R8 R7 K21 ["inputBuilder"]
       41 NEWTABLE                         R8 0 0
       43 SETTABLEKS                       R8 R7 K22 ["inputBuilderProps"]
       45 GETTABLEKS                       R11 R1 K26 ["inputs"]
       47 LENGTH                           R10 R11
       48 ADDK                             R9 R10 K25 [1]
       49 GETUPVAL                         R10 5
       50 CALL                             R10 0 1
       51 JUMPIFLT                         R9 R10 ; [+2]
       53 LOADB                            R8 0 +1
       54 LOADB                            R8 1
       55 SETTABLEKS                       R8 R7 K23 ["allowAddInput"]
       57 CALL                             R4 3 1
       58 SETTABLEKS                       R4 R3 K8 ["InputPanel"]
       60 GETUPVAL                         R4 6
       61 GETTABLEKS                       R4 R4 K27 ["createElement"]
       63 GETUPVAL                         R5 2
       64 GETTABLEKS                       R5 R5 K28 ["CompositorNode"]
       66 GETTABLEKS                       R6 R2 K29 ["nodeProps"]
       68 DUPTABLE                         R7 K32 [{"ContextToolbar", "OutputPin"}]
       69 GETTABLEKS                       R8 R2 K33 ["spotlightButton"]
       71 CALL                             R8 0 1
       72 SETTABLEKS                       R8 R7 K30 ["ContextToolbar"]
       74 GETTABLEKS                       R8 R2 K34 ["outputPin"]
       76 CALL                             R8 0 1
       77 SETTABLEKS                       R8 R7 K31 ["OutputPin"]
       79 CALL                             R6 1 1
       80 MOVE                             R7 R3
       81 CALL                             R4 3 -1
       82 RETURN                           R4 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AnimationEditor"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Parent"]
       11 GETTABLEKS                       R2 R2 K7 ["React"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Components"]
       18 GETTABLEKS                       R3 R3 K9 ["NodeView"]
       20 GETTABLEKS                       R3 R3 K10 ["CompositorNodeInput"]
       22 GETTABLEKS                       R3 R3 K11 ["CompositeInput"]
       24 CALL                             R2 1 1
       25 GETIMPORT                        R3 K5 [require]
       27 GETTABLEKS                       R4 R0 K6 ["Parent"]
       29 GETTABLEKS                       R4 R4 K12 ["NodeGraphing"]
       31 CALL                             R3 1 1
       32 GETIMPORT                        R4 K5 [require]
       34 GETTABLEKS                       R5 R0 K8 ["Components"]
       36 GETTABLEKS                       R5 R5 K9 ["NodeView"]
       38 GETTABLEKS                       R5 R5 K10 ["CompositorNodeInput"]
       40 GETTABLEKS                       R5 R5 K13 ["SimpleInput"]
       42 CALL                             R4 1 1
       43 GETIMPORT                        R5 K5 [require]
       45 GETTABLEKS                       R6 R0 K14 ["Flags"]
       47 GETTABLEKS                       R6 R6 K15 ["getFIntAnimGraphMaxCompositeInputs"]
       49 CALL                             R5 1 1
       50 GETIMPORT                        R6 K5 [require]
       52 GETTABLEKS                       R7 R0 K8 ["Components"]
       54 GETTABLEKS                       R7 R7 K9 ["NodeView"]
       56 GETTABLEKS                       R7 R7 K16 ["CompositorNodes"]
       58 GETTABLEKS                       R7 R7 K17 ["useInputPanelHelper"]
       60 CALL                             R6 1 1
       61 GETIMPORT                        R7 K20 [table.freeze]
       63 DUPTABLE                         R8 K26 [{["Weight"] = 1, ["BlendMode"], ["Extrapolate"] = False}]
       64 GETIMPORT                        R9 K30 [Enum.AnimationNodeBlendMode.Over]
       66 SETTABLEKS                       R9 R8 K23 ["BlendMode"]
       68 CALL                             R7 1 1
       69 DUPCLOSURE                       R8 K31 [PROTO_0]
       70 CAPTURE                          VAL R6
       71 CAPTURE                          VAL R7
       72 CAPTURE                          VAL R3
       73 CAPTURE                          VAL R4
       74 CAPTURE                          VAL R2
       75 CAPTURE                          VAL R5
       76 CAPTURE                          VAL R1
       77 RETURN                           R8 1
