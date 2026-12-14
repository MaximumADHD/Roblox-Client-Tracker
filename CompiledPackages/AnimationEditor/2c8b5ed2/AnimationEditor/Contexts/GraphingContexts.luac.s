PROTO_0:
        0 GETUPVAL                         R2 0
        1 GETTABLE                         R1 R2 R0
        2 RETURN                           R1 1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["showNodeInExplorerAsync"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 0
        5 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["breakNodeConnectionsAsync"]
        3 MOVE                             R2 R0
        4 CALL                             R1 1 0
        5 RETURN                           R0 0

PROTO_3:
        0 DUPTABLE                         R0 K7 [{"observeParameters", "observeExpressions", "observeParameterDefinitions", "setParameter", "setExpression", "parameterMenuItems", "getDefaultValue"}]
        1 GETUPVAL                         R1 0
        2 GETTABLEKS                       R1 R1 K8 ["observeAnimationParameters"]
        4 SETTABLEKS                       R1 R0 K0 ["observeParameters"]
        6 GETUPVAL                         R1 0
        7 GETTABLEKS                       R1 R1 K1 ["observeExpressions"]
        9 SETTABLEKS                       R1 R0 K1 ["observeExpressions"]
       11 GETUPVAL                         R2 1
       12 CALL                             R2 0 1
       13 JUMPIFNOT                        R2 ; [+4]
       14 GETUPVAL                         R1 0
       15 GETTABLEKS                       R1 R1 K2 ["observeParameterDefinitions"]
       17 JUMP                             ; [+1]
       18 LOADNIL                          R1
       19 SETTABLEKS                       R1 R0 K2 ["observeParameterDefinitions"]
       21 GETUPVAL                         R1 0
       22 GETTABLEKS                       R1 R1 K9 ["setAnimationParameterAsync"]
       24 SETTABLEKS                       R1 R0 K3 ["setParameter"]
       26 GETUPVAL                         R1 0
       27 GETTABLEKS                       R1 R1 K10 ["setAnimationExpressionAsync"]
       29 SETTABLEKS                       R1 R0 K4 ["setExpression"]
       31 GETUPVAL                         R1 2
       32 SETTABLEKS                       R1 R0 K5 ["parameterMenuItems"]
       34 GETUPVAL                         R1 3
       35 SETTABLEKS                       R1 R0 K6 ["getDefaultValue"]
       37 RETURN                           R0 1

PROTO_4:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useContext"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["Context"]
        6 CALL                             R1 1 1
        7 GETUPVAL                         R2 0
        8 GETTABLEKS                       R2 R2 K0 ["useContext"]
       10 GETUPVAL                         R3 2
       11 GETTABLEKS                       R3 R3 K1 ["Context"]
       13 CALL                             R2 1 1
       14 GETUPVAL                         R3 0
       15 GETTABLEKS                       R3 R3 K2 ["useCallback"]
       17 NEWCLOSURE                       R4 P0
       18 CAPTURE                          VAL R2
       19 NEWTABLE                         R5 0 1
       21 GETTABLEKS                       R6 R2 K3 ["showNodeInExplorerAsync"]
       23 SETLIST                          R5 R6 1 [1]
       25 CALL                             R3 2 1
       26 GETUPVAL                         R4 0
       27 GETTABLEKS                       R4 R4 K2 ["useCallback"]
       29 NEWCLOSURE                       R5 P1
       30 CAPTURE                          VAL R2
       31 NEWTABLE                         R6 0 1
       33 GETTABLEKS                       R7 R2 K4 ["breakNodeConnectionsAsync"]
       35 SETLIST                          R6 R7 1 [1]
       37 CALL                             R4 2 1
       38 GETUPVAL                         R5 0
       39 GETTABLEKS                       R5 R5 K5 ["useMemo"]
       41 NEWCLOSURE                       R6 P2
       42 CAPTURE                          VAL R1
       43 CAPTURE                          UPVAL U3
       44 CAPTURE                          UPVAL U4
       45 CAPTURE                          UPVAL U5
       46 NEWTABLE                         R7 0 5
       48 GETTABLEKS                       R8 R1 K6 ["observeAnimationParameters"]
       50 GETTABLEKS                       R9 R1 K7 ["observeExpressions"]
       52 GETTABLEKS                       R10 R1 K8 ["observeParameterDefinitions"]
       54 GETTABLEKS                       R11 R1 K9 ["setAnimationParameterAsync"]
       56 GETTABLEKS                       R12 R1 K10 ["setAnimationExpressionAsync"]
       58 SETLIST                          R7 R8 5 [1]
       60 CALL                             R5 2 1
       61 GETUPVAL                         R6 0
       62 GETTABLEKS                       R6 R6 K11 ["createElement"]
       64 GETUPVAL                         R7 6
       65 GETTABLEKS                       R7 R7 K12 ["ContextStack"]
       67 DUPTABLE                         R8 K14 [{"providers"}]
       68 NEWTABLE                         R9 0 6
       70 GETUPVAL                         R10 0
       71 GETTABLEKS                       R10 R10 K11 ["createElement"]
       73 GETUPVAL                         R11 7
       74 CALL                             R10 1 1
       75 GETUPVAL                         R11 0
       76 GETTABLEKS                       R11 R11 K11 ["createElement"]
       78 GETUPVAL                         R12 8
       79 GETTABLEKS                       R12 R12 K15 ["ContextMenuOverrideContext"]
       81 GETTABLEKS                       R12 R12 K1 ["Context"]
       83 GETTABLEKS                       R12 R12 K16 ["Provider"]
       85 DUPTABLE                         R13 K18 [{"value"}]
       86 GETUPVAL                         R14 9
       87 SETTABLEKS                       R14 R13 K17 ["value"]
       89 CALL                             R11 2 1
       90 GETUPVAL                         R12 0
       91 GETTABLEKS                       R12 R12 K11 ["createElement"]
       93 GETUPVAL                         R13 8
       94 GETTABLEKS                       R13 R13 K19 ["ParameterContext"]
       96 GETTABLEKS                       R13 R13 K16 ["Provider"]
       98 DUPTABLE                         R14 K18 [{"value"}]
       99 SETTABLEKS                       R5 R14 K17 ["value"]
      101 CALL                             R12 2 1
      102 GETUPVAL                         R13 0
      103 GETTABLEKS                       R13 R13 K11 ["createElement"]
      105 GETUPVAL                         R14 8
      106 GETTABLEKS                       R14 R14 K20 ["NodeRightClickMenuContext"]
      108 GETTABLEKS                       R14 R14 K16 ["Provider"]
      110 DUPTABLE                         R15 K23 [{"onShowInExplorer", "onBreakConnections"}]
      111 SETTABLEKS                       R3 R15 K21 ["onShowInExplorer"]
      113 GETUPVAL                         R17 10
      114 CALL                             R17 0 1
      115 JUMPIFNOT                        R17 ; [+2]
      116 MOVE                             R16 R4
      117 JUMP                             ; [+1]
      118 LOADNIL                          R16
      119 SETTABLEKS                       R16 R15 K22 ["onBreakConnections"]
      121 CALL                             R13 2 1
      122 GETUPVAL                         R15 11
      123 CALL                             R15 0 1
      124 JUMPIFNOT                        R15 ; [+12]
      125 GETUPVAL                         R14 0
      126 GETTABLEKS                       R14 R14 K11 ["createElement"]
      128 GETUPVAL                         R15 8
      129 GETTABLEKS                       R15 R15 K24 ["StudioThemeTextColorsContext"]
      131 GETTABLEKS                       R15 R15 K16 ["Provider"]
      133 NEWTABLE                         R16 0 0
      135 CALL                             R14 2 1
      136 JUMP                             ; [+7]
      137 GETUPVAL                         R14 0
      138 GETTABLEKS                       R14 R14 K11 ["createElement"]
      140 GETUPVAL                         R15 0
      141 GETTABLEKS                       R15 R15 K25 ["Fragment"]
      143 CALL                             R14 1 1
      144 GETUPVAL                         R16 12
      145 CALL                             R16 0 1
      146 JUMPIFNOT                        R16 ; [+22]
      147 GETUPVAL                         R15 0
      148 GETTABLEKS                       R15 R15 K11 ["createElement"]
      150 GETUPVAL                         R16 8
      151 GETTABLEKS                       R16 R16 K26 ["SettingsContext"]
      153 GETTABLEKS                       R16 R16 K16 ["Provider"]
      155 DUPTABLE                         R17 K29 [{"initialTimeFormat", "initialFrameRate"}]
      156 GETTABLEKS                       R18 R0 K27 ["initialTimeFormat"]
      158 SETTABLEKS                       R18 R17 K27 ["initialTimeFormat"]
      160 GETUPVAL                         R18 8
      161 GETTABLEKS                       R18 R18 K26 ["SettingsContext"]
      163 GETTABLEKS                       R18 R18 K30 ["DEFAULT_FRAME_RATE"]
      165 SETTABLEKS                       R18 R17 K28 ["initialFrameRate"]
      167 CALL                             R15 2 1
      168 JUMP                             ; [+7]
      169 GETUPVAL                         R15 0
      170 GETTABLEKS                       R15 R15 K11 ["createElement"]
      172 GETUPVAL                         R16 0
      173 GETTABLEKS                       R16 R16 K25 ["Fragment"]
      175 CALL                             R15 1 1
      176 SETLIST                          R9 R10 6 [1]
      178 SETTABLEKS                       R9 R8 K13 ["providers"]
      180 GETTABLEKS                       R9 R0 K31 ["children"]
      182 CALL                             R6 3 -1
      183 RETURN                           R6 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AnimationEditor"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Contexts"]
       11 GETTABLEKS                       R2 R2 K7 ["AnimationParameterContext"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Parent"]
       18 GETTABLEKS                       R3 R3 K9 ["Foundation"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K10 ["Components"]
       25 GETTABLEKS                       R4 R4 K11 ["NodeView"]
       27 GETTABLEKS                       R4 R4 K12 ["GraphingCanvasContextMenu"]
       29 CALL                             R3 1 1
       30 GETIMPORT                        R4 K5 [require]
       32 GETTABLEKS                       R5 R0 K6 ["Contexts"]
       34 GETTABLEKS                       R5 R5 K13 ["NativeGraphContext"]
       36 CALL                             R4 1 1
       37 GETIMPORT                        R5 K5 [require]
       39 GETTABLEKS                       R6 R0 K8 ["Parent"]
       41 GETTABLEKS                       R6 R6 K14 ["NodeGraphing"]
       43 CALL                             R5 1 1
       44 GETIMPORT                        R6 K5 [require]
       46 GETTABLEKS                       R7 R0 K6 ["Contexts"]
       48 GETTABLEKS                       R7 R7 K15 ["NodeLibraryContextProvider"]
       50 CALL                             R6 1 1
       51 GETIMPORT                        R7 K5 [require]
       53 GETTABLEKS                       R8 R0 K8 ["Parent"]
       55 GETTABLEKS                       R8 R8 K16 ["React"]
       57 CALL                             R7 1 1
       58 GETIMPORT                        R8 K5 [require]
       60 GETTABLEKS                       R9 R0 K8 ["Parent"]
       62 GETTABLEKS                       R9 R9 K17 ["ReactUtils"]
       64 CALL                             R8 1 1
       65 GETIMPORT                        R9 K5 [require]
       67 GETTABLEKS                       R10 R0 K18 ["Flags"]
       69 GETTABLEKS                       R10 R10 K19 ["getFFlagAnimGraphUIDisallowParameterNodeDeletionOnNodeDelete"]
       71 CALL                             R9 1 1
       72 GETIMPORT                        R10 K5 [require]
       74 GETTABLEKS                       R11 R0 K18 ["Flags"]
       76 GETTABLEKS                       R11 R11 K20 ["getFFlagAnimGraphUIEnableFeatureMatchNode"]
       78 CALL                             R10 1 1
       79 GETIMPORT                        R11 K5 [require]
       81 GETTABLEKS                       R12 R0 K18 ["Flags"]
       83 GETTABLEKS                       R12 R12 K21 ["getFFlagAnimGraphUITimestampFrames"]
       85 CALL                             R11 1 1
       86 GETIMPORT                        R12 K5 [require]
       88 GETTABLEKS                       R13 R0 K18 ["Flags"]
       90 GETTABLEKS                       R13 R13 K22 ["getFFlagAnimGraphUI_BreakConnections"]
       92 CALL                             R12 1 1
       93 GETIMPORT                        R13 K5 [require]
       95 GETTABLEKS                       R14 R0 K18 ["Flags"]
       97 GETTABLEKS                       R14 R14 K23 ["getFFlagEnableExpressionSyntaxHighlighting"]
       99 CALL                             R13 1 1
      100 GETIMPORT                        R14 K25 [game]
      102 LOADK                            R16 K26 ["AnimGraphTriggerParameters"]
      103 NAMECALL                         R14 R14 K27 ["GetEngineFeature"]
      105 CALL                             R14 2 1
      106 DUPTABLE                         R15 K29 [{"contextMenuComponent"}]
      107 SETTABLEKS                       R3 R15 K28 ["contextMenuComponent"]
      109 NEWTABLE                         R16 0 3
      111 GETIMPORT                        R17 K32 [table.freeze]
      113 DUPTABLE                         R18 K37 [{["id"] = "String", ["text"] = "string"}]
      114 CALL                             R17 1 1
      115 GETIMPORT                        R18 K32 [table.freeze]
      117 DUPTABLE                         R19 K40 [{["id"] = "Boolean", ["text"] = "boolean"}]
      118 CALL                             R18 1 1
      119 GETIMPORT                        R19 K32 [table.freeze]
      121 DUPTABLE                         R20 K43 [{["id"] = "Number", ["text"] = "number"}]
      122 CALL                             R19 1 -1
      123 SETLIST                          R16 R17 -1 [1]
      125 JUMPIFNOT                        R14 ; [+9]
      126 MOVE                             R18 R16
      127 GETIMPORT                        R19 K32 [table.freeze]
      129 DUPTABLE                         R20 K45 [{["id"] = "Trigger", ["text"] = "Trigger"}]
      130 CALL                             R19 1 -1
      131 FASTCALL                         TABLE_INSERT ; [+2]
      132 GETIMPORT                        R17 K47 [table.insert]
      134 CALL                             R17 -1 0
      135 MOVE                             R17 R10
      136 CALL                             R17 0 1
      137 JUMPIFNOT                        R17 ; [+18]
      138 MOVE                             R18 R16
      139 GETIMPORT                        R19 K32 [table.freeze]
      141 DUPTABLE                         R20 K49 [{["id"] = "Vector2", ["text"] = "Vector2"}]
      142 CALL                             R19 1 -1
      143 FASTCALL                         TABLE_INSERT ; [+2]
      144 GETIMPORT                        R17 K47 [table.insert]
      146 CALL                             R17 -1 0
      147 MOVE                             R18 R16
      148 GETIMPORT                        R19 K32 [table.freeze]
      150 DUPTABLE                         R20 K51 [{["id"] = "Vector3", ["text"] = "Vector3"}]
      151 CALL                             R19 1 -1
      152 FASTCALL                         TABLE_INSERT ; [+2]
      153 GETIMPORT                        R17 K47 [table.insert]
      155 CALL                             R17 -1 0
      156 GETIMPORT                        R17 K32 [table.freeze]
      158 MOVE                             R18 R16
      159 CALL                             R17 1 1
      160 DUPTABLE                         R18 K58 [{["String"] = "", ["Boolean"] = False, ["Trigger"] = False, ["Number"] = 0, ["PlayMode"], ["InputMode"], ["PhaseSync"]}]
      161 GETIMPORT                        R19 K62 [Enum.AnimationNodePlayMode.Loop]
      163 SETTABLEKS                       R19 R18 K55 ["PlayMode"]
      165 GETIMPORT                        R19 K65 [Enum.AnimationNodeBlend2DInputMode.Cartesian]
      167 SETTABLEKS                       R19 R18 K56 ["InputMode"]
      169 GETIMPORT                        R19 K68 [Enum.AnimationNodePhaseSync.Synced]
      171 SETTABLEKS                       R19 R18 K57 ["PhaseSync"]
      173 MOVE                             R19 R10
      174 CALL                             R19 0 1
      175 JUMPIFNOT                        R19 ; [+7]
      176 GETIMPORT                        R19 K70 [Vector2.zero]
      178 SETTABLEKS                       R19 R18 K48 ["Vector2"]
      180 LOADK                            R19 K71 [{0, 0, 0}]
      181 SETTABLEKS                       R19 R18 K50 ["Vector3"]
      183 DUPCLOSURE                       R19 K72 [PROTO_0]
      184 CAPTURE                          VAL R18
      185 DUPCLOSURE                       R20 K73 [PROTO_4]
      186 CAPTURE                          VAL R7
      187 CAPTURE                          VAL R1
      188 CAPTURE                          VAL R4
      189 CAPTURE                          VAL R9
      190 CAPTURE                          VAL R17
      191 CAPTURE                          VAL R19
      192 CAPTURE                          VAL R8
      193 CAPTURE                          VAL R6
      194 CAPTURE                          VAL R5
      195 CAPTURE                          VAL R15
      196 CAPTURE                          VAL R12
      197 CAPTURE                          VAL R13
      198 CAPTURE                          VAL R11
      199 RETURN                           R20 1
