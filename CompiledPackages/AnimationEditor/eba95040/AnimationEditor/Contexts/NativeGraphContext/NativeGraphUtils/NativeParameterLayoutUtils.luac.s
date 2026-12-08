PROTO_0:
        0 LOADK                            R3 K0 ["Folder"]
        1 NAMECALL                         R1 R0 K1 ["IsA"]
        3 CALL                             R1 2 1
        4 JUMPIFNOT                        R1 ; [+25]
        5 LOADB                            R1 0
        6 GETIMPORT                        R2 K4 [string.match]
        8 GETTABLEKS                       R3 R0 K5 ["Name"]
       10 LOADK                            R4 K6 ["^Parameter_.+$"]
       11 CALL                             R2 2 1
       12 JUMPIFEQKNIL                     R2 ; [+17]
       14 GETUPVAL                         R5 0
       15 GETTABLEKS                       R5 R5 K7 ["NODE_ATTRIBUTES"]
       17 GETTABLEKS                       R5 R5 K8 ["ParameterType"]
       19 NAMECALL                         R3 R0 K9 ["GetAttribute"]
       21 CALL                             R3 2 -1
       22 FASTCALL                         TYPE ; [+2]
       23 GETIMPORT                        R2 K11 [type]
       25 CALL                             R2 -1 1
       26 JUMPIFEQKS                       R2 K2 ["string"] ; [+2]
       28 LOADB                            R1 0 +1
       29 LOADB                            R1 1
       30 RETURN                           R1 1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["_isTypedParameterFolder"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 1
        5 JUMPIFNOT                        R1 ; [+15]
        6 GETUPVAL                         R2 1
        7 GETTABLEKS                       R2 R2 K1 ["isParameterDefinition"]
        9 MOVE                             R3 R0
       10 CALL                             R2 1 1
       11 NOT                              R1 R2
       12 JUMPIFNOT                        R1 ; [+8]
       13 LOADK                            R4 K2 ["Folder"]
       14 NAMECALL                         R2 R0 K3 ["FindFirstChildWhichIsA"]
       16 CALL                             R2 2 1
       17 JUMPIFNOTEQKNIL                  R2 ; [+2]
       19 LOADB                            R1 0 +1
       20 LOADB                            R1 1
       21 RETURN                           R1 1

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["_isTypedParameterFolder"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 1
        5 JUMPIFNOT                        R1 ; [+15]
        6 GETUPVAL                         R2 1
        7 GETTABLEKS                       R2 R2 K1 ["isParameterDefinition"]
        9 MOVE                             R3 R0
       10 CALL                             R2 1 1
       11 NOT                              R1 R2
       12 JUMPIFNOT                        R1 ; [+8]
       13 LOADK                            R4 K2 ["Folder"]
       14 NAMECALL                         R2 R0 K3 ["FindFirstChildWhichIsA"]
       16 CALL                             R2 2 1
       17 JUMPIFEQKNIL                     R2 ; [+2]
       19 LOADB                            R1 0 +1
       20 LOADB                            R1 1
       21 RETURN                           R1 1

PROTO_3:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["isParameterDefinition"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 1
        5 JUMPIFNOT                        R1 ; [+8]
        6 LOADK                            R4 K1 ["ObjectValue"]
        7 NAMECALL                         R2 R0 K2 ["FindFirstChildWhichIsA"]
        9 CALL                             R2 2 1
       10 JUMPIFNOTEQKNIL                  R2 ; [+2]
       12 LOADB                            R1 0 +1
       13 LOADB                            R1 1
       14 RETURN                           R1 1

PROTO_4:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["_wasParameterDefinitionWiredFrom"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 1
        5 JUMPIF                           R1 ; [+1]
        6 RETURN                           R0 0
        7 GETIMPORT                        R1 K3 [Instance.new]
        9 LOADK                            R2 K4 ["Folder"]
       10 CALL                             R1 1 1
       11 LOADK                            R2 K5 ["node"]
       12 SETTABLEKS                       R2 R1 K6 ["Name"]
       14 NAMECALL                         R2 R0 K7 ["GetChildren"]
       16 CALL                             R2 1 3
       17 FORGPREP                         R2
       18 LOADK                            R9 K8 ["Configuration"]
       19 NAMECALL                         R7 R6 K9 ["IsA"]
       21 CALL                             R7 2 1
       22 JUMPIF                           R7 ; [+4]
       23 LOADK                            R9 K10 ["ObjectValue"]
       24 NAMECALL                         R7 R6 K9 ["IsA"]
       26 CALL                             R7 2 1
       27 JUMPIFNOT                        R7 ; [+2]
       28 SETTABLEKS                       R1 R6 K11 ["Parent"]
       30 FORGLOOP                         R2 2 ; [-13]
       32 SETTABLEKS                       R0 R1 K11 ["Parent"]
       34 RETURN                           R0 0

PROTO_5:
        0 NEWTABLE                         R1 0 0
        2 NEWTABLE                         R2 0 0
        4 NEWTABLE                         R3 0 0
        6 NAMECALL                         R4 R0 K0 ["GetChildren"]
        8 CALL                             R4 1 3
        9 FORGPREP                         R4
       10 GETUPVAL                         R9 0
       11 GETTABLEKS                       R9 R9 K1 ["_isLegacyParameterDefinition"]
       13 MOVE                             R10 R8
       14 CALL                             R9 1 1
       15 JUMPIFNOT                        R9 ; [+9]
       16 GETUPVAL                         R11 1
       17 GETTABLEKS                       R11 R11 K2 ["NODE_ATTRIBUTES"]
       19 GETTABLEKS                       R11 R11 K3 ["IsParameterDefinition"]
       21 LOADB                            R12 1
       22 NAMECALL                         R9 R8 K4 ["SetAttribute"]
       24 CALL                             R9 3 0
       25 GETUPVAL                         R9 2
       26 GETTABLEKS                       R9 R9 K5 ["isParameterDefinition"]
       28 MOVE                             R10 R8
       29 CALL                             R9 1 1
       30 JUMPIFNOT                        R9 ; [+13]
       31 GETUPVAL                         R9 0
       32 GETTABLEKS                       R9 R9 K6 ["_moveOlderClientWiresIntoNode"]
       34 MOVE                             R10 R8
       35 CALL                             R9 1 0
       36 GETTABLEKS                       R10 R8 K7 ["Name"]
       38 GETTABLE                         R9 R3 R10
       39 JUMPIF                           R9 ; [+34]
       40 GETTABLEKS                       R9 R8 K7 ["Name"]
       42 SETTABLE                         R8 R3 R9
       43 JUMP                             ; [+30]
       44 GETUPVAL                         R9 0
       45 GETTABLEKS                       R9 R9 K8 ["_isFlatParameterNode"]
       47 MOVE                             R10 R8
       48 CALL                             R9 1 1
       49 JUMPIFNOT                        R9 ; [+24]
       50 GETTABLEKS                       R10 R8 K7 ["Name"]
       52 GETTABLE                         R9 R1 R10
       53 JUMPIF                           R9 ; [+13]
       54 NEWTABLE                         R9 0 0
       56 GETTABLEKS                       R10 R8 K7 ["Name"]
       58 SETTABLE                         R9 R1 R10
       59 GETTABLEKS                       R12 R8 K7 ["Name"]
       61 FASTCALL2                        TABLE_INSERT R2 R12 ; [+4]
       63 MOVE                             R11 R2
       64 GETIMPORT                        R10 K11 [table.insert]
       66 CALL                             R10 2 0
       67 FASTCALL2                        TABLE_INSERT R9 R8 ; [+5]
       69 MOVE                             R11 R9
       70 MOVE                             R12 R8
       71 GETIMPORT                        R10 K11 [table.insert]
       73 CALL                             R10 2 0
       74 FORGLOOP                         R4 2 ; [-65]
       76 MOVE                             R4 R2
       77 LOADNIL                          R5
       78 LOADNIL                          R6
       79 FORGPREP                         R4
       80 GETTABLE                         R9 R1 R8
       81 GETTABLE                         R10 R3 R8
       82 JUMPIF                           R10 ; [+24]
       83 GETTABLEN                        R11 R9 1
       84 GETUPVAL                         R12 2
       85 GETTABLEKS                       R12 R12 K12 ["createParameterDefinition"]
       87 MOVE                             R13 R0
       88 MOVE                             R14 R8
       89 GETUPVAL                         R17 1
       90 GETTABLEKS                       R17 R17 K2 ["NODE_ATTRIBUTES"]
       92 GETTABLEKS                       R17 R17 K13 ["BindingName"]
       94 NAMECALL                         R15 R11 K14 ["GetAttribute"]
       96 CALL                             R15 2 1
       97 GETUPVAL                         R18 1
       98 GETTABLEKS                       R18 R18 K2 ["NODE_ATTRIBUTES"]
      100 GETTABLEKS                       R18 R18 K15 ["ParameterType"]
      102 NAMECALL                         R16 R11 K14 ["GetAttribute"]
      104 CALL                             R16 2 -1
      105 CALL                             R12 -1 1
      106 MOVE                             R10 R12
      107 MOVE                             R11 R9
      108 LOADNIL                          R12
      109 LOADNIL                          R13
      110 FORGPREP                         R11
      111 LOADK                            R16 K16 ["node"]
      112 SETTABLEKS                       R16 R15 K7 ["Name"]
      114 GETUPVAL                         R18 1
      115 GETTABLEKS                       R18 R18 K2 ["NODE_ATTRIBUTES"]
      117 GETTABLEKS                       R18 R18 K15 ["ParameterType"]
      119 LOADNIL                          R19
      120 NAMECALL                         R16 R15 K4 ["SetAttribute"]
      122 CALL                             R16 3 0
      123 GETUPVAL                         R18 1
      124 GETTABLEKS                       R18 R18 K2 ["NODE_ATTRIBUTES"]
      126 GETTABLEKS                       R18 R18 K13 ["BindingName"]
      128 LOADNIL                          R19
      129 NAMECALL                         R16 R15 K4 ["SetAttribute"]
      131 CALL                             R16 3 0
      132 SETTABLEKS                       R10 R15 K17 ["Parent"]
      134 FORGLOOP                         R11 2 ; [-24]
      136 FORGLOOP                         R4 2 ; [-57]
      138 RETURN                           R0 0

PROTO_6:
        0 NAMECALL                         R1 R0 K0 ["GetChildren"]
        2 CALL                             R1 1 3
        3 FORGPREP                         R1
        4 GETUPVAL                         R6 0
        5 GETTABLEKS                       R6 R6 K1 ["isParameterDefinition"]
        7 MOVE                             R7 R5
        8 CALL                             R6 1 1
        9 JUMPIF                           R6 ; [+6]
       10 GETUPVAL                         R6 1
       11 GETTABLEKS                       R6 R6 K2 ["_isLegacyParameterDefinition"]
       13 MOVE                             R7 R5
       14 CALL                             R6 1 1
       15 JUMPIFNOT                        R6 ; [+115]
       16 NEWTABLE                         R6 0 0
       18 NAMECALL                         R7 R5 K0 ["GetChildren"]
       20 CALL                             R7 1 3
       21 FORGPREP                         R7
       22 LOADK                            R14 K3 ["Folder"]
       23 NAMECALL                         R12 R11 K4 ["IsA"]
       25 CALL                             R12 2 1
       26 JUMPIFNOT                        R12 ; [+7]
       27 FASTCALL2                        TABLE_INSERT R6 R11 ; [+5]
       29 MOVE                             R13 R6
       30 MOVE                             R14 R11
       31 GETIMPORT                        R12 K7 [table.insert]
       33 CALL                             R12 2 0
       34 FORGLOOP                         R7 2 ; [-13]
       36 MOVE                             R7 R6
       37 LOADNIL                          R8
       38 LOADNIL                          R9
       39 FORGPREP                         R7
       40 GETTABLEKS                       R12 R5 K8 ["Name"]
       42 SETTABLEKS                       R12 R11 K8 ["Name"]
       44 GETUPVAL                         R14 2
       45 GETTABLEKS                       R14 R14 K9 ["NODE_ATTRIBUTES"]
       47 GETTABLEKS                       R14 R14 K10 ["ParameterType"]
       49 GETUPVAL                         R17 2
       50 GETTABLEKS                       R17 R17 K9 ["NODE_ATTRIBUTES"]
       52 GETTABLEKS                       R17 R17 K10 ["ParameterType"]
       54 NAMECALL                         R15 R5 K11 ["GetAttribute"]
       56 CALL                             R15 2 -1
       57 NAMECALL                         R12 R11 K12 ["SetAttribute"]
       59 CALL                             R12 -1 0
       60 GETUPVAL                         R14 2
       61 GETTABLEKS                       R14 R14 K9 ["NODE_ATTRIBUTES"]
       63 GETTABLEKS                       R14 R14 K13 ["BindingName"]
       65 GETUPVAL                         R17 2
       66 GETTABLEKS                       R17 R17 K9 ["NODE_ATTRIBUTES"]
       68 GETTABLEKS                       R17 R17 K13 ["BindingName"]
       70 NAMECALL                         R15 R5 K11 ["GetAttribute"]
       72 CALL                             R15 2 -1
       73 NAMECALL                         R12 R11 K12 ["SetAttribute"]
       75 CALL                             R12 -1 0
       76 SETTABLEKS                       R0 R11 K14 ["Parent"]
       78 FORGLOOP                         R7 2 ; [-39]
       80 LENGTH                           R7 R6
       81 LOADN                            R8 0
       82 JUMPIFNOTLT                      R8 R7 ; [+11]
       84 LOADK                            R9 K15 ["ObjectValue"]
       85 NAMECALL                         R7 R5 K16 ["FindFirstChildWhichIsA"]
       87 CALL                             R7 2 1
       88 JUMPIFNOTEQKNIL                  R7 ; [+5]
       90 LOADNIL                          R7
       91 SETTABLEKS                       R7 R5 K14 ["Parent"]
       93 JUMP                             ; [+37]
       94 GETUPVAL                         R7 3
       95 GETTABLEKS                       R7 R7 K17 ["getOrCreateConfigInstance"]
       97 MOVE                             R8 R5
       98 GETUPVAL                         R9 2
       99 GETTABLEKS                       R9 R9 K18 ["NODE_CONFIGURATION_NAME"]
      101 CALL                             R7 2 1
      102 GETUPVAL                         R10 2
      103 GETTABLEKS                       R10 R10 K9 ["NODE_ATTRIBUTES"]
      105 GETTABLEKS                       R10 R10 K19 ["Position"]
      107 NAMECALL                         R8 R7 K11 ["GetAttribute"]
      109 CALL                             R8 2 1
      110 JUMPIFNOTEQKNIL                  R8 ; [+11]
      112 GETUPVAL                         R10 2
      113 GETTABLEKS                       R10 R10 K9 ["NODE_ATTRIBUTES"]
      115 GETTABLEKS                       R10 R10 K19 ["Position"]
      117 GETIMPORT                        R11 K22 [Vector2.zero]
      119 NAMECALL                         R8 R7 K12 ["SetAttribute"]
      121 CALL                             R8 3 0
      122 GETUPVAL                         R10 2
      123 GETTABLEKS                       R10 R10 K9 ["NODE_ATTRIBUTES"]
      125 GETTABLEKS                       R10 R10 K23 ["IsParameterDefinition"]
      127 LOADNIL                          R11
      128 NAMECALL                         R8 R5 K12 ["SetAttribute"]
      130 CALL                             R8 3 0
      131 FORGLOOP                         R1 2 ; [-128]
      133 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 NAMECALL                         R2 R0 K0 ["GetChildren"]
        4 CALL                             R2 1 3
        5 FORGPREP                         R2
        6 GETUPVAL                         R7 1
        7 GETTABLEKS                       R7 R7 K1 ["_isLegacyParameterDefinition"]
        9 MOVE                             R8 R6
       10 CALL                             R7 1 1
       11 JUMPIFNOT                        R7 ; [+2]
       12 LOADB                            R7 1
       13 RETURN                           R7 1
       14 JUMPIFNOT                        R1 ; [+15]
       15 GETUPVAL                         R7 1
       16 GETTABLEKS                       R7 R7 K2 ["_isFlatParameterNode"]
       18 MOVE                             R8 R6
       19 CALL                             R7 1 1
       20 JUMPIF                           R7 ; [+6]
       21 GETUPVAL                         R7 1
       22 GETTABLEKS                       R7 R7 K3 ["_wasParameterDefinitionWiredFrom"]
       24 MOVE                             R8 R6
       25 CALL                             R7 1 1
       26 JUMPIFNOT                        R7 ; [+11]
       27 LOADB                            R7 1
       28 RETURN                           R7 1
       29 JUMP                             ; [+8]
       30 GETUPVAL                         R7 2
       31 GETTABLEKS                       R7 R7 K4 ["isParameterDefinition"]
       33 MOVE                             R8 R6
       34 CALL                             R7 1 1
       35 JUMPIFNOT                        R7 ; [+2]
       36 LOADB                            R7 1
       37 RETURN                           R7 1
       38 FORGLOOP                         R2 2 ; [-33]
       40 LOADB                            R2 0
       41 RETURN                           R2 1

PROTO_8:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["_needsParameterLayoutConversion"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 1
        5 JUMPIF                           R1 ; [+1]
        6 RETURN                           R0 0
        7 GETUPVAL                         R1 1
        8 LOADK                            R3 K1 ["AnimationEditor"]
        9 LOADK                            R4 K2 ["Convert parameter layout"]
       10 NAMECALL                         R1 R1 K3 ["TryBeginRecording"]
       12 CALL                             R1 3 1
       13 GETUPVAL                         R2 2
       14 CALL                             R2 0 1
       15 JUMPIFNOT                        R2 ; [+6]
       16 GETUPVAL                         R2 0
       17 GETTABLEKS                       R2 R2 K4 ["convertParametersToNestedLayout"]
       19 MOVE                             R3 R0
       20 CALL                             R2 1 0
       21 JUMP                             ; [+5]
       22 GETUPVAL                         R2 0
       23 GETTABLEKS                       R2 R2 K5 ["convertParametersToFlatLayout"]
       25 MOVE                             R3 R0
       26 CALL                             R2 1 0
       27 JUMPIFNOT                        R1 ; [+7]
       28 GETUPVAL                         R2 1
       29 MOVE                             R4 R1
       30 GETIMPORT                        R5 K9 [Enum.FinishRecordingOperation.Commit]
       32 NAMECALL                         R2 R2 K10 ["FinishRecording"]
       34 CALL                             R2 3 0
       35 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 1
        3 JUMPIFNOTEQKNIL                  R1 ; [+4]
        5 LOADNIL                          R2
        6 SETUPVAL                         R2 1
        7 RETURN                           R1 1
        8 GETUPVAL                         R2 1
        9 JUMPIFEQ                         R1 R2 ; [+12]
       11 SETUPVAL                         R1 1
       12 LOADK                            R4 K0 ["AnimationGraphDefinition"]
       13 NAMECALL                         R2 R1 K1 ["IsA"]
       15 CALL                             R2 2 1
       16 JUMPIFNOT                        R2 ; [+5]
       17 GETUPVAL                         R2 2
       18 GETTABLEKS                       R2 R2 K2 ["convertParameterLayout"]
       20 MOVE                             R3 R1
       21 CALL                             R2 1 0
       22 RETURN                           R1 1

PROTO_10:
        0 LOADNIL                          R1
        1 GETUPVAL                         R2 0
        2 GETTABLEKS                       R2 R2 K0 ["createComputed"]
        4 NEWCLOSURE                       R3 P0
        5 CAPTURE                          VAL R0
        6 CAPTURE                          REF R1
        7 CAPTURE                          UPVAL U1
        8 CALL                             R2 1 -1
        9 CLOSEUPVALS                      R1
       10 RETURN                           R2 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["ChangeHistoryService"]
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
       22 GETIMPORT                        R4 K5 [script]
       24 GETTABLEKS                       R4 R4 K12 ["Parent"]
       26 GETTABLEKS                       R4 R4 K13 ["NativeNodeConfigUtils"]
       28 CALL                             R3 1 1
       29 GETIMPORT                        R4 K9 [require]
       31 GETIMPORT                        R5 K5 [script]
       33 GETTABLEKS                       R5 R5 K12 ["Parent"]
       35 GETTABLEKS                       R5 R5 K14 ["NativeParameterUtils"]
       37 CALL                             R4 1 1
       38 GETIMPORT                        R5 K9 [require]
       40 GETTABLEKS                       R6 R1 K10 ["Util"]
       42 GETTABLEKS                       R6 R6 K15 ["Signals"]
       44 GETTABLEKS                       R6 R6 K16 ["Experimental"]
       46 GETTABLEKS                       R6 R6 K17 ["SignalExperimentalUtils"]
       48 CALL                             R5 1 1
       49 GETIMPORT                        R6 K9 [require]
       51 GETTABLEKS                       R7 R1 K12 ["Parent"]
       53 GETTABLEKS                       R7 R7 K15 ["Signals"]
       55 CALL                             R6 1 1
       56 GETIMPORT                        R7 K9 [require]
       58 GETTABLEKS                       R8 R1 K18 ["Flags"]
       60 GETTABLEKS                       R8 R8 K19 ["getFFlagAnimGraphUIDisallowParameterNodeDeletionOnNodeDelete"]
       62 CALL                             R7 1 1
       63 NEWTABLE                         R8 16 0
       65 DUPCLOSURE                       R9 K20 [PROTO_0]
       66 CAPTURE                          VAL R2
       67 SETTABLEKS                       R9 R8 K21 ["_isTypedParameterFolder"]
       69 DUPCLOSURE                       R9 K22 [PROTO_1]
       70 CAPTURE                          VAL R8
       71 CAPTURE                          VAL R4
       72 SETTABLEKS                       R9 R8 K23 ["_isLegacyParameterDefinition"]
       74 DUPCLOSURE                       R9 K24 [PROTO_2]
       75 CAPTURE                          VAL R8
       76 CAPTURE                          VAL R4
       77 SETTABLEKS                       R9 R8 K25 ["_isFlatParameterNode"]
       79 DUPCLOSURE                       R9 K26 [PROTO_3]
       80 CAPTURE                          VAL R4
       81 SETTABLEKS                       R9 R8 K27 ["_wasParameterDefinitionWiredFrom"]
       83 DUPCLOSURE                       R9 K28 [PROTO_4]
       84 CAPTURE                          VAL R8
       85 SETTABLEKS                       R9 R8 K29 ["_moveOlderClientWiresIntoNode"]
       87 DUPCLOSURE                       R9 K30 [PROTO_5]
       88 CAPTURE                          VAL R8
       89 CAPTURE                          VAL R2
       90 CAPTURE                          VAL R4
       91 SETTABLEKS                       R9 R8 K31 ["convertParametersToNestedLayout"]
       93 DUPCLOSURE                       R9 K32 [PROTO_6]
       94 CAPTURE                          VAL R4
       95 CAPTURE                          VAL R8
       96 CAPTURE                          VAL R2
       97 CAPTURE                          VAL R3
       98 SETTABLEKS                       R9 R8 K33 ["convertParametersToFlatLayout"]
      100 DUPCLOSURE                       R9 K34 [PROTO_7]
      101 CAPTURE                          VAL R7
      102 CAPTURE                          VAL R8
      103 CAPTURE                          VAL R4
      104 SETTABLEKS                       R9 R8 K35 ["_needsParameterLayoutConversion"]
      106 DUPCLOSURE                       R9 K36 [PROTO_8]
      107 CAPTURE                          VAL R8
      108 CAPTURE                          VAL R0
      109 CAPTURE                          VAL R7
      110 SETTABLEKS                       R9 R8 K37 ["convertParameterLayout"]
      112 DUPCLOSURE                       R9 K38 [PROTO_10]
      113 CAPTURE                          VAL R5
      114 CAPTURE                          VAL R8
      115 SETTABLEKS                       R9 R8 K39 ["observeGraphWithConvertedParameterLayout"]
      117 RETURN                           R8 1
