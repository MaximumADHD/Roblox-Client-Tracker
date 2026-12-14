PROTO_0:
        0 GETIMPORT                        R1 K2 [table.clone]
        2 MOVE                             R2 R0
        3 CALL                             R1 1 1
        4 GETUPVAL                         R2 0
        5 GETTABLEKS                       R2 R2 K3 ["name"]
        7 GETUPVAL                         R3 1
        8 SETTABLE                         R3 R1 R2
        9 RETURN                           R1 1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["FFlagAssistantFixToolDisappear"]
        3 JUMPIF                           R1 ; [+8]
        4 GETUPVAL                         R1 1
        5 GETTABLEKS                       R1 R1 K1 ["setToolDisabled"]
        7 GETUPVAL                         R2 2
        8 GETTABLEKS                       R2 R2 K2 ["name"]
       10 NOT                              R3 R0
       11 CALL                             R1 2 0
       12 GETUPVAL                         R1 3
       13 NEWCLOSURE                       R2 P0
       14 CAPTURE                          UPVAL U2
       15 CAPTURE                          VAL R0
       16 CALL                             R1 1 0
       17 RETURN                           R0 0

PROTO_2:
        0 NEWTABLE                         R3 0 0
        2 MOVE                             R4 R0
        3 LOADNIL                          R5
        4 LOADNIL                          R6
        5 FORGPREP                         R4
        6 GETTABLEKS                       R11 R8 K0 ["name"]
        8 GETTABLE                         R10 R1 R11
        9 JUMPIFNOTEQKB                    R10 FALSE ; [+2]
       11 LOADB                            R9 0 +1
       12 LOADB                            R9 1
       13 GETUPVAL                         R11 0
       14 GETTABLEKS                       R12 R8 K0 ["name"]
       16 GETTABLE                         R10 R11 R12
       17 JUMPIFNOT                        R10 ; [+29]
       18 GETUPVAL                         R11 1
       19 LOADK                            R13 K1 ["Tools"]
       20 MOVE                             R14 R10
       21 NAMECALL                         R11 R11 K2 ["getText"]
       23 CALL                             R11 3 1
       24 DUPTABLE                         R12 K7 [{"label", "displayLabel", "isChecked", "onChange"}]
       25 GETTABLEKS                       R13 R8 K0 ["name"]
       27 SETTABLEKS                       R13 R12 K3 ["label"]
       29 SETTABLEKS                       R11 R12 K4 ["displayLabel"]
       31 SETTABLEKS                       R9 R12 K5 ["isChecked"]
       33 NEWCLOSURE                       R13 P0
       34 CAPTURE                          UPVAL U2
       35 CAPTURE                          UPVAL U3
       36 CAPTURE                          VAL R8
       37 CAPTURE                          VAL R2
       38 SETTABLEKS                       R13 R12 K6 ["onChange"]
       40 FASTCALL2                        TABLE_INSERT R3 R12 ; [+5]
       42 MOVE                             R14 R3
       43 MOVE                             R15 R12
       44 GETIMPORT                        R13 K10 [table.insert]
       46 CALL                             R13 2 0
       47 FORGLOOP                         R4 2 ; [-42]
       49 RETURN                           R3 1

PROTO_3:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 1
        2 JUMPIFNOT                        R0 ; [+3]
        3 NEWTABLE                         R0 0 0
        5 RETURN                           R0 1
        6 GETUPVAL                         R1 1
        7 GETUPVAL                         R2 2
        8 GETTABLE                         R0 R1 R2
        9 JUMPIF                           R0 ; [+2]
       10 NEWTABLE                         R0 0 0
       12 RETURN                           R0 1

PROTO_4:
        0 GETIMPORT                        R1 K2 [table.clone]
        2 GETUPVAL                         R2 0
        3 CALL                             R1 1 1
        4 GETUPVAL                         R3 1
        5 GETTABLE                         R2 R1 R3
        6 JUMPIF                           R2 ; [+2]
        7 NEWTABLE                         R2 0 0
        9 MOVE                             R3 R0
       10 MOVE                             R4 R2
       11 CALL                             R3 1 1
       12 GETUPVAL                         R4 1
       13 SETTABLE                         R3 R1 R4
       14 GETUPVAL                         R4 2
       15 MOVE                             R5 R1
       16 CALL                             R4 1 0
       17 RETURN                           R0 0

PROTO_5:
        0 GETIMPORT                        R0 K2 [table.clone]
        2 GETUPVAL                         R1 0
        3 CALL                             R0 1 1
        4 GETUPVAL                         R1 1
        5 LOADNIL                          R2
        6 LOADNIL                          R3
        7 FORGPREP                         R1
        8 GETTABLEKS                       R7 R5 K3 ["name"]
       10 GETTABLE                         R6 R0 R7
       11 JUMPIFEQKB                       R6 FALSE ; [+5]
       13 GETTABLEKS                       R6 R5 K3 ["name"]
       15 LOADB                            R7 1
       16 SETTABLE                         R7 R0 R6
       17 FORGLOOP                         R1 2 ; [-10]
       19 GETUPVAL                         R1 2
       20 GETTABLEKS                       R1 R1 K4 ["setToolEnabledStates"]
       22 MOVE                             R2 R0
       23 CALL                             R1 1 0
       24 RETURN                           R0 0

PROTO_6:
        0 JUMPIFNOT                        R0 ; [+5]
        1 GETTABLEKS                       R1 R0 K0 ["result"]
        3 GETTABLEKS                       R1 R1 K1 ["tools"]
        5 JUMPIF                           R1 ; [+1]
        6 RETURN                           R0 0
        7 GETUPVAL                         R1 0
        8 GETTABLEKS                       R2 R0 K0 ["result"]
       10 GETTABLEKS                       R2 R2 K1 ["tools"]
       12 CALL                             R1 1 0
       13 RETURN                           R0 0

PROTO_7:
        0 DUPTABLE                         R1 K5 [{"useInternalToolDefinitions", "assistantMode", "includeDisabledTools", "isMultiPlayerClientAgent", "isMultiPlayerClientAgentRunning"}]
        1 GETUPVAL                         R2 0
        2 SETTABLEKS                       R2 R1 K0 ["useInternalToolDefinitions"]
        4 GETUPVAL                         R2 1
        5 SETTABLEKS                       R2 R1 K1 ["assistantMode"]
        7 GETUPVAL                         R3 2
        8 GETTABLEKS                       R3 R3 K6 ["FFlagAssistantFixToolDisappear"]
       10 JUMPIFNOT                        R3 ; [+2]
       11 LOADB                            R2 1
       12 JUMP                             ; [+1]
       13 LOADNIL                          R2
       14 SETTABLEKS                       R2 R1 K2 ["includeDisabledTools"]
       16 GETUPVAL                         R2 3
       17 SETTABLEKS                       R2 R1 K3 ["isMultiPlayerClientAgent"]
       19 GETUPVAL                         R2 4
       20 SETTABLEKS                       R2 R1 K4 ["isMultiPlayerClientAgentRunning"]
       22 DUPTABLE                         R2 K8 [{"_meta"}]
       23 SETTABLEKS                       R1 R2 K7 ["_meta"]
       25 MOVE                             R1 R2
       26 MOVE                             R5 R1
       27 NAMECALL                         R3 R0 K9 ["listTools"]
       29 CALL                             R3 2 1
       30 NEWCLOSURE                       R5 P0
       31 CAPTURE                          UPVAL U5
       32 NAMECALL                         R3 R3 K10 ["andThen"]
       34 CALL                             R3 2 0
       35 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOTEQKNIL                  R0 ; [+2]
        3 RETURN                           R0 0
        4 GETUPVAL                         R0 0
        5 NEWCLOSURE                       R1 P0
        6 CAPTURE                          UPVAL U1
        7 CAPTURE                          UPVAL U2
        8 CAPTURE                          UPVAL U3
        9 CAPTURE                          UPVAL U4
       10 CAPTURE                          UPVAL U5
       11 CAPTURE                          UPVAL U6
       12 CALL                             R0 1 0
       13 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETUPVAL                         R2 2
        3 GETUPVAL                         R3 3
        4 CALL                             R0 3 1
        5 RETURN                           R0 1

PROTO_10:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 GETUPVAL                         R2 1
        3 GETTABLEKS                       R2 R2 K0 ["useState"]
        5 NEWTABLE                         R3 0 0
        7 CALL                             R2 1 2
        8 GETUPVAL                         R4 2
        9 CALL                             R4 0 2
       10 GETUPVAL                         R6 3
       11 CALL                             R6 0 1
       12 GETUPVAL                         R7 1
       13 GETTABLEKS                       R7 R7 K1 ["useMemo"]
       15 NEWCLOSURE                       R8 P0
       16 CAPTURE                          UPVAL U4
       17 CAPTURE                          VAL R4
       18 CAPTURE                          VAL R6
       19 NEWTABLE                         R9 0 2
       21 MOVE                             R10 R4
       22 MOVE                             R11 R6
       23 SETLIST                          R9 R10 2 [1]
       25 CALL                             R7 2 1
       26 GETUPVAL                         R8 1
       27 GETTABLEKS                       R8 R8 K2 ["useCallback"]
       29 NEWCLOSURE                       R9 P1
       30 CAPTURE                          VAL R4
       31 CAPTURE                          VAL R6
       32 CAPTURE                          VAL R5
       33 NEWTABLE                         R10 0 3
       35 MOVE                             R11 R4
       36 MOVE                             R12 R6
       37 MOVE                             R13 R5
       38 SETLIST                          R10 R11 3 [1]
       40 CALL                             R8 2 1
       41 LOADNIL                          R9
       42 LOADNIL                          R10
       43 GETUPVAL                         R11 5
       44 GETTABLEKS                       R11 R11 K3 ["FFlagAssistantMultiPlayerAgents"]
       46 JUMPIFNOT                        R11 ; [+6]
       47 GETUPVAL                         R11 6
       48 CALL                             R11 0 1
       49 GETTABLEKS                       R9 R11 K4 ["isMultiPlayerClientAgent"]
       51 GETTABLEKS                       R10 R11 K5 ["isMultiPlayerClientAgentRunning"]
       53 GETUPVAL                         R11 5
       54 GETTABLEKS                       R11 R11 K6 ["FFlagAssistantFixToolDisappear"]
       56 JUMPIFNOT                        R11 ; [+14]
       57 GETUPVAL                         R11 1
       58 GETTABLEKS                       R11 R11 K7 ["useEffect"]
       60 NEWCLOSURE                       R12 P2
       61 CAPTURE                          VAL R7
       62 CAPTURE                          VAL R2
       63 CAPTURE                          UPVAL U7
       64 NEWTABLE                         R13 0 2
       66 MOVE                             R14 R7
       67 MOVE                             R15 R2
       68 SETLIST                          R13 R14 2 [1]
       70 CALL                             R11 2 0
       71 LOADNIL                          R11
       72 GETUPVAL                         R12 1
       73 GETTABLEKS                       R12 R12 K8 ["useContext"]
       75 GETUPVAL                         R13 8
       76 GETTABLEKS                       R13 R13 K9 ["Context"]
       78 CALL                             R12 1 1
       79 GETUPVAL                         R13 9
       80 CALL                             R13 0 1
       81 JUMPIF                           R13 ; [+13]
       82 MOVE                             R13 R12
       83 JUMPIFNOT                        R13 ; [+11]
       84 GETTABLEKS                       R14 R12 K10 ["selectedProvider"]
       86 GETUPVAL                         R15 10
       87 GETTABLEKS                       R15 R15 K11 ["LLMProviderTypes"]
       89 GETTABLEKS                       R15 R15 K12 ["Studio"]
       91 JUMPIFEQ                         R14 R15 ; [+2]
       93 LOADB                            R13 0 +1
       94 LOADB                            R13 1
       95 MOVE                             R11 R13
       96 GETUPVAL                         R13 1
       97 GETTABLEKS                       R13 R13 K7 ["useEffect"]
       99 NEWCLOSURE                       R14 P3
      100 CAPTURE                          VAL R1
      101 CAPTURE                          REF R11
      102 CAPTURE                          VAL R6
      103 CAPTURE                          UPVAL U5
      104 CAPTURE                          REF R9
      105 CAPTURE                          REF R10
      106 CAPTURE                          VAL R3
      107 NEWTABLE                         R15 0 5
      109 MOVE                             R16 R1
      110 MOVE                             R17 R11
      111 MOVE                             R18 R6
      112 MOVE                             R19 R9
      113 MOVE                             R20 R10
      114 SETLIST                          R15 R16 5 [1]
      116 CALL                             R13 2 0
      117 GETUPVAL                         R13 1
      118 GETTABLEKS                       R13 R13 K1 ["useMemo"]
      120 NEWCLOSURE                       R14 P4
      121 CAPTURE                          UPVAL U11
      122 CAPTURE                          VAL R2
      123 CAPTURE                          VAL R7
      124 CAPTURE                          VAL R8
      125 NEWTABLE                         R15 0 3
      127 MOVE                             R16 R2
      128 MOVE                             R17 R7
      129 MOVE                             R18 R8
      130 SETLIST                          R15 R16 3 [1]
      132 CALL                             R13 2 1
      133 GETUPVAL                         R14 12
      134 GETUPVAL                         R15 13
      135 GETTABLEKS                       R15 R15 K13 ["Components"]
      137 GETTABLEKS                       R15 R15 K14 ["Contexts"]
      139 GETTABLEKS                       R15 R15 K15 ["OptionsContextProvider"]
      141 DUPTABLE                         R16 K17 [{"options"}]
      142 SETTABLEKS                       R13 R16 K16 ["options"]
      144 GETTABLEKS                       R17 R0 K18 ["children"]
      146 CALL                             R14 3 -1
      147 CLOSEUPVALS                      R9
      148 RETURN                           R14 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Assistant"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["AssistantUI"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["ModelContextProtocol"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Packages"]
       25 GETTABLEKS                       R4 R4 K9 ["React"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K5 [require]
       30 GETTABLEKS                       R5 R0 K10 ["Src"]
       32 GETTABLEKS                       R5 R5 K11 ["Host"]
       34 GETTABLEKS                       R5 R5 K12 ["startMcpHost"]
       36 CALL                             R4 1 1
       37 GETTABLEKS                       R5 R1 K13 ["Types"]
       39 GETTABLEKS                       R6 R1 K14 ["Components"]
       41 GETTABLEKS                       R6 R6 K15 ["Hooks"]
       43 GETTABLEKS                       R6 R6 K16 ["useAssistantMode"]
       45 GETTABLEKS                       R7 R1 K14 ["Components"]
       47 GETTABLEKS                       R7 R7 K15 ["Hooks"]
       49 GETTABLEKS                       R7 R7 K17 ["useMultiPlayerClientAgentStates"]
       51 GETTABLEKS                       R8 R1 K14 ["Components"]
       53 GETTABLEKS                       R8 R8 K15 ["Hooks"]
       55 GETTABLEKS                       R8 R8 K18 ["useAssistantModeToolStates"]
       57 GETTABLEKS                       R9 R1 K14 ["Components"]
       59 GETTABLEKS                       R9 R9 K19 ["Contexts"]
       61 GETTABLEKS                       R9 R9 K20 ["LLMProviderSelectionContext"]
       63 GETIMPORT                        R10 K5 [require]
       65 GETTABLEKS                       R11 R0 K10 ["Src"]
       67 GETTABLEKS                       R11 R11 K21 ["Flags"]
       69 CALL                             R10 1 1
       70 GETTABLEKS                       R11 R1 K14 ["Components"]
       72 GETTABLEKS                       R11 R11 K15 ["Hooks"]
       74 GETTABLEKS                       R11 R11 K22 ["useWithClient"]
       76 GETTABLEKS                       R12 R2 K23 ["ToolRegistry"]
       78 GETTABLEKS                       R13 R1 K24 ["Resources"]
       80 GETTABLEKS                       R13 R13 K25 ["Localization"]
       82 GETTABLEKS                       R13 R13 K26 ["Translator"]
       84 GETTABLEKS                       R14 R1 K27 ["Tools"]
       86 GETTABLEKS                       R14 R14 K28 ["ToolTypes"]
       88 GETTABLEKS                       R14 R14 K29 ["ToolNames"]
       90 GETTABLEKS                       R15 R1 K30 ["FlagUtils"]
       92 GETTABLEKS                       R15 R15 K31 ["getIsAnimationGenEnabled"]
       94 GETTABLEKS                       R16 R1 K30 ["FlagUtils"]
       96 GETTABLEKS                       R16 R16 K32 ["getIsAssistantBuildParityUX"]
       98 GETTABLEKS                       R16 R16 K33 ["get"]
      100 GETTABLEKS                       R17 R1 K30 ["FlagUtils"]
      102 GETTABLEKS                       R17 R17 K34 ["getIsAssistantUseRemoteService"]
      104 GETTABLEKS                       R17 R17 K33 ["get"]
      106 GETTABLEKS                       R18 R3 K35 ["createElement"]
      108 NEWTABLE                         R19 32 0
      110 GETTABLEKS                       R20 R14 K36 ["AnimationGen"]
      112 MOVE                             R22 R15
      113 CALL                             R22 0 1
      114 JUMPIFNOT                        R22 ; [+2]
      115 LOADK                            R21 K36 ["AnimationGen"]
      116 JUMP                             ; [+1]
      117 LOADNIL                          R21
      118 SETTABLE                         R21 R19 R20
      119 GETTABLEKS                       R20 R14 K37 ["AssetInsert"]
      121 LOADK                            R21 K37 ["AssetInsert"]
      122 SETTABLE                         R21 R19 R20
      123 GETTABLEKS                       R20 R14 K38 ["AssetSearch"]
      125 LOADK                            R21 K38 ["AssetSearch"]
      126 SETTABLE                         R21 R19 R20
      127 GETTABLEKS                       R20 R14 K39 ["AvatarAutoSetup"]
      129 GETTABLEKS                       R22 R10 K40 ["FFlagAssistantAvatarAutoSetupTool"]
      131 JUMPIFNOT                        R22 ; [+2]
      132 LOADK                            R21 K39 ["AvatarAutoSetup"]
      133 JUMP                             ; [+1]
      134 LOADNIL                          R21
      135 SETTABLE                         R21 R19 R20
      136 GETTABLEKS                       R20 R14 K41 ["AvatarGen"]
      138 GETTABLEKS                       R22 R10 K42 ["FFlagAssistantAvatarGenTool"]
      140 JUMPIFNOT                        R22 ; [+2]
      141 LOADK                            R21 K41 ["AvatarGen"]
      142 JUMP                             ; [+1]
      143 LOADNIL                          R21
      144 SETTABLE                         R21 R19 R20
      145 GETTABLEKS                       R20 R14 K43 ["CharacterNavigation"]
      147 LOADK                            R21 K43 ["CharacterNavigation"]
      148 SETTABLE                         R21 R19 R20
      149 GETTABLEKS                       R20 R14 K44 ["ExecuteLuau"]
      151 LOADK                            R21 K44 ["ExecuteLuau"]
      152 SETTABLE                         R21 R19 R20
      153 GETTABLEKS                       R20 R14 K45 ["GetConsoleOutput"]
      155 LOADK                            R21 K45 ["GetConsoleOutput"]
      156 SETTABLE                         R21 R19 R20
      157 GETTABLEKS                       R20 R14 K46 ["GetStudioState"]
      159 LOADK                            R21 K46 ["GetStudioState"]
      160 SETTABLE                         R21 R19 R20
      161 GETTABLEKS                       R20 R14 K47 ["MaterialGen"]
      163 LOADK                            R21 K48 ["GenerateMaterial"]
      164 SETTABLE                         R21 R19 R20
      165 GETTABLEKS                       R20 R14 K49 ["MeshGen"]
      167 LOADK                            R21 K49 ["MeshGen"]
      168 SETTABLE                         R21 R19 R20
      169 GETTABLEKS                       R20 R14 K50 ["MultiEdit"]
      171 LOADK                            R21 K51 ["MultiEditUpdated"]
      172 SETTABLE                         R21 R19 R20
      173 GETTABLEKS                       R20 R14 K52 ["PrimitiveGen"]
      175 LOADK                            R21 K52 ["PrimitiveGen"]
      176 SETTABLE                         R21 R19 R20
      177 GETTABLEKS                       R20 R14 K53 ["ScreenCapture"]
      179 LOADK                            R21 K53 ["ScreenCapture"]
      180 SETTABLE                         R21 R19 R20
      181 GETTABLEKS                       R20 R14 K54 ["StartStopPlay"]
      183 LOADK                            R21 K54 ["StartStopPlay"]
      184 SETTABLE                         R21 R19 R20
      185 GETTABLEKS                       R20 R14 K55 ["UploadImage"]
      187 LOADK                            R21 K55 ["UploadImage"]
      188 SETTABLE                         R21 R19 R20
      189 GETTABLEKS                       R20 R14 K56 ["UserKeyboardInput"]
      191 LOADK                            R21 K56 ["UserKeyboardInput"]
      192 SETTABLE                         R21 R19 R20
      193 GETTABLEKS                       R20 R14 K57 ["UserMouseInput"]
      195 LOADK                            R21 K57 ["UserMouseInput"]
      196 SETTABLE                         R21 R19 R20
      197 GETTABLEKS                       R20 R10 K58 ["FFlagAssistantBranchServiceTool"]
      199 JUMPIFNOT                        R20 ; [+7]
      200 GETTABLEKS                       R20 R10 K59 ["EngineFeatureBranchServiceTeamCreateMergeLuau"]
      202 JUMPIFNOT                        R20 ; [+4]
      203 GETTABLEKS                       R20 R14 K60 ["BranchService"]
      205 LOADK                            R21 K60 ["BranchService"]
      206 SETTABLE                         R21 R19 R20
      207 GETTABLEKS                       R20 R10 K61 ["FFlagAssistantMultiPlayerAgents"]
      209 JUMPIFNOT                        R20 ; [+16]
      210 GETTABLEKS                       R20 R14 K62 ["StartMultiPlayerAgents"]
      212 LOADK                            R21 K62 ["StartMultiPlayerAgents"]
      213 SETTABLE                         R21 R19 R20
      214 GETTABLEKS                       R20 R14 K63 ["StopMultiPlayerAgents"]
      216 LOADK                            R21 K63 ["StopMultiPlayerAgents"]
      217 SETTABLE                         R21 R19 R20
      218 GETTABLEKS                       R20 R14 K64 ["MultiPlayerAgentsCommunication"]
      220 LOADK                            R21 K64 ["MultiPlayerAgentsCommunication"]
      221 SETTABLE                         R21 R19 R20
      222 GETTABLEKS                       R20 R14 K65 ["WaitForMultiPlayerAgentsCommunication"]
      224 LOADK                            R21 K65 ["WaitForMultiPlayerAgentsCommunication"]
      225 SETTABLE                         R21 R19 R20
      226 DUPCLOSURE                       R20 K66 [PROTO_2]
      227 CAPTURE                          VAL R19
      228 CAPTURE                          VAL R13
      229 CAPTURE                          VAL R10
      230 CAPTURE                          VAL R12
      231 DUPCLOSURE                       R21 K67 [PROTO_10]
      232 CAPTURE                          VAL R11
      233 CAPTURE                          VAL R3
      234 CAPTURE                          VAL R8
      235 CAPTURE                          VAL R6
      236 CAPTURE                          VAL R16
      237 CAPTURE                          VAL R10
      238 CAPTURE                          VAL R7
      239 CAPTURE                          VAL R4
      240 CAPTURE                          VAL R9
      241 CAPTURE                          VAL R17
      242 CAPTURE                          VAL R5
      243 CAPTURE                          VAL R20
      244 CAPTURE                          VAL R18
      245 CAPTURE                          VAL R1
      246 RETURN                           R21 1
