PROTO_0:
        0 GETTABLEKS                       R4 R2 K0 ["parameterName"]
        2 JUMPIF                           R4 ; [+6]
        3 LOADK                            R4 K1 ["%*Parameter"]
        4 GETTABLEKS                       R6 R2 K2 ["parameterType"]
        6 NAMECALL                         R4 R4 K3 ["format"]
        8 CALL                             R4 2 1
        9 MOVE                             R5 R4
       10 GETUPVAL                         R6 0
       11 GETTABLEKS                       R6 R6 K4 ["getParameterInstanceName"]
       13 MOVE                             R7 R5
       14 CALL                             R6 1 1
       15 JUMPIF                           R3 ; [+21]
       16 LOADN                            R7 0
       17 MOVE                             R10 R6
       18 NAMECALL                         R8 R1 K5 ["FindFirstChild"]
       20 CALL                             R8 2 1
       21 JUMPIFNOT                        R8 ; [+15]
       22 ADDK                             R7 R7 K6 [1]
       23 GETIMPORT                        R8 K8 [string.format]
       25 LOADK                            R9 K9 ["%s%d"]
       26 MOVE                             R10 R4
       27 MOVE                             R11 R7
       28 CALL                             R8 3 1
       29 MOVE                             R5 R8
       30 GETUPVAL                         R8 0
       31 GETTABLEKS                       R8 R8 K4 ["getParameterInstanceName"]
       33 MOVE                             R9 R5
       34 CALL                             R8 1 1
       35 MOVE                             R6 R8
       36 JUMPBACK                         ; [-20]
       37 GETUPVAL                         R7 1
       38 CALL                             R7 0 1
       39 JUMPIFNOT                        R7 ; [+15]
       40 GETUPVAL                         R7 0
       41 GETTABLEKS                       R7 R7 K10 ["getOrCreateParameterDefinition"]
       43 MOVE                             R8 R1
       44 MOVE                             R9 R5
       45 GETTABLEKS                       R10 R2 K2 ["parameterType"]
       47 CALL                             R7 3 1
       48 GETUPVAL                         R8 0
       49 GETTABLEKS                       R8 R8 K11 ["createParameterNode"]
       51 MOVE                             R9 R0
       52 MOVE                             R10 R7
       53 CALL                             R8 2 -1
       54 RETURN                           R8 -1
       55 GETIMPORT                        R7 K14 [Instance.new]
       57 LOADK                            R8 K15 ["Folder"]
       58 CALL                             R7 1 1
       59 SETTABLEKS                       R6 R7 K16 ["Name"]
       61 GETUPVAL                         R10 2
       62 GETTABLEKS                       R10 R10 K17 ["NODE_ATTRIBUTES"]
       64 GETTABLEKS                       R10 R10 K18 ["ParameterType"]
       66 NAMECALL                         R8 R7 K19 ["GetAttribute"]
       68 CALL                             R8 2 1
       69 JUMPIF                           R8 ; [+19]
       70 GETUPVAL                         R10 2
       71 GETTABLEKS                       R10 R10 K17 ["NODE_ATTRIBUTES"]
       73 GETTABLEKS                       R10 R10 K18 ["ParameterType"]
       75 GETTABLEKS                       R11 R2 K2 ["parameterType"]
       77 NAMECALL                         R8 R7 K20 ["SetAttribute"]
       79 CALL                             R8 3 0
       80 GETUPVAL                         R10 2
       81 GETTABLEKS                       R10 R10 K17 ["NODE_ATTRIBUTES"]
       83 GETTABLEKS                       R10 R10 K21 ["BindingName"]
       85 MOVE                             R11 R5
       86 NAMECALL                         R8 R7 K20 ["SetAttribute"]
       88 CALL                             R8 3 0
       89 SETTABLEKS                       R1 R7 K22 ["Parent"]
       91 MOVE                             R10 R7
       92 NAMECALL                         R8 R0 K23 ["instanceToId"]
       94 CALL                             R8 2 0
       95 RETURN                           R7 1

PROTO_1:
        0 GETTABLEKS                       R3 R2 K0 ["parameterType"]
        2 GETTABLEKS                       R4 R2 K1 ["parameterName"]
        4 GETUPVAL                         R5 0
        5 CALL                             R5 0 1
        6 JUMPIFNOT                        R5 ; [+16]
        7 GETUPVAL                         R5 1
        8 GETTABLEKS                       R5 R5 K2 ["getParameterDefinitionInstance"]
       10 MOVE                             R6 R1
       11 MOVE                             R7 R4
       12 CALL                             R5 2 1
       13 JUMPIF                           R5 ; [+2]
       14 LOADNIL                          R6
       15 RETURN                           R6 1
       16 GETUPVAL                         R6 1
       17 GETTABLEKS                       R6 R6 K3 ["createParameterNode"]
       19 MOVE                             R7 R0
       20 MOVE                             R8 R5
       21 CALL                             R6 2 -1
       22 RETURN                           R6 -1
       23 GETUPVAL                         R5 1
       24 GETTABLEKS                       R5 R5 K4 ["getParameterInstanceName"]
       26 MOVE                             R6 R4
       27 CALL                             R5 1 1
       28 MOVE                             R8 R5
       29 NAMECALL                         R6 R1 K5 ["FindFirstChild"]
       31 CALL                             R6 2 1
       32 JUMPIF                           R6 ; [+2]
       33 LOADNIL                          R7
       34 RETURN                           R7 1
       35 FASTCALL2K                       ASSERT R3 K6 ; [+5]
       37 MOVE                             R8 R3
       38 LOADK                            R9 K6 ["Parameter type must be provided for createExistingParameterInstance"]
       39 GETIMPORT                        R7 K8 [assert]
       41 CALL                             R7 2 0
       42 GETUPVAL                         R7 1
       43 GETTABLEKS                       R7 R7 K9 ["getOrCreateParameterInstance"]
       45 MOVE                             R8 R0
       46 MOVE                             R9 R1
       47 DUPTABLE                         R10 K10 [{"parameterType", "parameterName"}]
       48 SETTABLEKS                       R3 R10 K0 ["parameterType"]
       50 SETTABLEKS                       R4 R10 K1 ["parameterName"]
       52 LOADB                            R11 1
       53 CALL                             R7 4 1
       54 MOVE                             R10 R7
       55 NAMECALL                         R8 R0 K11 ["instanceToId"]
       57 CALL                             R8 2 0
       58 GETUPVAL                         R10 2
       59 GETTABLEKS                       R10 R10 K12 ["NODE_ATTRIBUTES"]
       61 GETTABLEKS                       R10 R10 K13 ["ParameterType"]
       63 MOVE                             R11 R3
       64 NAMECALL                         R8 R7 K14 ["SetAttribute"]
       66 CALL                             R8 3 0
       67 GETUPVAL                         R10 2
       68 GETTABLEKS                       R10 R10 K12 ["NODE_ATTRIBUTES"]
       70 GETTABLEKS                       R10 R10 K15 ["BindingName"]
       72 MOVE                             R11 R4
       73 NAMECALL                         R8 R7 K14 ["SetAttribute"]
       75 CALL                             R8 3 0
       76 RETURN                           R7 1

PROTO_2:
        0 JUMPIF                           R0 ; [+1]
        1 RETURN                           R0 0
        2 MOVE                             R1 R0
        3 LOADNIL                          R2
        4 LOADNIL                          R3
        5 FORGPREP                         R1
        6 GETTABLEKS                       R6 R5 K0 ["Name"]
        8 GETUPVAL                         R7 0
        9 JUMPIFNOTEQ                      R6 R7 ; [+14]
       11 GETTABLEKS                       R7 R5 K1 ["Type"]
       13 JUMPIFNOT                        R7 ; [+3]
       14 GETTABLEKS                       R6 R5 K1 ["Type"]
       16 JUMPIF                           R6 ; [+6]
       17 GETTABLEKS                       R7 R5 K2 ["Value"]
       19 FASTCALL1                        TYPE R7 ; [+2]
       20 GETIMPORT                        R6 K4 [type]
       22 CALL                             R6 1 1
       23 RETURN                           R6 1
       24 FORGLOOP                         R1 2 ; [-19]
       26 RETURN                           R0 0

PROTO_3:
        0 LOADNIL                          R2
        1 GETUPVAL                         R4 0
        2 CALL                             R4 0 1
        3 JUMPIFNOT                        R4 ; [+12]
        4 GETTABLEKS                       R4 R0 K0 ["EnumType"]
        6 GETIMPORT                        R5 K3 [Enum.AnimationValueNodeType]
        8 JUMPIFNOTEQ                      R4 R5 ; [+7]
       10 GETUPVAL                         R3 1
       11 MOVE                             R5 R0
       12 NAMECALL                         R3 R3 K4 ["GetAnimationValueNodeDefinition"]
       14 CALL                             R3 2 1
       15 JUMP                             ; [+5]
       16 GETUPVAL                         R3 1
       17 MOVE                             R5 R0
       18 NAMECALL                         R3 R3 K5 ["GetAnimationNodeDefinition"]
       20 CALL                             R3 2 1
       21 NEWCLOSURE                       R4 P0
       22 CAPTURE                          VAL R1
       23 MOVE                             R5 R4
       24 GETTABLEKS                       R6 R3 K6 ["Properties"]
       26 CALL                             R5 1 1
       27 MOVE                             R2 R5
       28 JUMPIF                           R2 ; [+13]
       29 GETTABLEKS                       R5 R3 K7 ["Inputs"]
       31 LOADNIL                          R6
       32 LOADNIL                          R7
       33 FORGPREP                         R5
       34 MOVE                             R10 R4
       35 GETTABLEKS                       R11 R9 K6 ["Properties"]
       37 CALL                             R10 1 1
       38 MOVE                             R2 R10
       39 JUMPIF                           R2 ; [+2]
       40 FORGLOOP                         R5 2 ; [-7]
       42 JUMPIF                           R2 ; [+2]
       43 LOADNIL                          R5
       44 RETURN                           R5 1
       45 GETIMPORT                        R5 K10 [string.find]
       47 MOVE                             R6 R2
       48 LOADK                            R7 K1 ["Enum"]
       49 CALL                             R5 2 1
       50 JUMPIFNOT                        R5 ; [+1]
       51 MOVE                             R2 R1
       52 JUMPIFNOTEQKS                    R2 K11 ["number"] ; [+2]
       54 LOADK                            R2 K12 ["Number"]
       55 RETURN                           R2 1

PROTO_4:
        0 MOVE                             R5 R1
        1 LOADK                            R6 K0 ["param::%*"]
        2 MOVE                             R8 R2
        3 NAMECALL                         R6 R6 K1 ["format"]
        5 CALL                             R6 2 1
        6 NAMECALL                         R3 R0 K2 ["SetAttribute"]
        8 CALL                             R3 3 0
        9 RETURN                           R0 0

PROTO_5:
        0 LOADK                            R1 K0 ["Parameter_%*"]
        1 MOVE                             R3 R0
        2 NAMECALL                         R1 R1 K1 ["format"]
        4 CALL                             R1 2 1
        5 RETURN                           R1 1

PROTO_6:
        0 LOADK                            R3 K0 ["Folder"]
        1 NAMECALL                         R1 R0 K1 ["IsA"]
        3 CALL                             R1 2 1
        4 JUMPIFNOT                        R1 ; [+12]
        5 GETUPVAL                         R4 0
        6 GETTABLEKS                       R4 R4 K2 ["NODE_ATTRIBUTES"]
        8 GETTABLEKS                       R4 R4 K3 ["IsParameterDefinition"]
       10 NAMECALL                         R2 R0 K4 ["GetAttribute"]
       12 CALL                             R2 2 1
       13 JUMPIFEQKB                       R2 TRUE ; [+2]
       15 LOADB                            R1 0 +1
       16 LOADB                            R1 1
       17 RETURN                           R1 1

PROTO_7:
        0 GETIMPORT                        R4 K2 [Instance.new]
        2 LOADK                            R5 K3 ["Folder"]
        3 CALL                             R4 1 1
        4 SETTABLEKS                       R1 R4 K4 ["Name"]
        6 GETUPVAL                         R7 0
        7 GETTABLEKS                       R7 R7 K5 ["NODE_ATTRIBUTES"]
        9 GETTABLEKS                       R7 R7 K6 ["IsParameterDefinition"]
       11 LOADB                            R8 1
       12 NAMECALL                         R5 R4 K7 ["SetAttribute"]
       14 CALL                             R5 3 0
       15 GETUPVAL                         R7 0
       16 GETTABLEKS                       R7 R7 K5 ["NODE_ATTRIBUTES"]
       18 GETTABLEKS                       R7 R7 K8 ["ParameterType"]
       20 MOVE                             R8 R3
       21 NAMECALL                         R5 R4 K7 ["SetAttribute"]
       23 CALL                             R5 3 0
       24 GETUPVAL                         R7 0
       25 GETTABLEKS                       R7 R7 K5 ["NODE_ATTRIBUTES"]
       27 GETTABLEKS                       R7 R7 K9 ["BindingName"]
       29 MOVE                             R8 R2
       30 NAMECALL                         R5 R4 K7 ["SetAttribute"]
       32 CALL                             R5 3 0
       33 SETTABLEKS                       R0 R4 K10 ["Parent"]
       35 RETURN                           R4 1

PROTO_8:
        0 GETUPVAL                         R2 0
        1 CALL                             R2 0 1
        2 JUMPIF                           R2 ; [+2]
        3 LOADNIL                          R2
        4 RETURN                           R2 1
        5 GETUPVAL                         R2 1
        6 GETTABLEKS                       R2 R2 K0 ["getParameterInstanceName"]
        8 MOVE                             R3 R1
        9 CALL                             R2 1 1
       10 MOVE                             R5 R2
       11 NAMECALL                         R3 R0 K1 ["FindFirstChild"]
       13 CALL                             R3 2 1
       14 JUMPIFNOT                        R3 ; [+7]
       15 GETUPVAL                         R4 1
       16 GETTABLEKS                       R4 R4 K2 ["isParameterDefinition"]
       18 MOVE                             R5 R3
       19 CALL                             R4 1 1
       20 JUMPIFNOT                        R4 ; [+1]
       21 RETURN                           R3 1
       22 JUMPIFNOTEQKNIL                  R3 ; [+3]
       24 LOADNIL                          R4
       25 RETURN                           R4 1
       26 NAMECALL                         R4 R0 K3 ["GetChildren"]
       28 CALL                             R4 1 3
       29 FORGPREP                         R4
       30 GETTABLEKS                       R9 R8 K4 ["Name"]
       32 JUMPIFNOTEQ                      R9 R2 ; [+8]
       34 GETUPVAL                         R9 1
       35 GETTABLEKS                       R9 R9 K2 ["isParameterDefinition"]
       37 MOVE                             R10 R8
       38 CALL                             R9 1 1
       39 JUMPIFNOT                        R9 ; [+1]
       40 RETURN                           R8 1
       41 FORGLOOP                         R4 2 ; [-12]
       43 LOADNIL                          R4
       44 RETURN                           R4 1

PROTO_9:
        0 GETUPVAL                         R4 0
        1 CALL                             R4 0 1
        2 FASTCALL2K                       ASSERT R4 K0 ; [+4]
        4 LOADK                            R5 K0 ["Parameter definitions are only created with flags on"]
        5 GETIMPORT                        R3 K2 [assert]
        7 CALL                             R3 2 0
        8 GETUPVAL                         R3 1
        9 GETTABLEKS                       R3 R3 K3 ["getParameterDefinitionInstance"]
       11 MOVE                             R4 R0
       12 MOVE                             R5 R1
       13 CALL                             R3 2 1
       14 JUMPIFNOT                        R3 ; [+1]
       15 RETURN                           R3 1
       16 GETUPVAL                         R4 1
       17 GETTABLEKS                       R4 R4 K4 ["createParameterDefinition"]
       19 MOVE                             R5 R0
       20 GETUPVAL                         R6 1
       21 GETTABLEKS                       R6 R6 K5 ["getParameterInstanceName"]
       23 MOVE                             R7 R1
       24 CALL                             R6 1 1
       25 MOVE                             R7 R1
       26 MOVE                             R8 R2
       27 CALL                             R4 4 -1
       28 RETURN                           R4 -1

PROTO_10:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 JUMPIF                           R1 ; [+1]
        3 RETURN                           R0 1
        4 GETTABLEKS                       R1 R0 K0 ["Parent"]
        6 JUMPIFNOT                        R1 ; [+8]
        7 GETUPVAL                         R3 1
        8 GETTABLEKS                       R3 R3 K1 ["isParameterDefinition"]
       10 MOVE                             R4 R1
       11 CALL                             R3 1 1
       12 JUMPIFNOT                        R3 ; [+2]
       13 MOVE                             R2 R1
       14 RETURN                           R2 1
       15 LOADNIL                          R2
       16 RETURN                           R2 1

PROTO_11:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["getParameterDefinitionFromNode"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 1
        5 JUMPIFNOT                        R1 ; [+9]
        6 GETUPVAL                         R4 1
        7 GETTABLEKS                       R4 R4 K1 ["NODE_ATTRIBUTES"]
        9 GETTABLEKS                       R4 R4 K2 ["BindingName"]
       11 NAMECALL                         R2 R1 K3 ["GetAttribute"]
       13 CALL                             R2 2 1
       14 JUMP                             ; [+1]
       15 LOADNIL                          R2
       16 FASTCALL1                        TYPE R2 ; [+3]
       17 MOVE                             R5 R2
       18 GETIMPORT                        R4 K5 [type]
       20 CALL                             R4 1 1
       21 JUMPIFNOTEQKS                    R4 K6 ["string"] ; [+3]
       23 MOVE                             R3 R2
       24 RETURN                           R3 1
       25 LOADNIL                          R3
       26 RETURN                           R3 1

PROTO_12:
        0 GETUPVAL                         R3 0
        1 CALL                             R3 0 1
        2 FASTCALL2K                       ASSERT R3 K0 ; [+4]
        4 LOADK                            R4 K0 ["Parameter definition nodes are only created with flags on"]
        5 GETIMPORT                        R2 K2 [assert]
        7 CALL                             R2 2 0
        8 GETIMPORT                        R2 K5 [Instance.new]
       10 LOADK                            R3 K6 ["Folder"]
       11 CALL                             R2 1 1
       12 LOADK                            R3 K7 ["node"]
       13 SETTABLEKS                       R3 R2 K8 ["Name"]
       15 SETTABLEKS                       R1 R2 K9 ["Parent"]
       17 MOVE                             R5 R2
       18 NAMECALL                         R3 R0 K10 ["instanceToId"]
       20 CALL                             R3 2 0
       21 RETURN                           R2 1

PROTO_13:
        0 GETUPVAL                         R2 0
        1 CALL                             R2 0 1
        2 JUMPIFNOT                        R2 ; [+28]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K0 ["getParameterDefinitionInstance"]
        6 MOVE                             R3 R0
        7 MOVE                             R4 R1
        8 CALL                             R2 2 1
        9 NEWTABLE                         R3 0 0
       11 JUMPIFNOT                        R2 ; [+18]
       12 NAMECALL                         R4 R2 K1 ["GetChildren"]
       14 CALL                             R4 1 3
       15 FORGPREP                         R4
       16 LOADK                            R11 K2 ["Folder"]
       17 NAMECALL                         R9 R8 K3 ["IsA"]
       19 CALL                             R9 2 1
       20 JUMPIFNOT                        R9 ; [+7]
       21 FASTCALL2                        TABLE_INSERT R3 R8 ; [+5]
       23 MOVE                             R10 R3
       24 MOVE                             R11 R8
       25 GETIMPORT                        R9 K6 [table.insert]
       27 CALL                             R9 2 0
       28 FORGLOOP                         R4 2 ; [-13]
       30 RETURN                           R3 1
       31 GETUPVAL                         R2 1
       32 GETTABLEKS                       R2 R2 K7 ["getParameterInstanceName"]
       34 MOVE                             R3 R1
       35 CALL                             R2 1 1
       36 NEWTABLE                         R3 0 0
       38 NAMECALL                         R4 R0 K1 ["GetChildren"]
       40 CALL                             R4 1 3
       41 FORGPREP                         R4
       42 LOADK                            R11 K2 ["Folder"]
       43 NAMECALL                         R9 R8 K3 ["IsA"]
       45 CALL                             R9 2 1
       46 JUMPIFNOT                        R9 ; [+11]
       47 GETTABLEKS                       R9 R8 K8 ["Name"]
       49 JUMPIFNOTEQ                      R9 R2 ; [+8]
       51 FASTCALL2                        TABLE_INSERT R3 R8 ; [+5]
       53 MOVE                             R10 R3
       54 MOVE                             R11 R8
       55 GETIMPORT                        R9 K6 [table.insert]
       57 CALL                             R9 2 0
       58 FORGLOOP                         R4 2 ; [-17]
       60 RETURN                           R3 1

PROTO_14:
        0 GETIMPORT                        R1 K2 [string.match]
        2 MOVE                             R2 R0
        3 LOADK                            R3 K3 ["^param::(.+)$"]
        4 CALL                             R1 2 1
        5 RETURN                           R1 1

PROTO_15:
        0 LOADK                            R5 K0 ["ObjectValue"]
        1 NAMECALL                         R3 R2 K1 ["IsA"]
        3 CALL                             R3 2 1
        4 JUMPIF                           R3 ; [+2]
        5 LOADB                            R3 0
        6 RETURN                           R3 1
        7 MOVE                             R5 R1
        8 NAMECALL                         R3 R0 K2 ["idToInstance"]
       10 CALL                             R3 2 1
       11 JUMPIFNOT                        R3 ; [+5]
       12 LOADK                            R6 K3 ["Folder"]
       13 NAMECALL                         R4 R3 K1 ["IsA"]
       15 CALL                             R4 2 1
       16 JUMPIF                           R4 ; [+2]
       17 LOADB                            R4 0
       18 RETURN                           R4 1
       19 GETTABLEKS                       R5 R2 K4 ["Parent"]
       21 JUMPIFEQ                         R5 R3 ; [+2]
       23 LOADB                            R4 0 +1
       24 LOADB                            R4 1
       25 RETURN                           R4 1

PROTO_16:
        0 LOADK                            R1 K0 ["connectionHint_%*"]
        1 MOVE                             R3 R0
        2 NAMECALL                         R1 R1 K1 ["format"]
        4 CALL                             R1 2 1
        5 RETURN                           R1 1

PROTO_17:
        0 GETIMPORT                        R1 K2 [string.match]
        2 MOVE                             R2 R0
        3 LOADK                            R3 K3 ["^connectionHint_(.+)$"]
        4 CALL                             R1 2 1
        5 RETURN                           R1 1

PROTO_18:
        0 NAMECALL                         R2 R0 K0 ["GetChildren"]
        2 CALL                             R2 1 3
        3 FORGPREP                         R2
        4 LOADK                            R9 K1 ["ObjectValue"]
        5 NAMECALL                         R7 R6 K2 ["IsA"]
        7 CALL                             R7 2 1
        8 JUMPIFNOT                        R7 ; [+14]
        9 GETTABLEKS                       R7 R6 K3 ["Value"]
       11 GETUPVAL                         R8 0
       12 GETTABLEKS                       R8 R8 K4 ["getParameterWireInputPinId"]
       14 GETTABLEKS                       R9 R6 K5 ["Name"]
       16 CALL                             R8 1 1
       17 JUMPIFNOT                        R7 ; [+5]
       18 JUMPIFNOT                        R8 ; [+4]
       19 MOVE                             R9 R1
       20 MOVE                             R10 R7
       21 MOVE                             R11 R8
       22 CALL                             R9 2 0
       23 FORGLOOP                         R2 2 ; [-20]
       25 RETURN                           R0 0

PROTO_19:
        0 MOVE                             R4 R1
        1 LOADNIL                          R5
        2 NAMECALL                         R2 R0 K0 ["SetAttribute"]
        4 CALL                             R2 3 0
        5 RETURN                           R0 0

PROTO_20:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["_forEachParameterNodeBinding"]
        3 MOVE                             R2 R0
        4 DUPCLOSURE                       R3 K1 [PROTO_19]
        5 CALL                             R1 2 0
        6 RETURN                           R0 0

PROTO_21:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["setParameterBindingName"]
        3 MOVE                             R3 R0
        4 MOVE                             R4 R1
        5 GETUPVAL                         R5 1
        6 CALL                             R2 3 0
        7 RETURN                           R0 0

PROTO_22:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["_forEachParameterNodeBinding"]
        3 MOVE                             R3 R0
        4 NEWCLOSURE                       R4 P0
        5 CAPTURE                          UPVAL U0
        6 CAPTURE                          VAL R1
        7 CALL                             R2 2 0
        8 RETURN                           R0 0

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
       22 GETTABLEKS                       R4 R1 K10 ["Util"]
       24 GETTABLEKS                       R4 R4 K12 ["Instances"]
       26 GETTABLEKS                       R4 R4 K13 ["InstanceRegistry"]
       28 CALL                             R3 1 1
       29 GETIMPORT                        R4 K9 [require]
       31 GETTABLEKS                       R5 R1 K14 ["Parent"]
       33 GETTABLEKS                       R5 R5 K15 ["NodeGraphing"]
       35 CALL                             R4 1 1
       36 GETIMPORT                        R5 K9 [require]
       38 GETTABLEKS                       R6 R1 K16 ["Flags"]
       40 GETTABLEKS                       R6 R6 K17 ["getFFlagAnimGraphUIDisallowParameterNodeDeletionOnNodeDelete"]
       42 CALL                             R5 1 1
       43 GETIMPORT                        R6 K9 [require]
       45 GETTABLEKS                       R7 R1 K16 ["Flags"]
       47 GETTABLEKS                       R7 R7 K18 ["getFFlagAnimGraphUIEnableFeatureMatchNode"]
       49 CALL                             R6 1 1
       50 NEWTABLE                         R7 32 0
       52 DUPCLOSURE                       R8 K19 [PROTO_0]
       53 CAPTURE                          VAL R7
       54 CAPTURE                          VAL R5
       55 CAPTURE                          VAL R2
       56 SETTABLEKS                       R8 R7 K20 ["getOrCreateParameterInstance"]
       58 DUPCLOSURE                       R8 K21 [PROTO_1]
       59 CAPTURE                          VAL R5
       60 CAPTURE                          VAL R7
       61 CAPTURE                          VAL R2
       62 SETTABLEKS                       R8 R7 K22 ["createExistingParameterInstance"]
       64 DUPCLOSURE                       R8 K23 [PROTO_3]
       65 CAPTURE                          VAL R6
       66 CAPTURE                          VAL R0
       67 SETTABLEKS                       R8 R7 K24 ["getParameterType"]
       69 DUPCLOSURE                       R8 K25 [PROTO_4]
       70 SETTABLEKS                       R8 R7 K26 ["setParameterBindingName"]
       72 DUPCLOSURE                       R8 K27 [PROTO_5]
       73 SETTABLEKS                       R8 R7 K28 ["getParameterInstanceName"]
       75 DUPCLOSURE                       R8 K29 [PROTO_6]
       76 CAPTURE                          VAL R2
       77 SETTABLEKS                       R8 R7 K30 ["isParameterDefinition"]
       79 DUPCLOSURE                       R8 K31 [PROTO_7]
       80 CAPTURE                          VAL R2
       81 SETTABLEKS                       R8 R7 K32 ["createParameterDefinition"]
       83 DUPCLOSURE                       R8 K33 [PROTO_8]
       84 CAPTURE                          VAL R5
       85 CAPTURE                          VAL R7
       86 SETTABLEKS                       R8 R7 K34 ["getParameterDefinitionInstance"]
       88 DUPCLOSURE                       R8 K35 [PROTO_9]
       89 CAPTURE                          VAL R5
       90 CAPTURE                          VAL R7
       91 SETTABLEKS                       R8 R7 K36 ["getOrCreateParameterDefinition"]
       93 DUPCLOSURE                       R8 K37 [PROTO_10]
       94 CAPTURE                          VAL R5
       95 CAPTURE                          VAL R7
       96 SETTABLEKS                       R8 R7 K38 ["getParameterDefinitionFromNode"]
       98 DUPCLOSURE                       R8 K39 [PROTO_11]
       99 CAPTURE                          VAL R7
      100 CAPTURE                          VAL R2
      101 SETTABLEKS                       R8 R7 K40 ["getParameterBindingName"]
      103 DUPCLOSURE                       R8 K41 [PROTO_12]
      104 CAPTURE                          VAL R5
      105 SETTABLEKS                       R8 R7 K42 ["createParameterNode"]
      107 DUPCLOSURE                       R8 K43 [PROTO_13]
      108 CAPTURE                          VAL R5
      109 CAPTURE                          VAL R7
      110 SETTABLEKS                       R8 R7 K44 ["getAllParameterInstancesFromName"]
      112 DUPCLOSURE                       R8 K45 [PROTO_14]
      113 SETTABLEKS                       R8 R7 K46 ["matchParameterBinding"]
      115 DUPCLOSURE                       R8 K47 [PROTO_15]
      116 SETTABLEKS                       R8 R7 K48 ["isAParameterWire"]
      118 DUPCLOSURE                       R8 K49 [PROTO_16]
      119 SETTABLEKS                       R8 R7 K50 ["getParameterWireName"]
      121 DUPCLOSURE                       R8 K51 [PROTO_17]
      122 SETTABLEKS                       R8 R7 K52 ["getParameterWireInputPinId"]
      124 DUPCLOSURE                       R8 K53 [PROTO_18]
      125 CAPTURE                          VAL R7
      126 SETTABLEKS                       R8 R7 K54 ["_forEachParameterNodeBinding"]
      128 DUPCLOSURE                       R8 K55 [PROTO_20]
      129 CAPTURE                          VAL R7
      130 SETTABLEKS                       R8 R7 K56 ["clearParameterNodeBindings"]
      132 DUPCLOSURE                       R8 K57 [PROTO_22]
      133 CAPTURE                          VAL R7
      134 SETTABLEKS                       R8 R7 K58 ["setParameterNodeBindingNames"]
      136 RETURN                           R7 1
