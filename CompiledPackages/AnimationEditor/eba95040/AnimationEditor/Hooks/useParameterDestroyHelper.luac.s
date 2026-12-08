PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["observeParameterNodeInfoLookupList"]
        3 GETUPVAL                         R1 1
        4 GETUPVAL                         R2 2
        5 GETUPVAL                         R4 3
        6 CALL                             R4 0 1
        7 JUMPIFNOT                        R4 ; [+2]
        8 LOADB                            R3 1
        9 JUMP                             ; [+1]
       10 LOADNIL                          R3
       11 CALL                             R0 3 -1
       12 RETURN                           R0 -1

PROTO_1:
        0 DUPTABLE                         R0 K3 [{"parameterDestroyConnectionMapRef", "setParameterDestroyConnectionMap", "observeParameterNodeInfoLookupListRef"}]
        1 GETUPVAL                         R1 0
        2 SETTABLEKS                       R1 R0 K0 ["parameterDestroyConnectionMapRef"]
        4 GETUPVAL                         R1 1
        5 SETTABLEKS                       R1 R0 K1 ["setParameterDestroyConnectionMap"]
        7 GETUPVAL                         R1 2
        8 SETTABLEKS                       R1 R0 K2 ["observeParameterNodeInfoLookupListRef"]
       10 RETURN                           R0 1

PROTO_2:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["useState"]
        3 NEWTABLE                         R3 0 0
        5 CALL                             R2 1 2
        6 GETUPVAL                         R4 1
        7 GETTABLEKS                       R4 R4 K1 ["useRefToState"]
        9 MOVE                             R5 R2
       10 CALL                             R4 1 1
       11 GETUPVAL                         R5 0
       12 GETTABLEKS                       R5 R5 K2 ["useMemo"]
       14 NEWCLOSURE                       R6 P0
       15 CAPTURE                          UPVAL U2
       16 CAPTURE                          VAL R0
       17 CAPTURE                          VAL R1
       18 CAPTURE                          UPVAL U3
       19 NEWTABLE                         R7 0 2
       21 MOVE                             R8 R0
       22 MOVE                             R9 R1
       23 SETLIST                          R7 R8 2 [1]
       25 CALL                             R5 2 1
       26 GETUPVAL                         R6 1
       27 GETTABLEKS                       R6 R6 K1 ["useRefToState"]
       29 MOVE                             R7 R5
       30 CALL                             R6 1 1
       31 GETUPVAL                         R7 0
       32 GETTABLEKS                       R7 R7 K2 ["useMemo"]
       34 NEWCLOSURE                       R8 P1
       35 CAPTURE                          VAL R4
       36 CAPTURE                          VAL R3
       37 CAPTURE                          VAL R6
       38 NEWTABLE                         R9 0 0
       40 CALL                             R7 2 -1
       41 RETURN                           R7 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AnimationEditor"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Util"]
       11 GETTABLEKS                       R2 R2 K7 ["Instances"]
       13 GETTABLEKS                       R2 R2 K8 ["InstanceRegistry"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K5 [require]
       18 GETTABLEKS                       R3 R0 K9 ["Contexts"]
       20 GETTABLEKS                       R3 R3 K10 ["NativeGraphContext"]
       22 GETTABLEKS                       R3 R3 K11 ["NativeGraphUtils"]
       24 CALL                             R2 1 1
       25 GETIMPORT                        R3 K5 [require]
       27 GETTABLEKS                       R4 R0 K12 ["Parent"]
       29 GETTABLEKS                       R4 R4 K13 ["NodeGraphing"]
       31 CALL                             R3 1 1
       32 GETIMPORT                        R4 K5 [require]
       34 GETTABLEKS                       R5 R0 K14 ["NodeViewTypes"]
       36 CALL                             R4 1 1
       37 GETIMPORT                        R5 K5 [require]
       39 GETTABLEKS                       R6 R0 K12 ["Parent"]
       41 GETTABLEKS                       R6 R6 K15 ["React"]
       43 CALL                             R5 1 1
       44 GETIMPORT                        R6 K5 [require]
       46 GETTABLEKS                       R7 R0 K12 ["Parent"]
       48 GETTABLEKS                       R7 R7 K16 ["ReactUtils"]
       50 CALL                             R6 1 1
       51 GETIMPORT                        R7 K5 [require]
       53 GETTABLEKS                       R8 R0 K12 ["Parent"]
       55 GETTABLEKS                       R8 R8 K17 ["Signals"]
       57 CALL                             R7 1 1
       58 GETIMPORT                        R8 K5 [require]
       60 GETTABLEKS                       R9 R0 K18 ["Flags"]
       62 GETTABLEKS                       R9 R9 K19 ["getFFlagAnimGraphUIEnableFeatureMatchNode"]
       64 CALL                             R8 1 1
       65 DUPCLOSURE                       R9 K20 [PROTO_2]
       66 CAPTURE                          VAL R5
       67 CAPTURE                          VAL R6
       68 CAPTURE                          VAL R2
       69 CAPTURE                          VAL R8
       70 RETURN                           R9 1
