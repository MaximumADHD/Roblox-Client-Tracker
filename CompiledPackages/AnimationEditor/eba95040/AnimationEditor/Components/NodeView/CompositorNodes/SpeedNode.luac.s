PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["CompositorNodeUtils"]
        3 GETTABLEKS                       R1 R1 K1 ["createPropertyHelpers"]
        5 MOVE                             R2 R0
        6 CALL                             R1 1 1
        7 DUPTABLE                         R2 K4 [{"Input_Pose", "Property_Speed"}]
        8 GETTABLEKS                       R3 R1 K5 ["nextInput"]
       10 DUPTABLE                         R4 K9 [{"Input", "ExtraProps", "Builder"}]
       11 DUPTABLE                         R5 K12 [{["Name"] = "Pose"}]
       12 SETTABLEKS                       R5 R4 K6 ["Input"]
       14 DUPTABLE                         R5 K14 [{"HideWeight"}]
       15 GETUPVAL                         R6 1
       16 CALL                             R6 0 1
       17 SETTABLEKS                       R6 R5 K13 ["HideWeight"]
       19 SETTABLEKS                       R5 R4 K7 ["ExtraProps"]
       21 GETUPVAL                         R5 2
       22 SETTABLEKS                       R5 R4 K8 ["Builder"]
       24 CALL                             R3 1 1
       25 SETTABLEKS                       R3 R2 K2 ["Input_Pose"]
       27 GETTABLEKS                       R3 R1 K15 ["nextProperty"]
       29 DUPTABLE                         R4 K22 [{["Name"] = "Speed", ["Type"] = "Number", ["Value"], ["DefaultValue"] = 1}]
       30 GETTABLEKS                       R6 R0 K23 ["PropertyLookup"]
       32 GETTABLEKS                       R5 R6 K16 ["Speed"]
       34 SETTABLEKS                       R5 R4 K19 ["Value"]
       36 CALL                             R3 1 1
       37 SETTABLEKS                       R3 R2 K3 ["Property_Speed"]
       39 GETUPVAL                         R3 3
       40 GETTABLEKS                       R3 R3 K24 ["createElement"]
       42 GETUPVAL                         R4 0
       43 GETTABLEKS                       R4 R4 K25 ["CompositorNode"]
       45 GETTABLEKS                       R5 R1 K26 ["nodeProps"]
       47 DUPTABLE                         R6 K29 [{"ContextToolbar", "OutputPin"}]
       48 GETTABLEKS                       R7 R1 K30 ["spotlightButton"]
       50 CALL                             R7 0 1
       51 SETTABLEKS                       R7 R6 K27 ["ContextToolbar"]
       53 GETTABLEKS                       R7 R1 K31 ["outputPin"]
       55 CALL                             R7 0 1
       56 SETTABLEKS                       R7 R6 K28 ["OutputPin"]
       58 CALL                             R5 1 1
       59 MOVE                             R6 R2
       60 CALL                             R3 3 -1
       61 RETURN                           R3 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AnimationEditor"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Parent"]
       11 GETTABLEKS                       R2 R2 K7 ["NodeGraphing"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Parent"]
       18 GETTABLEKS                       R3 R3 K8 ["React"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K9 ["Components"]
       25 GETTABLEKS                       R4 R4 K10 ["NodeView"]
       27 GETTABLEKS                       R4 R4 K11 ["CompositorNodeInput"]
       29 GETTABLEKS                       R4 R4 K12 ["SimpleInput"]
       31 CALL                             R3 1 1
       32 GETIMPORT                        R4 K5 [require]
       34 GETTABLEKS                       R5 R0 K13 ["Flags"]
       36 GETTABLEKS                       R5 R5 K14 ["getFFlagAnimGraphUI_AccurateInputWeights"]
       38 CALL                             R4 1 1
       39 DUPCLOSURE                       R5 K15 [PROTO_0]
       40 CAPTURE                          VAL R1
       41 CAPTURE                          VAL R4
       42 CAPTURE                          VAL R3
       43 CAPTURE                          VAL R2
       44 RETURN                           R5 1
