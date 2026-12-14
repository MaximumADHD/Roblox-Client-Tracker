PROTO_0:
        0 JUMPIFEQKB                       R0 TRUE ; [+8]
        2 GETUPVAL                         R1 0
        3 GETTABLEKS                       R1 R1 K0 ["of"]
        5 NEWTABLE                         R2 0 0
        7 CALL                             R1 1 -1
        8 RETURN                           R1 -1
        9 GETUPVAL                         R1 0
       10 GETTABLEKS                       R1 R1 K1 ["observeChildrenWhichIsA"]
       12 GETUPVAL                         R2 1
       13 LOADK                            R3 K2 ["Folder"]
       14 CALL                             R1 2 -1
       15 RETURN                           R1 -1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["attributes"]
        3 GETTABLEKS                       R1 R1 K1 ["observeBoolean"]
        5 MOVE                             R2 R0
        6 GETUPVAL                         R3 1
        7 GETTABLEKS                       R3 R3 K2 ["NODE_ATTRIBUTES"]
        9 GETTABLEKS                       R3 R3 K3 ["IsParameterDefinition"]
       11 CALL                             R1 2 1
       12 GETUPVAL                         R2 2
       13 GETTABLEKS                       R2 R2 K4 ["switchMap"]
       15 MOVE                             R3 R1
       16 NEWCLOSURE                       R4 P0
       17 CAPTURE                          UPVAL U2
       18 CAPTURE                          VAL R0
       19 CALL                             R2 2 -1
       20 RETURN                           R2 -1

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["observeChildrenWhichIsA"]
        3 MOVE                             R2 R0
        4 LOADK                            R3 K1 ["Folder"]
        5 CALL                             R1 2 1
        6 GETUPVAL                         R2 1
        7 CALL                             R2 0 1
        8 JUMPIF                           R2 ; [+1]
        9 RETURN                           R1 1
       10 GETUPVAL                         R2 0
       11 GETTABLEKS                       R2 R2 K2 ["observeFlattenListToUniqueItems"]
       13 GETUPVAL                         R3 0
       14 GETTABLEKS                       R3 R3 K3 ["forEach"]
       16 MOVE                             R4 R1
       17 DUPCLOSURE                       R5 K4 [PROTO_1]
       18 CAPTURE                          UPVAL U2
       19 CAPTURE                          UPVAL U3
       20 CAPTURE                          UPVAL U0
       21 CALL                             R3 2 -1
       22 CALL                             R2 -1 -1
       23 RETURN                           R2 -1

PROTO_3:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 1
        3 JUMPIFEQKB                       R1 TRUE ; [+4]
        5 NEWTABLE                         R1 0 0
        7 RETURN                           R1 1
        8 DUPTABLE                         R1 K2 [{"name", "parameterType"}]
        9 GETUPVAL                         R2 1
       10 MOVE                             R3 R0
       11 CALL                             R2 1 1
       12 SETTABLEKS                       R2 R1 K0 ["name"]
       14 GETUPVAL                         R2 2
       15 MOVE                             R3 R0
       16 CALL                             R2 1 1
       17 SETTABLEKS                       R2 R1 K1 ["parameterType"]
       19 RETURN                           R1 1

PROTO_4:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["attributes"]
        3 GETTABLEKS                       R1 R1 K1 ["observeBoolean"]
        5 MOVE                             R2 R0
        6 GETUPVAL                         R3 1
        7 GETTABLEKS                       R3 R3 K2 ["NODE_ATTRIBUTES"]
        9 GETTABLEKS                       R3 R3 K3 ["IsParameterDefinition"]
       11 CALL                             R1 2 1
       12 GETUPVAL                         R2 0
       13 GETTABLEKS                       R2 R2 K0 ["attributes"]
       15 GETTABLEKS                       R2 R2 K4 ["observeString"]
       17 MOVE                             R3 R0
       18 GETUPVAL                         R4 1
       19 GETTABLEKS                       R4 R4 K2 ["NODE_ATTRIBUTES"]
       21 GETTABLEKS                       R4 R4 K5 ["ParameterType"]
       23 CALL                             R2 2 1
       24 GETUPVAL                         R3 0
       25 GETTABLEKS                       R3 R3 K0 ["attributes"]
       27 GETTABLEKS                       R3 R3 K4 ["observeString"]
       29 MOVE                             R4 R0
       30 GETUPVAL                         R5 1
       31 GETTABLEKS                       R5 R5 K2 ["NODE_ATTRIBUTES"]
       33 GETTABLEKS                       R5 R5 K6 ["BindingName"]
       35 CALL                             R3 2 1
       36 GETUPVAL                         R4 2
       37 GETTABLEKS                       R4 R4 K7 ["createComputed"]
       39 NEWCLOSURE                       R5 P0
       40 CAPTURE                          VAL R1
       41 CAPTURE                          VAL R3
       42 CAPTURE                          VAL R2
       43 CALL                             R4 1 -1
       44 RETURN                           R4 -1

PROTO_5:
        0 NEWTABLE                         R1 0 0
        2 GETUPVAL                         R2 0
        3 MOVE                             R3 R0
        4 CALL                             R2 1 3
        5 FORGPREP                         R2
        6 GETTABLEKS                       R7 R6 K0 ["name"]
        8 JUMPIFNOT                        R7 ; [+8]
        9 GETTABLEKS                       R7 R6 K1 ["parameterType"]
       11 JUMPIFNOT                        R7 ; [+5]
       12 GETTABLEKS                       R7 R6 K0 ["name"]
       14 GETTABLEKS                       R8 R6 K1 ["parameterType"]
       16 SETTABLE                         R8 R1 R7
       17 FORGLOOP                         R2 2 ; [-12]
       19 GETIMPORT                        R2 K4 [table.freeze]
       21 MOVE                             R3 R1
       22 CALL                             R2 1 -1
       23 RETURN                           R2 -1

PROTO_6:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 JUMPIF                           R1 ; [+7]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K0 ["of"]
        6 NEWTABLE                         R2 0 0
        8 CALL                             R1 1 -1
        9 RETURN                           R1 -1
       10 GETUPVAL                         R1 1
       11 GETTABLEKS                       R1 R1 K1 ["forEach"]
       13 GETUPVAL                         R2 1
       14 GETTABLEKS                       R2 R2 K2 ["observeChildrenWhichIsA"]
       16 MOVE                             R3 R0
       17 LOADK                            R4 K3 ["Folder"]
       18 CALL                             R2 2 1
       19 DUPCLOSURE                       R3 K4 [PROTO_4]
       20 CAPTURE                          UPVAL U2
       21 CAPTURE                          UPVAL U3
       22 CAPTURE                          UPVAL U4
       23 CALL                             R1 2 1
       24 GETUPVAL                         R2 4
       25 GETTABLEKS                       R2 R2 K5 ["createComputed"]
       27 NEWCLOSURE                       R3 P1
       28 CAPTURE                          VAL R1
       29 CALL                             R2 1 -1
       30 RETURN                           R2 -1

PROTO_7:
        0 DUPTABLE                         R1 K3 [{"name", "parameterType", "bindingName"}]
        1 GETUPVAL                         R2 0
        2 MOVE                             R3 R0
        3 CALL                             R2 1 1
        4 SETTABLEKS                       R2 R1 K0 ["name"]
        6 GETUPVAL                         R2 1
        7 MOVE                             R3 R0
        8 CALL                             R2 1 1
        9 SETTABLEKS                       R2 R1 K1 ["parameterType"]
       11 GETUPVAL                         R2 2
       12 MOVE                             R3 R0
       13 CALL                             R2 1 1
       14 SETTABLEKS                       R2 R1 K2 ["bindingName"]
       16 RETURN                           R1 1

PROTO_8:
        0 JUMPIF                           R0 ; [+6]
        1 GETUPVAL                         R1 0
        2 GETTABLEKS                       R1 R1 K0 ["of"]
        4 DUPTABLE                         R2 K6 [{["name"] = "", ["parameterType"] = , ["bindingName"] = }]
        5 CALL                             R1 1 -1
        6 RETURN                           R1 -1
        7 GETUPVAL                         R1 1
        8 GETTABLEKS                       R1 R1 K7 ["properties"]
       10 GETTABLEKS                       R1 R1 K8 ["observeString"]
       12 MOVE                             R2 R0
       13 LOADK                            R3 K9 ["Name"]
       14 CALL                             R1 2 1
       15 GETUPVAL                         R2 1
       16 GETTABLEKS                       R2 R2 K10 ["attributes"]
       18 GETTABLEKS                       R2 R2 K8 ["observeString"]
       20 MOVE                             R3 R0
       21 GETUPVAL                         R4 2
       22 GETTABLEKS                       R4 R4 K11 ["NODE_ATTRIBUTES"]
       24 GETTABLEKS                       R4 R4 K12 ["ParameterType"]
       26 CALL                             R2 2 1
       27 GETUPVAL                         R3 1
       28 GETTABLEKS                       R3 R3 K10 ["attributes"]
       30 GETTABLEKS                       R3 R3 K8 ["observeString"]
       32 MOVE                             R4 R0
       33 GETUPVAL                         R5 2
       34 GETTABLEKS                       R5 R5 K11 ["NODE_ATTRIBUTES"]
       36 GETTABLEKS                       R5 R5 K13 ["BindingName"]
       38 CALL                             R3 2 1
       39 GETUPVAL                         R4 3
       40 GETTABLEKS                       R4 R4 K14 ["createComputed"]
       42 NEWCLOSURE                       R5 P0
       43 CAPTURE                          VAL R1
       44 CAPTURE                          VAL R2
       45 CAPTURE                          VAL R3
       46 CALL                             R4 1 -1
       47 RETURN                           R4 -1

PROTO_9:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 1
        3 GETTABLEKS                       R1 R1 K0 ["name"]
        5 RETURN                           R1 1

PROTO_10:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 1
        3 GETTABLEKS                       R1 R1 K0 ["parameterType"]
        5 RETURN                           R1 1

PROTO_11:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 1
        3 GETTABLEKS                       R1 R1 K0 ["bindingName"]
        5 RETURN                           R1 1

PROTO_12:
        0 DUPTABLE                         R1 K4 [{"id", "parameterType", "parameterName", "parameterBindingName"}]
        1 GETUPVAL                         R2 0
        2 SETTABLEKS                       R2 R1 K0 ["id"]
        4 GETUPVAL                         R2 1
        5 MOVE                             R3 R0
        6 CALL                             R2 1 1
        7 SETTABLEKS                       R2 R1 K1 ["parameterType"]
        9 GETUPVAL                         R2 2
       10 MOVE                             R3 R0
       11 CALL                             R2 1 1
       12 SETTABLEKS                       R2 R1 K2 ["parameterName"]
       14 GETUPVAL                         R3 3
       15 MOVE                             R4 R0
       16 CALL                             R3 1 1
       17 ORK                              R2 R3 K5 [""]
       18 SETTABLEKS                       R2 R1 K3 ["parameterBindingName"]
       20 RETURN                           R1 1

PROTO_13:
        0 DUPTABLE                         R1 K3 [{"nodeId", "parameterType", "parameterData"}]
        1 GETUPVAL                         R2 0
        2 SETTABLEKS                       R2 R1 K0 ["nodeId"]
        4 GETUPVAL                         R3 1
        5 MOVE                             R4 R0
        6 CALL                             R3 1 1
        7 ORK                              R2 R3 K4 [""]
        8 SETTABLEKS                       R2 R1 K1 ["parameterType"]
       10 GETUPVAL                         R2 2
       11 MOVE                             R3 R0
       12 CALL                             R2 1 1
       13 SETTABLEKS                       R2 R1 K2 ["parameterData"]
       15 GETIMPORT                        R2 K7 [table.freeze]
       17 MOVE                             R3 R1
       18 CALL                             R2 1 -1
       19 RETURN                           R2 -1

PROTO_14:
        0 MOVE                             R4 R1
        1 NAMECALL                         R2 R0 K0 ["instanceToId"]
        3 CALL                             R2 2 1
        4 LOADNIL                          R3
        5 LOADNIL                          R4
        6 LOADNIL                          R5
        7 GETUPVAL                         R6 0
        8 CALL                             R6 0 1
        9 JUMPIFNOT                        R6 ; [+39]
       10 GETUPVAL                         R6 1
       11 GETTABLEKS                       R6 R6 K1 ["switchMap"]
       13 GETUPVAL                         R7 2
       14 GETTABLEKS                       R7 R7 K2 ["properties"]
       16 GETTABLEKS                       R7 R7 K3 ["observeInstance"]
       18 MOVE                             R8 R1
       19 LOADK                            R9 K4 ["Parent"]
       20 CALL                             R7 2 1
       21 DUPCLOSURE                       R8 K5 [PROTO_8]
       22 CAPTURE                          UPVAL U1
       23 CAPTURE                          UPVAL U2
       24 CAPTURE                          UPVAL U3
       25 CAPTURE                          UPVAL U4
       26 CALL                             R6 2 1
       27 GETUPVAL                         R7 4
       28 GETTABLEKS                       R7 R7 K6 ["createComputed"]
       30 NEWCLOSURE                       R8 P1
       31 CAPTURE                          VAL R6
       32 CALL                             R7 1 1
       33 MOVE                             R3 R7
       34 GETUPVAL                         R7 4
       35 GETTABLEKS                       R7 R7 K6 ["createComputed"]
       37 NEWCLOSURE                       R8 P2
       38 CAPTURE                          VAL R6
       39 CALL                             R7 1 1
       40 MOVE                             R4 R7
       41 GETUPVAL                         R7 4
       42 GETTABLEKS                       R7 R7 K6 ["createComputed"]
       44 NEWCLOSURE                       R8 P3
       45 CAPTURE                          VAL R6
       46 CALL                             R7 1 1
       47 MOVE                             R5 R7
       48 JUMP                             ; [+35]
       49 GETUPVAL                         R6 2
       50 GETTABLEKS                       R6 R6 K2 ["properties"]
       52 GETTABLEKS                       R6 R6 K7 ["observeString"]
       54 MOVE                             R7 R1
       55 LOADK                            R8 K8 ["Name"]
       56 CALL                             R6 2 1
       57 MOVE                             R3 R6
       58 GETUPVAL                         R6 2
       59 GETTABLEKS                       R6 R6 K9 ["attributes"]
       61 GETTABLEKS                       R6 R6 K7 ["observeString"]
       63 MOVE                             R7 R1
       64 GETUPVAL                         R8 3
       65 GETTABLEKS                       R8 R8 K10 ["NODE_ATTRIBUTES"]
       67 GETTABLEKS                       R8 R8 K11 ["ParameterType"]
       69 CALL                             R6 2 1
       70 MOVE                             R4 R6
       71 GETUPVAL                         R6 2
       72 GETTABLEKS                       R6 R6 K9 ["attributes"]
       74 GETTABLEKS                       R6 R6 K7 ["observeString"]
       76 MOVE                             R7 R1
       77 GETUPVAL                         R8 3
       78 GETTABLEKS                       R8 R8 K10 ["NODE_ATTRIBUTES"]
       80 GETTABLEKS                       R8 R8 K12 ["BindingName"]
       82 CALL                             R6 2 1
       83 MOVE                             R5 R6
       84 GETUPVAL                         R6 4
       85 GETTABLEKS                       R6 R6 K6 ["createComputed"]
       87 NEWCLOSURE                       R7 P4
       88 CAPTURE                          VAL R2
       89 CAPTURE                          REF R4
       90 CAPTURE                          REF R3
       91 CAPTURE                          REF R5
       92 CALL                             R6 1 1
       93 GETUPVAL                         R7 4
       94 GETTABLEKS                       R7 R7 K6 ["createComputed"]
       96 NEWCLOSURE                       R8 P5
       97 CAPTURE                          VAL R2
       98 CAPTURE                          REF R4
       99 CAPTURE                          VAL R6
      100 CALL                             R7 1 -1
      101 CLOSEUPVALS                      R3
      102 RETURN                           R7 -1

PROTO_15:
        0 DUPTABLE                         R1 K4 [{"id", "parameterType", "parameterName", "parameterBindingName"}]
        1 GETUPVAL                         R2 0
        2 SETTABLEKS                       R2 R1 K0 ["id"]
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K5 ["EXPRESSION_NODE_CLASSNAME"]
        7 SETTABLEKS                       R2 R1 K1 ["parameterType"]
        9 GETUPVAL                         R2 2
       10 MOVE                             R3 R0
       11 CALL                             R2 1 1
       12 SETTABLEKS                       R2 R1 K2 ["parameterName"]
       14 GETUPVAL                         R2 2
       15 MOVE                             R3 R0
       16 CALL                             R2 1 1
       17 SETTABLEKS                       R2 R1 K3 ["parameterBindingName"]
       19 RETURN                           R1 1

PROTO_16:
        0 DUPTABLE                         R1 K3 [{"nodeId", "parameterType", "parameterData"}]
        1 GETUPVAL                         R2 0
        2 SETTABLEKS                       R2 R1 K0 ["nodeId"]
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K4 ["EXPRESSION_NODE_CLASSNAME"]
        7 SETTABLEKS                       R2 R1 K1 ["parameterType"]
        9 GETUPVAL                         R2 2
       10 MOVE                             R3 R0
       11 CALL                             R2 1 1
       12 SETTABLEKS                       R2 R1 K2 ["parameterData"]
       14 GETIMPORT                        R2 K7 [table.freeze]
       16 MOVE                             R3 R1
       17 CALL                             R2 1 -1
       18 RETURN                           R2 -1

PROTO_17:
        0 MOVE                             R4 R1
        1 NAMECALL                         R2 R0 K0 ["instanceToId"]
        3 CALL                             R2 2 1
        4 GETUPVAL                         R3 0
        5 GETTABLEKS                       R3 R3 K1 ["properties"]
        7 GETTABLEKS                       R3 R3 K2 ["observeString"]
        9 MOVE                             R4 R1
       10 LOADK                            R5 K3 ["Name"]
       11 CALL                             R3 2 1
       12 GETUPVAL                         R4 1
       13 GETTABLEKS                       R4 R4 K4 ["createComputed"]
       15 NEWCLOSURE                       R5 P0
       16 CAPTURE                          VAL R2
       17 CAPTURE                          UPVAL U2
       18 CAPTURE                          VAL R3
       19 CALL                             R4 1 1
       20 GETUPVAL                         R5 1
       21 GETTABLEKS                       R5 R5 K4 ["createComputed"]
       23 NEWCLOSURE                       R6 P1
       24 CAPTURE                          VAL R2
       25 CAPTURE                          UPVAL U2
       26 CAPTURE                          VAL R4
       27 CALL                             R5 1 -1
       28 RETURN                           R5 -1

PROTO_18:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 1
        3 DUPTABLE                         R2 K6 [{"nodeId", "parameterType", "parameterData", "outputPins", "valueInputPins", "tableLoaded"}]
        4 GETUPVAL                         R3 1
        5 SETTABLEKS                       R3 R2 K0 ["nodeId"]
        7 GETUPVAL                         R3 2
        8 GETTABLEKS                       R3 R3 K7 ["FEATURE_MATCH_NODE_CLASSNAME"]
       10 SETTABLEKS                       R3 R2 K1 ["parameterType"]
       12 DUPTABLE                         R3 K11 [{"id", "parameterType", "parameterName", "parameterBindingName"}]
       13 GETUPVAL                         R4 1
       14 SETTABLEKS                       R4 R3 K8 ["id"]
       16 GETUPVAL                         R4 2
       17 GETTABLEKS                       R4 R4 K7 ["FEATURE_MATCH_NODE_CLASSNAME"]
       19 SETTABLEKS                       R4 R3 K1 ["parameterType"]
       21 SETTABLEKS                       R1 R3 K9 ["parameterName"]
       23 SETTABLEKS                       R1 R3 K10 ["parameterBindingName"]
       25 SETTABLEKS                       R3 R2 K2 ["parameterData"]
       27 GETUPVAL                         R3 3
       28 MOVE                             R4 R0
       29 CALL                             R3 1 1
       30 SETTABLEKS                       R3 R2 K3 ["outputPins"]
       32 GETUPVAL                         R3 4
       33 MOVE                             R4 R0
       34 CALL                             R3 1 1
       35 SETTABLEKS                       R3 R2 K4 ["valueInputPins"]
       37 GETUPVAL                         R4 5
       38 MOVE                             R5 R0
       39 CALL                             R4 1 1
       40 JUMPIFNOTEQKNIL                  R4 ; [+2]
       42 LOADB                            R3 0 +1
       43 LOADB                            R3 1
       44 SETTABLEKS                       R3 R2 K5 ["tableLoaded"]
       46 GETIMPORT                        R3 K14 [table.freeze]
       48 MOVE                             R4 R2
       49 CALL                             R3 1 -1
       50 RETURN                           R3 -1

PROTO_19:
        0 MOVE                             R4 R1
        1 NAMECALL                         R2 R0 K0 ["instanceToId"]
        3 CALL                             R2 2 1
        4 GETUPVAL                         R3 0
        5 GETTABLEKS                       R3 R3 K1 ["properties"]
        7 GETTABLEKS                       R3 R3 K2 ["observeString"]
        9 MOVE                             R4 R1
       10 LOADK                            R5 K3 ["Name"]
       11 CALL                             R3 2 1
       12 GETUPVAL                         R4 1
       13 GETTABLEKS                       R4 R4 K4 ["observeSchema"]
       15 MOVE                             R5 R1
       16 CALL                             R4 1 1
       17 GETUPVAL                         R5 1
       18 GETTABLEKS                       R5 R5 K5 ["observeOutputPins"]
       20 MOVE                             R6 R4
       21 CALL                             R5 1 1
       22 GETUPVAL                         R6 1
       23 GETTABLEKS                       R6 R6 K6 ["observeInputPins"]
       25 MOVE                             R7 R1
       26 MOVE                             R8 R4
       27 CALL                             R6 2 1
       28 GETUPVAL                         R7 2
       29 GETTABLEKS                       R7 R7 K7 ["createComputed"]
       31 NEWCLOSURE                       R8 P0
       32 CAPTURE                          VAL R3
       33 CAPTURE                          VAL R2
       34 CAPTURE                          UPVAL U3
       35 CAPTURE                          VAL R5
       36 CAPTURE                          VAL R6
       37 CAPTURE                          VAL R4
       38 CALL                             R7 1 -1
       39 RETURN                           R7 -1

PROTO_20:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 1
        3 GETUPVAL                         R3 1
        4 JUMPIFNOT                        R3 ; [+6]
        5 GETUPVAL                         R2 2
        6 MOVE                             R4 R1
        7 NAMECALL                         R2 R2 K0 ["GetAnimationValueNodeDefinition"]
        9 CALL                             R2 2 1
       10 JUMP                             ; [+5]
       11 GETUPVAL                         R2 2
       12 MOVE                             R4 R1
       13 NAMECALL                         R2 R2 K1 ["GetAnimationNodeDefinition"]
       15 CALL                             R2 2 1
       16 JUMPIFNOT                        R2 ; [+3]
       17 GETTABLEKS                       R3 R2 K2 ["Properties"]
       19 JUMPIF                           R3 ; [+2]
       20 NEWTABLE                         R3 0 0
       22 RETURN                           R3 1

PROTO_21:
        0 DUPTABLE                         R1 K2 [{"instance", "name"}]
        1 GETUPVAL                         R2 0
        2 SETTABLEKS                       R2 R1 K0 ["instance"]
        4 GETUPVAL                         R2 1
        5 MOVE                             R3 R0
        6 CALL                             R2 1 1
        7 SETTABLEKS                       R2 R1 K1 ["name"]
        9 RETURN                           R1 1

PROTO_22:
        0 LOADK                            R4 K0 ["ObjectValue"]
        1 NAMECALL                         R2 R0 K1 ["IsA"]
        3 CALL                             R2 2 1
        4 FASTCALL2K                       ASSERT R2 K2 ; [+4]
        6 LOADK                            R3 K2 ["Instance must be an ObjectValue"]
        7 GETIMPORT                        R1 K4 [assert]
        9 CALL                             R1 2 0
       10 GETUPVAL                         R1 0
       11 GETTABLEKS                       R1 R1 K5 ["properties"]
       13 GETTABLEKS                       R1 R1 K6 ["observeString"]
       15 MOVE                             R2 R0
       16 LOADK                            R3 K7 ["Name"]
       17 CALL                             R1 2 1
       18 GETUPVAL                         R2 1
       19 GETTABLEKS                       R2 R2 K8 ["createComputed"]
       21 NEWCLOSURE                       R3 P0
       22 CAPTURE                          VAL R0
       23 CAPTURE                          VAL R1
       24 CALL                             R2 1 -1
       25 RETURN                           R2 -1

PROTO_23:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 1
        3 NEWTABLE                         R2 0 0
        5 MOVE                             R3 R1
        6 LOADNIL                          R4
        7 LOADNIL                          R5
        8 FORGPREP                         R3
        9 GETTABLEKS                       R8 R7 K0 ["name"]
       11 GETTABLEKS                       R9 R7 K1 ["instance"]
       13 SETTABLE                         R9 R2 R8
       14 FORGLOOP                         R3 2 ; [-6]
       16 RETURN                           R2 1

PROTO_24:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 1
        3 GETUPVAL                         R3 1
        4 GETTABLEKS                       R3 R3 K0 ["Name"]
        6 GETTABLE                         R2 R1 R3
        7 JUMPIFNOT                        R2 ; [+1]
        8 RETURN                           R2 1
        9 LOADNIL                          R3
       10 RETURN                           R3 1

PROTO_25:
        0 JUMPIFNOT                        R0 ; [+9]
        1 GETUPVAL                         R1 0
        2 GETTABLEKS                       R1 R1 K0 ["properties"]
        4 GETTABLEKS                       R1 R1 K1 ["observeInstance"]
        6 MOVE                             R2 R0
        7 LOADK                            R3 K2 ["Value"]
        8 CALL                             R1 2 -1
        9 RETURN                           R1 -1
       10 GETUPVAL                         R1 1
       11 GETTABLEKS                       R1 R1 K3 ["of"]
       13 LOADNIL                          R2
       14 CALL                             R1 1 -1
       15 RETURN                           R1 -1

PROTO_26:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 1
        3 JUMPIFNOT                        R1 ; [+14]
        4 DUPTABLE                         R2 K2 [{"key", "value"}]
        5 GETUPVAL                         R3 1
        6 GETTABLEKS                       R3 R3 K3 ["Name"]
        8 SETTABLEKS                       R3 R2 K0 ["key"]
       10 GETUPVAL                         R3 2
       11 MOVE                             R5 R1
       12 NAMECALL                         R3 R3 K4 ["instanceToId"]
       14 CALL                             R3 2 1
       15 SETTABLEKS                       R3 R2 K1 ["value"]
       17 RETURN                           R2 1
       18 LOADNIL                          R2
       19 RETURN                           R2 1

PROTO_27:
        0 GETTABLEKS                       R1 R0 K0 ["Type"]
        2 JUMPIFEQKS                       R1 K1 ["Mask"] ; [+7]
        4 GETUPVAL                         R1 0
        5 GETTABLEKS                       R1 R1 K2 ["of"]
        7 LOADNIL                          R2
        8 CALL                             R1 1 -1
        9 RETURN                           R1 -1
       10 GETUPVAL                         R1 1
       11 GETTABLEKS                       R1 R1 K3 ["createComputed"]
       13 NEWCLOSURE                       R2 P0
       14 CAPTURE                          UPVAL U2
       15 CAPTURE                          VAL R0
       16 CALL                             R1 1 1
       17 GETUPVAL                         R2 0
       18 GETTABLEKS                       R2 R2 K4 ["switchMap"]
       20 MOVE                             R3 R1
       21 DUPCLOSURE                       R4 K5 [PROTO_25]
       22 CAPTURE                          UPVAL U3
       23 CAPTURE                          UPVAL U0
       24 CALL                             R2 2 1
       25 GETUPVAL                         R3 1
       26 GETTABLEKS                       R3 R3 K3 ["createComputed"]
       28 NEWCLOSURE                       R4 P2
       29 CAPTURE                          VAL R2
       30 CAPTURE                          VAL R0
       31 CAPTURE                          UPVAL U4
       32 CALL                             R3 1 -1
       33 RETURN                           R3 -1

PROTO_28:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 1
        3 GETUPVAL                         R2 1
        4 MOVE                             R3 R0
        5 CALL                             R2 1 1
        6 NEWTABLE                         R3 0 0
        8 MOVE                             R4 R1
        9 LOADNIL                          R5
       10 LOADNIL                          R6
       11 FORGPREP                         R4
       12 FASTCALL1                        TYPEOF R8 ; [+3]
       13 MOVE                             R10 R8
       14 GETIMPORT                        R9 K1 [typeof]
       16 CALL                             R9 1 1
       17 JUMPIFEQKS                       R9 K2 ["Instance"] ; [+4]
       19 JUMPIFEQKS                       R9 K3 ["InstanceHandle"] ; [+2]
       21 SETTABLE                         R8 R3 R7
       22 FORGLOOP                         R4 2 ; [-11]
       24 MOVE                             R4 R2
       25 LOADNIL                          R5
       26 LOADNIL                          R6
       27 FORGPREP                         R4
       28 JUMPIFNOT                        R8 ; [+5]
       29 GETTABLEKS                       R9 R8 K4 ["key"]
       31 GETTABLEKS                       R10 R8 K5 ["value"]
       33 SETTABLE                         R10 R3 R9
       34 FORGLOOP                         R4 2 ; [-7]
       36 GETIMPORT                        R4 K8 [table.freeze]
       38 MOVE                             R5 R3
       39 CALL                             R4 1 -1
       40 RETURN                           R4 -1

PROTO_29:
        0 LOADK                            R4 K0 ["AnimationValueNodeDefinition"]
        1 NAMECALL                         R2 R0 K1 ["IsA"]
        3 CALL                             R2 2 1
        4 GETUPVAL                         R3 0
        5 GETTABLEKS                       R3 R3 K2 ["observeAttributes"]
        7 MOVE                             R4 R0
        8 CALL                             R3 1 1
        9 GETUPVAL                         R4 0
       10 GETTABLEKS                       R4 R4 K3 ["observeChildrenWhichIsA"]
       12 MOVE                             R5 R0
       13 LOADK                            R6 K4 ["ObjectValue"]
       14 CALL                             R4 2 1
       15 JUMPIFNOT                        R2 ; [+6]
       16 GETUPVAL                         R5 1
       17 GETTABLEKS                       R5 R5 K5 ["observeValueNodeType"]
       19 MOVE                             R6 R0
       20 CALL                             R5 1 1
       21 JUMP                             ; [+5]
       22 GETUPVAL                         R5 1
       23 GETTABLEKS                       R5 R5 K6 ["observeNodeType"]
       25 MOVE                             R6 R0
       26 CALL                             R5 1 1
       27 GETUPVAL                         R6 2
       28 GETTABLEKS                       R6 R6 K7 ["createComputed"]
       30 NEWCLOSURE                       R7 P0
       31 CAPTURE                          VAL R5
       32 CAPTURE                          VAL R2
       33 CAPTURE                          UPVAL U3
       34 CALL                             R6 1 1
       35 GETUPVAL                         R7 0
       36 GETTABLEKS                       R7 R7 K8 ["forEach"]
       38 MOVE                             R8 R4
       39 DUPCLOSURE                       R9 K9 [PROTO_22]
       40 CAPTURE                          UPVAL U4
       41 CAPTURE                          UPVAL U2
       42 CALL                             R7 2 1
       43 GETUPVAL                         R8 2
       44 GETTABLEKS                       R8 R8 K7 ["createComputed"]
       46 NEWCLOSURE                       R9 P2
       47 CAPTURE                          VAL R7
       48 CALL                             R8 1 1
       49 GETUPVAL                         R9 0
       50 GETTABLEKS                       R9 R9 K8 ["forEach"]
       52 MOVE                             R10 R6
       53 NEWCLOSURE                       R11 P3
       54 CAPTURE                          UPVAL U0
       55 CAPTURE                          UPVAL U2
       56 CAPTURE                          VAL R8
       57 CAPTURE                          UPVAL U4
       58 CAPTURE                          VAL R1
       59 CALL                             R9 2 1
       60 GETUPVAL                         R10 2
       61 GETTABLEKS                       R10 R10 K7 ["createComputed"]
       63 NEWCLOSURE                       R11 P4
       64 CAPTURE                          VAL R3
       65 CAPTURE                          VAL R9
       66 CALL                             R10 1 1
       67 RETURN                           R10 1

PROTO_30:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 1
        3 JUMPIFEQKNIL                     R1 ; [+8]
        5 GETTABLEKS                       R2 R1 K0 ["EnumType"]
        7 GETIMPORT                        R3 K3 [Enum.AnimationNodeType]
        9 JUMPIFNOTEQ                      R2 R3 ; [+2]
       11 RETURN                           R1 1
       12 GETIMPORT                        R2 K5 [error]
       14 LOADK                            R3 K6 ["NodeType is not an AnimationNodeType"]
       15 CALL                             R2 1 0
       16 RETURN                           R0 0

PROTO_31:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["properties"]
        3 GETTABLEKS                       R1 R1 K1 ["observeEnumItem"]
        5 MOVE                             R2 R0
        6 LOADK                            R3 K2 ["NodeType"]
        7 CALL                             R1 2 1
        8 GETUPVAL                         R2 1
        9 GETTABLEKS                       R2 R2 K3 ["createComputed"]
       11 NEWCLOSURE                       R3 P0
       12 CAPTURE                          VAL R1
       13 CALL                             R2 1 1
       14 RETURN                           R2 1

PROTO_32:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 1
        3 JUMPIFEQKNIL                     R1 ; [+8]
        5 GETTABLEKS                       R2 R1 K0 ["EnumType"]
        7 GETIMPORT                        R3 K3 [Enum.AnimationValueNodeType]
        9 JUMPIFNOTEQ                      R2 R3 ; [+2]
       11 RETURN                           R1 1
       12 GETIMPORT                        R2 K5 [error]
       14 LOADK                            R3 K6 ["NodeType is not an AnimationValueNodeType"]
       15 CALL                             R2 1 0
       16 RETURN                           R0 0

PROTO_33:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["properties"]
        3 GETTABLEKS                       R1 R1 K1 ["observeEnumItem"]
        5 MOVE                             R2 R0
        6 LOADK                            R3 K2 ["NodeType"]
        7 CALL                             R1 2 1
        8 GETUPVAL                         R2 1
        9 GETTABLEKS                       R2 R2 K3 ["createComputed"]
       11 NEWCLOSURE                       R3 P0
       12 CAPTURE                          VAL R1
       13 CALL                             R2 1 1
       14 RETURN                           R2 1

PROTO_34:
        0 JUMPIFNOTEQKNIL                  R0 ; [+7]
        2 GETUPVAL                         R1 0
        3 GETTABLEKS                       R1 R1 K0 ["of"]
        5 LOADNIL                          R2
        6 CALL                             R1 1 -1
        7 RETURN                           R1 -1
        8 GETUPVAL                         R1 1
        9 GETTABLEKS                       R1 R1 K1 ["attributes"]
       11 GETTABLEKS                       R1 R1 K2 ["observeString"]
       13 MOVE                             R2 R0
       14 GETUPVAL                         R3 2
       15 GETTABLEKS                       R3 R3 K3 ["NODE_ATTRIBUTES"]
       17 GETTABLEKS                       R3 R3 K4 ["DisplayName"]
       19 CALL                             R1 2 -1
       20 RETURN                           R1 -1

PROTO_35:
        0 DUPTABLE                         R1 K4 [{"nodeId", "inputPinIds", "name", "nodeType"}]
        1 GETUPVAL                         R2 0
        2 SETTABLEKS                       R2 R1 K0 ["nodeId"]
        4 GETUPVAL                         R2 1
        5 MOVE                             R3 R0
        6 CALL                             R2 1 1
        7 SETTABLEKS                       R2 R1 K1 ["inputPinIds"]
        9 GETUPVAL                         R2 2
       10 MOVE                             R3 R0
       11 CALL                             R2 1 1
       12 SETTABLEKS                       R2 R1 K2 ["name"]
       14 GETUPVAL                         R2 3
       15 MOVE                             R3 R0
       16 CALL                             R2 1 1
       17 SETTABLEKS                       R2 R1 K3 ["nodeType"]
       19 GETIMPORT                        R2 K7 [table.freeze]
       21 MOVE                             R3 R1
       22 CALL                             R2 1 -1
       23 RETURN                           R2 -1

PROTO_36:
        0 MOVE                             R4 R1
        1 NAMECALL                         R2 R0 K0 ["instanceToId"]
        3 CALL                             R2 2 1
        4 GETUPVAL                         R5 0
        5 GETTABLEKS                       R5 R5 K1 ["NODE_ATTRIBUTES"]
        7 GETTABLEKS                       R5 R5 K2 ["DisplayName"]
        9 NAMECALL                         R3 R1 K3 ["GetAttribute"]
       11 CALL                             R3 2 1
       12 JUMPIFEQKNIL                     R3 ; [+37]
       14 GETUPVAL                         R4 1
       15 GETTABLEKS                       R4 R4 K4 ["getOrCreateConfigInstance"]
       17 MOVE                             R5 R1
       18 GETUPVAL                         R6 0
       19 GETTABLEKS                       R6 R6 K5 ["NODE_CONFIGURATION_NAME"]
       21 CALL                             R4 2 1
       22 GETUPVAL                         R7 0
       23 GETTABLEKS                       R7 R7 K1 ["NODE_ATTRIBUTES"]
       25 GETTABLEKS                       R7 R7 K2 ["DisplayName"]
       27 NAMECALL                         R5 R4 K3 ["GetAttribute"]
       29 CALL                             R5 2 1
       30 JUMPIFNOTEQKNIL                  R5 ; [+10]
       32 GETUPVAL                         R7 0
       33 GETTABLEKS                       R7 R7 K1 ["NODE_ATTRIBUTES"]
       35 GETTABLEKS                       R7 R7 K2 ["DisplayName"]
       37 MOVE                             R8 R3
       38 NAMECALL                         R5 R4 K6 ["SetAttribute"]
       40 CALL                             R5 3 0
       41 GETUPVAL                         R7 0
       42 GETTABLEKS                       R7 R7 K1 ["NODE_ATTRIBUTES"]
       44 GETTABLEKS                       R7 R7 K2 ["DisplayName"]
       46 LOADNIL                          R8
       47 NAMECALL                         R5 R1 K6 ["SetAttribute"]
       49 CALL                             R5 3 0
       50 GETUPVAL                         R4 1
       51 GETTABLEKS                       R4 R4 K7 ["observeOrCreateConfigInstance"]
       53 MOVE                             R5 R1
       54 GETUPVAL                         R6 0
       55 GETTABLEKS                       R6 R6 K5 ["NODE_CONFIGURATION_NAME"]
       57 CALL                             R4 2 1
       58 GETUPVAL                         R5 2
       59 GETTABLEKS                       R5 R5 K8 ["switchMap"]
       61 MOVE                             R6 R4
       62 DUPCLOSURE                       R7 K9 [PROTO_34]
       63 CAPTURE                          UPVAL U2
       64 CAPTURE                          UPVAL U3
       65 CAPTURE                          UPVAL U0
       66 CALL                             R5 2 1
       67 GETUPVAL                         R6 4
       68 GETTABLEKS                       R6 R6 K10 ["observeNodeType"]
       70 MOVE                             R7 R1
       71 CALL                             R6 1 1
       72 GETUPVAL                         R7 2
       73 GETTABLEKS                       R7 R7 K11 ["observeInputPins"]
       75 MOVE                             R8 R1
       76 CALL                             R7 1 1
       77 GETUPVAL                         R8 5
       78 GETTABLEKS                       R8 R8 K12 ["createComputed"]
       80 NEWCLOSURE                       R9 P1
       81 CAPTURE                          VAL R2
       82 CAPTURE                          VAL R7
       83 CAPTURE                          VAL R5
       84 CAPTURE                          VAL R6
       85 CALL                             R8 1 -1
       86 RETURN                           R8 -1

PROTO_37:
        0 JUMPIF                           R0 ; [+7]
        1 GETUPVAL                         R1 0
        2 GETTABLEKS                       R1 R1 K0 ["of"]
        4 NEWTABLE                         R2 0 0
        6 CALL                             R1 1 -1
        7 RETURN                           R1 -1
        8 GETUPVAL                         R1 0
        9 GETTABLEKS                       R1 R1 K1 ["observeChildrenWhichIsA"]
       11 MOVE                             R2 R0
       12 LOADK                            R3 K2 ["AnimationNodeDefinition"]
       13 CALL                             R1 2 -1
       14 RETURN                           R1 -1

PROTO_38:
        0 LOADK                            R4 K0 ["AnimationNodeDefinition"]
        1 NAMECALL                         R2 R0 K1 ["IsA"]
        3 CALL                             R2 2 1
        4 FASTCALL2K                       ASSERT R2 K2 ; [+4]
        6 LOADK                            R3 K2 ["Not correct type"]
        7 GETIMPORT                        R1 K4 [assert]
        9 CALL                             R1 2 0
       10 GETUPVAL                         R1 0
       11 GETTABLEKS                       R1 R1 K5 ["observeNodeInfo"]
       13 GETUPVAL                         R2 1
       14 MOVE                             R3 R0
       15 CALL                             R1 2 -1
       16 RETURN                           R1 -1

PROTO_39:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["switchMap"]
        3 MOVE                             R3 R1
        4 DUPCLOSURE                       R4 K1 [PROTO_37]
        5 CAPTURE                          UPVAL U0
        6 CALL                             R2 2 1
        7 GETUPVAL                         R3 0
        8 GETTABLEKS                       R3 R3 K2 ["forEach"]
       10 MOVE                             R4 R2
       11 NEWCLOSURE                       R5 P1
       12 CAPTURE                          UPVAL U1
       13 CAPTURE                          VAL R0
       14 CALL                             R3 2 1
       15 RETURN                           R3 1

PROTO_40:
        0 JUMPIF                           R0 ; [+7]
        1 GETUPVAL                         R1 0
        2 GETTABLEKS                       R1 R1 K0 ["of"]
        4 NEWTABLE                         R2 0 0
        6 CALL                             R1 1 -1
        7 RETURN                           R1 -1
        8 GETUPVAL                         R1 1
        9 GETTABLEKS                       R1 R1 K1 ["observeParameterNodeInstances"]
       11 MOVE                             R2 R0
       12 CALL                             R1 1 -1
       13 RETURN                           R1 -1

PROTO_41:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 JUMPIFNOT                        R1 ; [+1]
        3 JUMPIF                           R0 ; [+7]
        4 GETUPVAL                         R1 1
        5 GETTABLEKS                       R1 R1 K0 ["of"]
        7 NEWTABLE                         R2 0 0
        9 CALL                             R1 1 -1
       10 RETURN                           R1 -1
       11 GETUPVAL                         R1 1
       12 GETTABLEKS                       R1 R1 K1 ["observeChildrenWhichIsA"]
       14 MOVE                             R2 R0
       15 LOADK                            R3 K2 ["AnimationValueNodeDefinition"]
       16 CALL                             R1 2 -1
       17 RETURN                           R1 -1

PROTO_42:
        0 JUMPIF                           R0 ; [+6]
        1 GETUPVAL                         R1 0
        2 GETTABLEKS                       R1 R1 K0 ["of"]
        4 LOADB                            R2 0
        5 CALL                             R1 1 -1
        6 RETURN                           R1 -1
        7 GETUPVAL                         R1 1
        8 GETTABLEKS                       R1 R1 K1 ["observeFeatureMatchNodeInfo"]
       10 GETUPVAL                         R2 2
       11 GETUPVAL                         R3 3
       12 CALL                             R1 2 1
       13 RETURN                           R1 1

PROTO_43:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["switchMap"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["observeIsFeatureMatchNode"]
        6 MOVE                             R3 R0
        7 CALL                             R2 1 1
        8 NEWCLOSURE                       R3 P0
        9 CAPTURE                          UPVAL U0
       10 CAPTURE                          UPVAL U2
       11 CAPTURE                          UPVAL U3
       12 CAPTURE                          VAL R0
       13 CALL                             R1 2 -1
       14 RETURN                           R1 -1

PROTO_44:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 1
        3 GETUPVAL                         R2 1
        4 MOVE                             R3 R0
        5 CALL                             R2 1 1
        6 NEWTABLE                         R3 0 0
        8 MOVE                             R4 R1
        9 LOADNIL                          R5
       10 LOADNIL                          R6
       11 FORGPREP                         R4
       12 LOADK                            R12 K0 ["Folder"]
       13 NAMECALL                         R10 R8 K1 ["IsA"]
       15 CALL                             R10 2 1
       16 FASTCALL2K                       ASSERT R10 K2 ; [+4]
       18 LOADK                            R11 K2 ["non-folder instance observed for parameter node info lookup list"]
       19 GETIMPORT                        R9 K4 [assert]
       21 CALL                             R9 2 0
       22 GETUPVAL                         R9 2
       23 CALL                             R9 0 1
       24 JUMPIF                           R9 ; [+9]
       25 GETUPVAL                         R11 3
       26 GETTABLEKS                       R11 R11 K5 ["NODE_ATTRIBUTES"]
       28 GETTABLEKS                       R11 R11 K6 ["ParameterType"]
       30 NAMECALL                         R9 R8 K7 ["GetAttribute"]
       32 CALL                             R9 2 1
       33 JUMPIFNOT                        R9 ; [+13]
       34 MOVE                             R10 R3
       35 GETUPVAL                         R11 4
       36 GETTABLEKS                       R11 R11 K8 ["observeParameterNodeInfo"]
       38 GETUPVAL                         R12 5
       39 MOVE                             R13 R8
       40 CALL                             R11 2 1
       41 MOVE                             R12 R0
       42 CALL                             R11 1 -1
       43 FASTCALL                         TABLE_INSERT ; [+2]
       44 GETIMPORT                        R9 K11 [table.insert]
       46 CALL                             R9 -1 0
       47 FORGLOOP                         R4 2 ; [-36]
       49 GETUPVAL                         R4 6
       50 CALL                             R4 0 1
       51 JUMPIFNOT                        R4 ; [+35]
       52 MOVE                             R4 R2
       53 LOADNIL                          R5
       54 LOADNIL                          R6
       55 FORGPREP                         R4
       56 LOADK                            R12 K12 ["AnimationValueNodeDefinition"]
       57 NAMECALL                         R10 R8 K1 ["IsA"]
       59 CALL                             R10 2 1
       60 FASTCALL2K                       ASSERT R10 K13 ; [+4]
       62 LOADK                            R11 K13 ["non-value-node observed for parameter node info lookup list"]
       63 GETIMPORT                        R9 K4 [assert]
       65 CALL                             R9 2 0
       66 GETTABLEKS                       R9 R8 K14 ["NodeType"]
       68 GETIMPORT                        R10 K18 [Enum.AnimationValueNodeType.Expression]
       70 JUMPIFNOTEQ                      R9 R10 ; [+14]
       72 MOVE                             R10 R3
       73 GETUPVAL                         R11 4
       74 GETTABLEKS                       R11 R11 K19 ["observeExpressionValueNodeInfo"]
       76 GETUPVAL                         R12 5
       77 MOVE                             R13 R8
       78 CALL                             R11 2 1
       79 MOVE                             R12 R0
       80 CALL                             R11 1 -1
       81 FASTCALL                         TABLE_INSERT ; [+2]
       82 GETIMPORT                        R9 K11 [table.insert]
       84 CALL                             R9 -1 0
       85 FORGLOOP                         R4 2 ; [-30]
       87 GETUPVAL                         R4 7
       88 JUMPIFNOT                        R4 ; [+14]
       89 GETUPVAL                         R4 7
       90 MOVE                             R5 R0
       91 CALL                             R4 1 3
       92 FORGPREP                         R4
       93 JUMPIFNOT                        R8 ; [+7]
       94 FASTCALL2                        TABLE_INSERT R3 R8 ; [+5]
       96 MOVE                             R10 R3
       97 MOVE                             R11 R8
       98 GETIMPORT                        R9 K11 [table.insert]
      100 CALL                             R9 2 0
      101 FORGLOOP                         R4 2 ; [-9]
      103 GETIMPORT                        R4 K21 [table.freeze]
      105 MOVE                             R5 R3
      106 CALL                             R4 1 -1
      107 RETURN                           R4 -1

PROTO_45:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["switchMap"]
        3 MOVE                             R4 R1
        4 DUPCLOSURE                       R5 K1 [PROTO_40]
        5 CAPTURE                          UPVAL U0
        6 CAPTURE                          UPVAL U1
        7 CALL                             R3 2 1
        8 GETUPVAL                         R4 0
        9 GETTABLEKS                       R4 R4 K0 ["switchMap"]
       11 MOVE                             R5 R1
       12 DUPCLOSURE                       R6 K2 [PROTO_41]
       13 CAPTURE                          UPVAL U2
       14 CAPTURE                          UPVAL U0
       15 CALL                             R4 2 1
       16 GETUPVAL                         R6 3
       17 CALL                             R6 0 1
       18 JUMPIFNOT                        R6 ; [+12]
       19 JUMPIF                           R2 ; [+11]
       20 GETUPVAL                         R5 0
       21 GETTABLEKS                       R5 R5 K3 ["forEach"]
       23 MOVE                             R6 R4
       24 NEWCLOSURE                       R7 P2
       25 CAPTURE                          UPVAL U0
       26 CAPTURE                          UPVAL U4
       27 CAPTURE                          UPVAL U1
       28 CAPTURE                          VAL R0
       29 CALL                             R5 2 1
       30 JUMP                             ; [+1]
       31 LOADNIL                          R5
       32 GETUPVAL                         R6 5
       33 GETTABLEKS                       R6 R6 K4 ["createComputed"]
       35 NEWCLOSURE                       R7 P3
       36 CAPTURE                          VAL R3
       37 CAPTURE                          VAL R4
       38 CAPTURE                          UPVAL U6
       39 CAPTURE                          UPVAL U7
       40 CAPTURE                          UPVAL U1
       41 CAPTURE                          VAL R0
       42 CAPTURE                          UPVAL U8
       43 CAPTURE                          VAL R5
       44 CALL                             R6 1 1
       45 RETURN                           R6 1

PROTO_46:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 JUMPIFNOT                        R1 ; [+1]
        3 JUMPIF                           R0 ; [+7]
        4 GETUPVAL                         R1 1
        5 GETTABLEKS                       R1 R1 K0 ["of"]
        7 NEWTABLE                         R2 0 0
        9 CALL                             R1 1 -1
       10 RETURN                           R1 -1
       11 GETUPVAL                         R1 1
       12 GETTABLEKS                       R1 R1 K1 ["observeChildrenWhichIsA"]
       14 MOVE                             R2 R0
       15 LOADK                            R3 K2 ["AnimationValueNodeDefinition"]
       16 CALL                             R1 2 -1
       17 RETURN                           R1 -1

PROTO_47:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["of"]
        3 DUPTABLE                         R2 K2 [{"nodeId"}]
        4 GETUPVAL                         R3 1
        5 MOVE                             R5 R0
        6 NAMECALL                         R3 R3 K3 ["instanceToId"]
        8 CALL                             R3 2 1
        9 SETTABLEKS                       R3 R2 K1 ["nodeId"]
       11 CALL                             R1 1 -1
       12 RETURN                           R1 -1

PROTO_48:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["switchMap"]
        3 MOVE                             R3 R1
        4 DUPCLOSURE                       R4 K1 [PROTO_46]
        5 CAPTURE                          UPVAL U1
        6 CAPTURE                          UPVAL U0
        7 CALL                             R2 2 1
        8 GETUPVAL                         R3 0
        9 GETTABLEKS                       R3 R3 K2 ["forEach"]
       11 MOVE                             R4 R2
       12 NEWCLOSURE                       R5 P1
       13 CAPTURE                          UPVAL U0
       14 CAPTURE                          VAL R0
       15 CALL                             R3 2 -1
       16 RETURN                           R3 -1

PROTO_49:
        0 JUMPIF                           R0 ; [+7]
        1 GETUPVAL                         R1 0
        2 GETTABLEKS                       R1 R1 K0 ["of"]
        4 NEWTABLE                         R2 0 0
        6 CALL                             R1 1 -1
        7 RETURN                           R1 -1
        8 GETUPVAL                         R1 0
        9 GETTABLEKS                       R1 R1 K1 ["observeChildrenWhichIsA"]
       11 MOVE                             R2 R0
       12 LOADK                            R3 K2 ["AnimationValueNodeDefinition"]
       13 CALL                             R1 2 -1
       14 RETURN                           R1 -1

PROTO_50:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 1
        3 NEWTABLE                         R2 0 0
        5 MOVE                             R3 R1
        6 LOADNIL                          R4
        7 LOADNIL                          R5
        8 FORGPREP                         R3
        9 LOADK                            R11 K0 ["AnimationValueNodeDefinition"]
       10 NAMECALL                         R9 R7 K1 ["IsA"]
       12 CALL                             R9 2 1
       13 FASTCALL2K                       ASSERT R9 K2 ; [+4]
       15 LOADK                            R10 K2 ["non-value-node observed for expression nodes"]
       16 GETIMPORT                        R8 K4 [assert]
       18 CALL                             R8 2 0
       19 GETTABLEKS                       R8 R7 K5 ["NodeType"]
       21 GETIMPORT                        R9 K9 [Enum.AnimationValueNodeType.Expression]
       23 JUMPIFNOTEQ                      R8 R9 ; [+23]
       25 GETUPVAL                         R9 1
       26 GETTABLEKS                       R9 R9 K11 ["attributes"]
       28 GETTABLEKS                       R9 R9 K12 ["observeString"]
       30 MOVE                             R10 R7
       31 GETUPVAL                         R11 2
       32 GETTABLEKS                       R11 R11 K13 ["NODE_ATTRIBUTES"]
       34 GETTABLEKS                       R11 R11 K8 ["Expression"]
       36 CALL                             R9 2 1
       37 MOVE                             R10 R0
       38 CALL                             R9 1 1
       39 ORK                              R8 R9 K10 [""]
       40 GETUPVAL                         R9 3
       41 MOVE                             R11 R7
       42 NAMECALL                         R9 R9 K14 ["instanceToId"]
       44 CALL                             R9 2 1
       45 JUMPIFNOT                        R9 ; [+1]
       46 SETTABLE                         R8 R2 R9
       47 FORGLOOP                         R3 2 ; [-39]
       49 GETIMPORT                        R3 K17 [table.freeze]
       51 MOVE                             R4 R2
       52 CALL                             R3 1 -1
       53 RETURN                           R3 -1

PROTO_51:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["switchMap"]
        3 MOVE                             R3 R1
        4 DUPCLOSURE                       R4 K1 [PROTO_49]
        5 CAPTURE                          UPVAL U0
        6 CALL                             R2 2 1
        7 GETUPVAL                         R3 1
        8 GETTABLEKS                       R3 R3 K2 ["createComputed"]
       10 NEWCLOSURE                       R4 P1
       11 CAPTURE                          VAL R2
       12 CAPTURE                          UPVAL U2
       13 CAPTURE                          UPVAL U3
       14 CAPTURE                          VAL R0
       15 CALL                             R3 1 -1
       16 RETURN                           R3 -1

PROTO_52:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["observeRenderInfo"]
        3 GETUPVAL                         R2 1
        4 GETUPVAL                         R3 2
        5 MOVE                             R4 R0
        6 CALL                             R1 3 -1
        7 RETURN                           R1 -1

PROTO_53:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 1
        3 NEWTABLE                         R2 0 0
        5 MOVE                             R3 R1
        6 LOADNIL                          R4
        7 LOADNIL                          R5
        8 FORGPREP                         R3
        9 JUMPIFNOT                        R7 ; [+3]
       10 GETTABLEKS                       R8 R7 K0 ["nodeId"]
       12 SETTABLE                         R7 R2 R8
       13 FORGLOOP                         R3 2 ; [-5]
       15 GETIMPORT                        R3 K3 [table.freeze]
       17 MOVE                             R4 R2
       18 CALL                             R3 1 -1
       19 RETURN                           R3 -1

PROTO_54:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["forEach"]
        3 MOVE                             R4 R2
        4 NEWCLOSURE                       R5 P0
        5 CAPTURE                          UPVAL U1
        6 CAPTURE                          VAL R0
        7 CAPTURE                          VAL R1
        8 CALL                             R3 2 1
        9 GETUPVAL                         R4 2
       10 GETTABLEKS                       R4 R4 K1 ["createComputed"]
       12 NEWCLOSURE                       R5 P1
       13 CAPTURE                          VAL R3
       14 CALL                             R4 1 -1
       15 RETURN                           R4 -1

PROTO_55:
        0 JUMPIF                           R0 ; [+6]
        1 GETUPVAL                         R1 0
        2 GETTABLEKS                       R1 R1 K0 ["of"]
        4 LOADNIL                          R2
        5 CALL                             R1 1 -1
        6 RETURN                           R1 -1
        7 GETUPVAL                         R1 1
        8 GETTABLEKS                       R1 R1 K1 ["attributes"]
       10 GETTABLEKS                       R1 R1 K2 ["observeVector2"]
       12 MOVE                             R2 R0
       13 GETUPVAL                         R3 2
       14 GETTABLEKS                       R3 R3 K3 ["NODE_ATTRIBUTES"]
       16 GETTABLEKS                       R3 R3 K4 ["Position"]
       18 CALL                             R1 2 -1
       19 RETURN                           R1 -1

PROTO_56:
        0 JUMPIF                           R0 ; [+6]
        1 GETUPVAL                         R1 0
        2 GETTABLEKS                       R1 R1 K0 ["of"]
        4 LOADNIL                          R2
        5 CALL                             R1 1 -1
        6 RETURN                           R1 -1
        7 GETUPVAL                         R1 1
        8 GETTABLEKS                       R1 R1 K1 ["attributes"]
       10 GETTABLEKS                       R1 R1 K2 ["observeVector2"]
       12 MOVE                             R2 R0
       13 GETUPVAL                         R3 2
       14 GETTABLEKS                       R3 R3 K3 ["NODE_ATTRIBUTES"]
       16 GETTABLEKS                       R3 R3 K4 ["Size"]
       18 CALL                             R1 2 -1
       19 RETURN                           R1 -1

PROTO_57:
        0 JUMPIF                           R0 ; [+6]
        1 GETUPVAL                         R1 0
        2 GETTABLEKS                       R1 R1 K0 ["of"]
        4 LOADNIL                          R2
        5 CALL                             R1 1 -1
        6 RETURN                           R1 -1
        7 GETUPVAL                         R1 1
        8 GETTABLEKS                       R1 R1 K1 ["attributes"]
       10 GETTABLEKS                       R1 R1 K2 ["observeBoolean"]
       12 MOVE                             R2 R0
       13 GETUPVAL                         R3 2
       14 GETTABLEKS                       R3 R3 K3 ["NODE_ATTRIBUTES"]
       16 GETTABLEKS                       R3 R3 K4 ["Collapsed"]
       18 CALL                             R1 2 -1
       19 RETURN                           R1 -1

PROTO_58:
        0 JUMPIF                           R0 ; [+6]
        1 GETUPVAL                         R1 0
        2 GETTABLEKS                       R1 R1 K0 ["of"]
        4 LOADNIL                          R2
        5 CALL                             R1 1 -1
        6 RETURN                           R1 -1
        7 GETUPVAL                         R1 1
        8 GETTABLEKS                       R1 R1 K1 ["attributes"]
       10 GETTABLEKS                       R1 R1 K2 ["observeNumber"]
       12 MOVE                             R2 R0
       13 GETUPVAL                         R3 2
       14 GETTABLEKS                       R3 R3 K3 ["NODE_ATTRIBUTES"]
       16 GETTABLEKS                       R3 R3 K4 ["ZIndex"]
       18 CALL                             R1 2 -1
       19 RETURN                           R1 -1

PROTO_59:
        0 JUMPIF                           R0 ; [+6]
        1 GETUPVAL                         R1 0
        2 GETTABLEKS                       R1 R1 K0 ["of"]
        4 LOADNIL                          R2
        5 CALL                             R1 1 -1
        6 RETURN                           R1 -1
        7 GETUPVAL                         R1 1
        8 GETTABLEKS                       R1 R1 K1 ["attributes"]
       10 GETTABLEKS                       R1 R1 K2 ["observeString"]
       12 MOVE                             R2 R0
       13 GETUPVAL                         R3 2
       14 GETTABLEKS                       R3 R3 K3 ["NODE_ATTRIBUTES"]
       16 GETTABLEKS                       R3 R3 K4 ["ViewState"]
       18 CALL                             R1 2 -1
       19 RETURN                           R1 -1

PROTO_60:
        0 GETIMPORT                        R1 K2 [table.freeze]
        2 DUPTABLE                         R2 K10 [{"nodeId", "position", "size", "isCollapsed", "isSelected", "zIndex", "viewState"}]
        3 GETUPVAL                         R3 0
        4 SETTABLEKS                       R3 R2 K3 ["nodeId"]
        6 GETUPVAL                         R3 1
        7 MOVE                             R4 R0
        8 CALL                             R3 1 1
        9 JUMPIF                           R3 ; [+2]
       10 GETIMPORT                        R3 K13 [Vector2.zero]
       12 SETTABLEKS                       R3 R2 K4 ["position"]
       14 GETUPVAL                         R3 2
       15 MOVE                             R4 R0
       16 CALL                             R3 1 1
       17 JUMPIF                           R3 ; [+2]
       18 GETIMPORT                        R3 K13 [Vector2.zero]
       20 SETTABLEKS                       R3 R2 K5 ["size"]
       22 GETUPVAL                         R4 3
       23 MOVE                             R5 R0
       24 CALL                             R4 1 1
       25 ORK                              R3 R4 K14 [False]
       26 SETTABLEKS                       R3 R2 K6 ["isCollapsed"]
       28 GETUPVAL                         R4 4
       29 MOVE                             R5 R0
       30 CALL                             R4 1 1
       31 ORK                              R3 R4 K14 [False]
       32 SETTABLEKS                       R3 R2 K7 ["isSelected"]
       34 GETUPVAL                         R4 5
       35 MOVE                             R5 R0
       36 CALL                             R4 1 1
       37 ORK                              R3 R4 K15 [0]
       38 SETTABLEKS                       R3 R2 K8 ["zIndex"]
       40 GETUPVAL                         R4 6
       41 JUMPIFNOT                        R4 ; [+4]
       42 GETUPVAL                         R3 6
       43 MOVE                             R4 R0
       44 CALL                             R3 1 1
       45 JUMP                             ; [+1]
       46 LOADNIL                          R3
       47 SETTABLEKS                       R3 R2 K9 ["viewState"]
       49 CALL                             R1 1 -1
       50 RETURN                           R1 -1

PROTO_61:
        0 MOVE                             R5 R2
        1 NAMECALL                         R3 R0 K0 ["idToInstance"]
        3 CALL                             R3 2 1
        4 JUMPIF                           R3 ; [+6]
        5 GETUPVAL                         R4 0
        6 GETTABLEKS                       R4 R4 K1 ["of"]
        8 LOADNIL                          R5
        9 CALL                             R4 1 -1
       10 RETURN                           R4 -1
       11 GETUPVAL                         R4 1
       12 GETTABLEKS                       R4 R4 K2 ["observeOrCreateConfigInstance"]
       14 MOVE                             R5 R3
       15 GETUPVAL                         R6 2
       16 GETTABLEKS                       R6 R6 K3 ["NODE_CONFIGURATION_NAME"]
       18 CALL                             R4 2 1
       19 GETUPVAL                         R5 0
       20 GETTABLEKS                       R5 R5 K4 ["switchMap"]
       22 MOVE                             R6 R4
       23 DUPCLOSURE                       R7 K5 [PROTO_55]
       24 CAPTURE                          UPVAL U0
       25 CAPTURE                          UPVAL U3
       26 CAPTURE                          UPVAL U2
       27 CALL                             R5 2 1
       28 GETUPVAL                         R6 0
       29 GETTABLEKS                       R6 R6 K4 ["switchMap"]
       31 MOVE                             R7 R4
       32 DUPCLOSURE                       R8 K6 [PROTO_56]
       33 CAPTURE                          UPVAL U0
       34 CAPTURE                          UPVAL U3
       35 CAPTURE                          UPVAL U2
       36 CALL                             R6 2 1
       37 GETUPVAL                         R7 0
       38 GETTABLEKS                       R7 R7 K4 ["switchMap"]
       40 MOVE                             R8 R4
       41 DUPCLOSURE                       R9 K7 [PROTO_57]
       42 CAPTURE                          UPVAL U0
       43 CAPTURE                          UPVAL U3
       44 CAPTURE                          UPVAL U2
       45 CALL                             R7 2 1
       46 GETUPVAL                         R8 0
       47 GETTABLEKS                       R8 R8 K4 ["switchMap"]
       49 MOVE                             R9 R4
       50 DUPCLOSURE                       R10 K8 [PROTO_58]
       51 CAPTURE                          UPVAL U0
       52 CAPTURE                          UPVAL U3
       53 CAPTURE                          UPVAL U2
       54 CALL                             R8 2 1
       55 GETUPVAL                         R10 4
       56 CALL                             R10 0 1
       57 JUMPIFNOT                        R10 ; [+10]
       58 GETUPVAL                         R9 0
       59 GETTABLEKS                       R9 R9 K4 ["switchMap"]
       61 MOVE                             R10 R4
       62 DUPCLOSURE                       R11 K9 [PROTO_59]
       63 CAPTURE                          UPVAL U0
       64 CAPTURE                          UPVAL U3
       65 CAPTURE                          UPVAL U2
       66 CALL                             R9 2 1
       67 JUMP                             ; [+1]
       68 LOADNIL                          R9
       69 MOVE                             R12 R3
       70 NAMECALL                         R10 R1 K10 ["observeIsSelected"]
       72 CALL                             R10 2 1
       73 GETUPVAL                         R11 5
       74 GETTABLEKS                       R11 R11 K11 ["createComputed"]
       76 NEWCLOSURE                       R12 P5
       77 CAPTURE                          VAL R2
       78 CAPTURE                          VAL R5
       79 CAPTURE                          VAL R6
       80 CAPTURE                          VAL R7
       81 CAPTURE                          VAL R10
       82 CAPTURE                          VAL R8
       83 CAPTURE                          VAL R9
       84 CALL                             R11 1 -1
       85 RETURN                           R11 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["AnimationClipProvider"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [script]
        9 LOADK                            R3 K6 ["AnimationEditor"]
       10 NAMECALL                         R1 R1 K7 ["FindFirstAncestor"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K9 [require]
       15 GETTABLEKS                       R3 R1 K10 ["Util"]
       17 GETTABLEKS                       R3 R3 K11 ["Constants"]
       19 CALL                             R2 1 1
       20 GETIMPORT                        R3 K9 [require]
       22 GETTABLEKS                       R4 R1 K12 ["Contexts"]
       24 GETTABLEKS                       R4 R4 K13 ["NativeGraphContext"]
       26 GETTABLEKS                       R4 R4 K14 ["FeatureMatchNodeUtils"]
       28 CALL                             R3 1 1
       29 GETIMPORT                        R4 K9 [require]
       31 GETTABLEKS                       R5 R1 K10 ["Util"]
       33 GETTABLEKS                       R5 R5 K15 ["Instances"]
       35 GETTABLEKS                       R5 R5 K16 ["InstanceRegistry"]
       37 CALL                             R4 1 1
       38 GETIMPORT                        R5 K9 [require]
       40 GETTABLEKS                       R6 R1 K10 ["Util"]
       42 GETTABLEKS                       R6 R6 K15 ["Instances"]
       44 GETTABLEKS                       R6 R6 K17 ["InstanceSelectionRegistry"]
       46 CALL                             R5 1 1
       47 GETIMPORT                        R6 K9 [require]
       49 GETIMPORT                        R7 K5 [script]
       51 GETTABLEKS                       R7 R7 K18 ["Parent"]
       53 GETTABLEKS                       R7 R7 K19 ["NativeNodeConfigUtils"]
       55 CALL                             R6 1 1
       56 GETIMPORT                        R7 K9 [require]
       58 GETTABLEKS                       R8 R1 K18 ["Parent"]
       60 GETTABLEKS                       R8 R8 K20 ["NodeGraphing"]
       62 CALL                             R7 1 1
       63 GETIMPORT                        R8 K9 [require]
       65 GETTABLEKS                       R9 R1 K21 ["NodeViewTypes"]
       67 CALL                             R8 1 1
       68 GETIMPORT                        R9 K9 [require]
       70 GETTABLEKS                       R10 R1 K10 ["Util"]
       72 GETTABLEKS                       R10 R10 K22 ["Signals"]
       74 GETTABLEKS                       R10 R10 K23 ["Experimental"]
       76 GETTABLEKS                       R10 R10 K24 ["SignalExperimentalUtils"]
       78 CALL                             R9 1 1
       79 GETIMPORT                        R10 K9 [require]
       81 GETTABLEKS                       R11 R1 K18 ["Parent"]
       83 GETTABLEKS                       R11 R11 K22 ["Signals"]
       85 CALL                             R10 1 1
       86 GETIMPORT                        R11 K9 [require]
       88 GETTABLEKS                       R12 R1 K10 ["Util"]
       90 GETTABLEKS                       R12 R12 K22 ["Signals"]
       92 GETTABLEKS                       R12 R12 K25 ["SignalsInstanceUtils"]
       94 CALL                             R11 1 1
       95 GETIMPORT                        R12 K9 [require]
       97 GETTABLEKS                       R13 R1 K10 ["Util"]
       99 GETTABLEKS                       R13 R13 K22 ["Signals"]
      101 GETTABLEKS                       R13 R13 K26 ["TypedInstanceSignals"]
      103 CALL                             R12 1 1
      104 GETIMPORT                        R13 K9 [require]
      106 GETTABLEKS                       R14 R1 K27 ["Flags"]
      108 GETTABLEKS                       R14 R14 K28 ["getFFlagAnimGraphUIDisallowParameterNodeDeletionOnNodeDelete"]
      110 CALL                             R13 1 1
      111 GETIMPORT                        R14 K9 [require]
      113 GETTABLEKS                       R15 R1 K27 ["Flags"]
      115 GETTABLEKS                       R15 R15 K29 ["getFFlagAnimGraphUIEnableExpressionNodes"]
      117 CALL                             R14 1 1
      118 GETIMPORT                        R15 K9 [require]
      120 GETTABLEKS                       R16 R1 K27 ["Flags"]
      122 GETTABLEKS                       R16 R16 K30 ["getFFlagAnimGraphUIEnableFeatureMatchNode"]
      124 CALL                             R15 1 1
      125 GETIMPORT                        R16 K9 [require]
      127 GETTABLEKS                       R17 R1 K27 ["Flags"]
      129 GETTABLEKS                       R17 R17 K31 ["getFFlagAnimGraphUIEnableValueNodes"]
      131 CALL                             R16 1 1
      132 NEWTABLE                         R17 16 0
      134 DUPCLOSURE                       R18 K32 [PROTO_2]
      135 CAPTURE                          VAL R11
      136 CAPTURE                          VAL R13
      137 CAPTURE                          VAL R12
      138 CAPTURE                          VAL R2
      139 SETTABLEKS                       R18 R17 K33 ["observeParameterNodeInstances"]
      141 DUPCLOSURE                       R18 K34 [PROTO_6]
      142 CAPTURE                          VAL R13
      143 CAPTURE                          VAL R11
      144 CAPTURE                          VAL R12
      145 CAPTURE                          VAL R2
      146 CAPTURE                          VAL R9
      147 SETTABLEKS                       R18 R17 K35 ["observeParameterDefinitions"]
      149 DUPCLOSURE                       R18 K36 [PROTO_14]
      150 CAPTURE                          VAL R13
      151 CAPTURE                          VAL R11
      152 CAPTURE                          VAL R12
      153 CAPTURE                          VAL R2
      154 CAPTURE                          VAL R9
      155 SETTABLEKS                       R18 R17 K37 ["observeParameterNodeInfo"]
      157 DUPCLOSURE                       R18 K38 [PROTO_17]
      158 CAPTURE                          VAL R12
      159 CAPTURE                          VAL R9
      160 CAPTURE                          VAL R2
      161 SETTABLEKS                       R18 R17 K39 ["observeExpressionValueNodeInfo"]
      163 DUPCLOSURE                       R18 K40 [PROTO_19]
      164 CAPTURE                          VAL R12
      165 CAPTURE                          VAL R3
      166 CAPTURE                          VAL R9
      167 CAPTURE                          VAL R2
      168 SETTABLEKS                       R18 R17 K41 ["observeFeatureMatchNodeInfo"]
      170 DUPCLOSURE                       R18 K42 [PROTO_29]
      171 CAPTURE                          VAL R11
      172 CAPTURE                          VAL R17
      173 CAPTURE                          VAL R9
      174 CAPTURE                          VAL R0
      175 CAPTURE                          VAL R12
      176 SETTABLEKS                       R18 R17 K43 ["observeNodeProps"]
      178 DUPCLOSURE                       R18 K44 [PROTO_31]
      179 CAPTURE                          VAL R12
      180 CAPTURE                          VAL R9
      181 SETTABLEKS                       R18 R17 K45 ["observeNodeType"]
      183 DUPCLOSURE                       R18 K46 [PROTO_33]
      184 CAPTURE                          VAL R12
      185 CAPTURE                          VAL R9
      186 SETTABLEKS                       R18 R17 K47 ["observeValueNodeType"]
      188 DUPCLOSURE                       R18 K48 [PROTO_36]
      189 CAPTURE                          VAL R2
      190 CAPTURE                          VAL R6
      191 CAPTURE                          VAL R11
      192 CAPTURE                          VAL R12
      193 CAPTURE                          VAL R17
      194 CAPTURE                          VAL R9
      195 SETTABLEKS                       R18 R17 K49 ["observeNodeInfo"]
      197 DUPCLOSURE                       R18 K50 [PROTO_39]
      198 CAPTURE                          VAL R11
      199 CAPTURE                          VAL R17
      200 SETTABLEKS                       R18 R17 K51 ["observeNodeInfoLookupList"]
      202 DUPCLOSURE                       R18 K52 [PROTO_45]
      203 CAPTURE                          VAL R11
      204 CAPTURE                          VAL R17
      205 CAPTURE                          VAL R16
      206 CAPTURE                          VAL R15
      207 CAPTURE                          VAL R3
      208 CAPTURE                          VAL R9
      209 CAPTURE                          VAL R13
      210 CAPTURE                          VAL R2
      211 CAPTURE                          VAL R14
      212 SETTABLEKS                       R18 R17 K53 ["observeParameterNodeInfoLookupList"]
      214 DUPCLOSURE                       R18 K54 [PROTO_48]
      215 CAPTURE                          VAL R11
      216 CAPTURE                          VAL R16
      217 SETTABLEKS                       R18 R17 K55 ["observeValueNodeInfoLookupList"]
      219 DUPCLOSURE                       R18 K56 [PROTO_51]
      220 CAPTURE                          VAL R11
      221 CAPTURE                          VAL R9
      222 CAPTURE                          VAL R12
      223 CAPTURE                          VAL R2
      224 SETTABLEKS                       R18 R17 K57 ["observeExpressionNodes"]
      226 DUPCLOSURE                       R18 K58 [PROTO_54]
      227 CAPTURE                          VAL R11
      228 CAPTURE                          VAL R17
      229 CAPTURE                          VAL R9
      230 SETTABLEKS                       R18 R17 K59 ["observeRenderInfoMap"]
      232 DUPCLOSURE                       R18 K60 [PROTO_61]
      233 CAPTURE                          VAL R11
      234 CAPTURE                          VAL R6
      235 CAPTURE                          VAL R2
      236 CAPTURE                          VAL R12
      237 CAPTURE                          VAL R15
      238 CAPTURE                          VAL R9
      239 SETTABLEKS                       R18 R17 K61 ["observeRenderInfo"]
      241 RETURN                           R17 1
