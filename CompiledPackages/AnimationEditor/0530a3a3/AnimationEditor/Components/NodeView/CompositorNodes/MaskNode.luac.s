PROTO_0:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["OnPropertyChanged"]
        3 JUMPIFNOT                        R2 ; [+6]
        4 GETUPVAL                         R2 0
        5 GETTABLEKS                       R2 R2 K0 ["OnPropertyChanged"]
        7 MOVE                             R3 R0
        8 MOVE                             R4 R1
        9 CALL                             R2 2 0
       10 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useCallback"]
        3 NEWCLOSURE                       R2 P0
        4 CAPTURE                          VAL R0
        5 NEWTABLE                         R3 0 1
        7 GETTABLEKS                       R4 R0 K1 ["OnPropertyChanged"]
        9 SETLIST                          R3 R4 1 [1]
       11 CALL                             R1 2 1
       12 GETUPVAL                         R2 1
       13 GETTABLEKS                       R2 R2 K2 ["CompositorNodeUtils"]
       15 GETTABLEKS                       R2 R2 K3 ["createPropertyHelpers"]
       17 MOVE                             R3 R0
       18 CALL                             R2 1 1
       19 DUPTABLE                         R3 K7 [{"Property_Pose", "Property_Mask", "Property_Invert"}]
       20 GETTABLEKS                       R4 R2 K8 ["nextInput"]
       22 DUPTABLE                         R5 K12 [{"Input", "ExtraProps", "Builder"}]
       23 DUPTABLE                         R6 K15 [{["Name"] = "Pose"}]
       24 SETTABLEKS                       R6 R5 K9 ["Input"]
       26 DUPTABLE                         R6 K17 [{"HideWeight"}]
       27 GETUPVAL                         R7 2
       28 CALL                             R7 0 1
       29 SETTABLEKS                       R7 R6 K16 ["HideWeight"]
       31 SETTABLEKS                       R6 R5 K10 ["ExtraProps"]
       33 GETUPVAL                         R6 3
       34 SETTABLEKS                       R6 R5 K11 ["Builder"]
       36 CALL                             R4 1 1
       37 SETTABLEKS                       R4 R3 K4 ["Property_Pose"]
       39 GETTABLEKS                       R4 R2 K18 ["nextProperty"]
       41 DUPTABLE                         R5 K25 [{["Name"] = "Mask", ["Type"] = "Mask", ["Value"], ["DefaultValue"] = "", ["OnChanged"]}]
       42 GETTABLEKS                       R6 R0 K26 ["PropertyLookup"]
       44 GETTABLEKS                       R6 R6 K19 ["Mask"]
       46 SETTABLEKS                       R6 R5 K21 ["Value"]
       48 SETTABLEKS                       R1 R5 K24 ["OnChanged"]
       50 CALL                             R4 1 1
       51 SETTABLEKS                       R4 R3 K5 ["Property_Mask"]
       53 GETTABLEKS                       R4 R2 K18 ["nextProperty"]
       55 DUPTABLE                         R5 K30 [{["Name"] = "Invert", ["Type"] = "Boolean", ["Value"], ["DefaultValue"] = False}]
       56 GETTABLEKS                       R6 R0 K26 ["PropertyLookup"]
       58 GETTABLEKS                       R6 R6 K27 ["Invert"]
       60 SETTABLEKS                       R6 R5 K21 ["Value"]
       62 CALL                             R4 1 1
       63 SETTABLEKS                       R4 R3 K6 ["Property_Invert"]
       65 GETUPVAL                         R4 0
       66 GETTABLEKS                       R4 R4 K31 ["createElement"]
       68 GETUPVAL                         R5 1
       69 GETTABLEKS                       R5 R5 K32 ["CompositorNode"]
       71 GETTABLEKS                       R6 R2 K33 ["nodeProps"]
       73 DUPTABLE                         R7 K36 [{"ContextToolbar", "OutputPin"}]
       74 GETTABLEKS                       R8 R2 K37 ["spotlightButton"]
       76 CALL                             R8 0 1
       77 SETTABLEKS                       R8 R7 K34 ["ContextToolbar"]
       79 GETTABLEKS                       R8 R2 K38 ["outputPin"]
       81 CALL                             R8 0 1
       82 SETTABLEKS                       R8 R7 K35 ["OutputPin"]
       84 CALL                             R6 1 1
       85 MOVE                             R7 R3
       86 CALL                             R4 3 -1
       87 RETURN                           R4 -1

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
       39 DUPCLOSURE                       R5 K15 [PROTO_1]
       40 CAPTURE                          VAL R2
       41 CAPTURE                          VAL R1
       42 CAPTURE                          VAL R4
       43 CAPTURE                          VAL R3
       44 RETURN                           R5 1
