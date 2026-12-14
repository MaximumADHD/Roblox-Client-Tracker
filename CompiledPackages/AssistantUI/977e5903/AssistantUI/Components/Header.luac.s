PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["FIntAssistantMinPopoverHeight"]
        3 RETURN                           R0 1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 SETTABLEKS                       R1 R0 K0 ["expanded"]
        3 DUPTABLE                         R1 K3 [{["rawTransformValues"] = True}]
        4 RETURN                           R1 1

PROTO_2:
        0 LOADB                            R1 0
        1 LOADB                            R2 0
        2 GETTABLEKS                       R3 R0 K0 ["messages"]
        4 MOVE                             R4 R3
        5 LOADNIL                          R5
        6 LOADNIL                          R6
        7 FORGPREP                         R4
        8 GETTABLEKS                       R9 R8 K1 ["contents"]
       10 LOADNIL                          R10
       11 LOADNIL                          R11
       12 FORGPREP                         R9
       13 GETTABLEKS                       R14 R13 K2 ["expanded"]
       15 JUMPIFEQKNIL                     R14 ; [+5]
       17 LOADB                            R1 1
       18 GETTABLEKS                       R2 R13 K2 ["expanded"]
       20 JUMPIF                           R2 ; [+2]
       21 FORGLOOP                         R9 2 ; [-9]
       23 JUMPIF                           R2 ; [+2]
       24 FORGLOOP                         R4 2 ; [-17]
       26 JUMPIFNOT                        R1 ; [+33]
       27 NOT                              R4 R2
       28 MOVE                             R5 R3
       29 LOADNIL                          R6
       30 LOADNIL                          R7
       31 FORGPREP                         R5
       32 GETTABLEKS                       R10 R9 K1 ["contents"]
       34 LOADNIL                          R11
       35 LOADNIL                          R12
       36 FORGPREP                         R10
       37 GETTABLEKS                       R15 R14 K2 ["expanded"]
       39 JUMPIFEQKNIL                     R15 ; [+16]
       41 GETTABLEKS                       R15 R14 K2 ["expanded"]
       43 JUMPIFEQ                         R15 R4 ; [+12]
       45 GETUPVAL                         R15 0
       46 DUPTABLE                         R16 K6 [{"messageId", "contentId", "transformFn"}]
       47 SETTABLEKS                       R8 R16 K3 ["messageId"]
       49 SETTABLEKS                       R13 R16 K4 ["contentId"]
       51 NEWCLOSURE                       R17 P0
       52 CAPTURE                          VAL R4
       53 SETTABLEKS                       R17 R16 K5 ["transformFn"]
       55 CALL                             R15 1 0
       56 FORGLOOP                         R10 2 ; [-20]
       58 FORGLOOP                         R5 2 ; [-27]
       60 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 NEWCLOSURE                       R1 P0
        2 CAPTURE                          UPVAL U1
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 GETUPVAL                         R2 1
        3 CALL                             R2 0 1
        4 GETUPVAL                         R3 2
        5 GETTABLEKS                       R3 R3 K0 ["Hooks"]
        7 GETTABLEKS                       R3 R3 K1 ["useTokens"]
        9 CALL                             R3 0 1
       10 GETTABLEKS                       R4 R3 K2 ["Config"]
       12 GETTABLEKS                       R4 R4 K3 ["ColorMode"]
       14 GETTABLEKS                       R4 R4 K4 ["Name"]
       16 GETUPVAL                         R5 3
       17 GETTABLEKS                       R5 R5 K5 ["useCallback"]
       19 NEWCLOSURE                       R6 P0
       20 CAPTURE                          VAL R2
       21 CAPTURE                          VAL R1
       22 NEWTABLE                         R7 0 2
       24 MOVE                             R8 R1
       25 MOVE                             R9 R2
       26 SETLIST                          R7 R8 2 [1]
       28 CALL                             R5 2 1
       29 GETUPVAL                         R6 4
       30 GETUPVAL                         R7 5
       31 DUPTABLE                         R8 K10 [{["tag"] = "align-x-center align-y-center size-600-600 radius-small bg-action-link", ["onActivated"], ["LayoutOrder"]}]
       32 SETTABLEKS                       R5 R8 K8 ["onActivated"]
       34 GETTABLEKS                       R9 R0 K9 ["LayoutOrder"]
       36 SETTABLEKS                       R9 R8 K9 ["LayoutOrder"]
       38 DUPTABLE                         R9 K12 [{"ExpandImage"}]
       39 GETUPVAL                         R10 4
       40 GETUPVAL                         R11 6
       41 DUPTABLE                         R12 K15 [{["tag"] = "size-400-400 content-emphasis", ["Image"]}]
       42 GETUPVAL                         R14 7
       43 GETTABLE                         R13 R14 R4
       44 SETTABLEKS                       R13 R12 K14 ["Image"]
       46 CALL                             R10 2 1
       47 SETTABLEKS                       R10 R9 K11 ["ExpandImage"]
       49 CALL                             R6 3 -1
       50 RETURN                           R6 -1

PROTO_5:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["selectedModel"]
        3 GETUPVAL                         R1 1
        4 JUMPIFNOTEQ                      R0 R1 ; [+8]
        6 GETUPVAL                         R0 2
        7 LOADK                            R2 K1 ["SettingsDialog"]
        8 LOADK                            R3 K2 ["Default"]
        9 NAMECALL                         R0 R0 K3 ["getText"]
       11 CALL                             R0 3 -1
       12 RETURN                           R0 -1
       13 GETUPVAL                         R0 0
       14 GETTABLEKS                       R0 R0 K0 ["selectedModel"]
       16 RETURN                           R0 1

PROTO_6:
        0 DUPTABLE                         R0 K6 [{"ManageIntegrations", "EditApiKeys", "InternalSettings", "ManageSkills", "AssistantSettings", "Usage"}]
        1 GETUPVAL                         R1 0
        2 LOADK                            R3 K7 ["IntegrationManagement"]
        3 LOADK                            R4 K0 ["ManageIntegrations"]
        4 NAMECALL                         R1 R1 K8 ["getText"]
        6 CALL                             R1 3 1
        7 SETTABLEKS                       R1 R0 K0 ["ManageIntegrations"]
        9 GETUPVAL                         R1 0
       10 LOADK                            R3 K9 ["SettingsDialog"]
       11 LOADK                            R4 K1 ["EditApiKeys"]
       12 NAMECALL                         R1 R1 K8 ["getText"]
       14 CALL                             R1 3 1
       15 SETTABLEKS                       R1 R0 K1 ["EditApiKeys"]
       17 GETUPVAL                         R1 0
       18 LOADK                            R3 K10 ["InternalFeatures"]
       19 LOADK                            R4 K11 ["Title"]
       20 NAMECALL                         R1 R1 K8 ["getText"]
       22 CALL                             R1 3 1
       23 SETTABLEKS                       R1 R0 K2 ["InternalSettings"]
       25 GETUPVAL                         R1 0
       26 LOADK                            R3 K12 ["Skills"]
       27 LOADK                            R4 K3 ["ManageSkills"]
       28 NAMECALL                         R1 R1 K8 ["getText"]
       30 CALL                             R1 3 1
       31 SETTABLEKS                       R1 R0 K3 ["ManageSkills"]
       33 GETUPVAL                         R1 0
       34 LOADK                            R3 K9 ["SettingsDialog"]
       35 LOADK                            R4 K13 ["OverflowMenuTitle"]
       36 NAMECALL                         R1 R1 K8 ["getText"]
       38 CALL                             R1 3 1
       39 SETTABLEKS                       R1 R0 K4 ["AssistantSettings"]
       41 GETUPVAL                         R1 0
       42 LOADK                            R3 K14 ["CreditMetering"]
       43 LOADK                            R4 K15 ["UsageTitle"]
       44 NAMECALL                         R1 R1 K8 ["getText"]
       46 CALL                             R1 3 1
       47 SETTABLEKS                       R1 R0 K5 ["Usage"]
       49 RETURN                           R0 1

PROTO_7:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 1
        2 JUMPIFNOT                        R0 ; [+2]
        3 GETUPVAL                         R0 1
        4 JUMPIF                           R0 ; [+2]
        5 LOADNIL                          R0
        6 RETURN                           R0 1
        7 GETUPVAL                         R0 2
        8 LOADK                            R2 K0 ["CreditMetering"]
        9 LOADK                            R3 K1 ["FreeUsagePercent"]
       10 DUPTABLE                         R4 K3 [{"percent"}]
       11 GETIMPORT                        R5 K6 [string.format]
       13 LOADK                            R6 K7 ["%d"]
       14 GETUPVAL                         R7 3
       15 GETTABLEKS                       R7 R7 K8 ["getPercentUsed"]
       17 GETUPVAL                         R8 1
       18 CALL                             R7 1 -1
       19 CALL                             R5 -1 1
       20 SETTABLEKS                       R5 R4 K2 ["percent"]
       22 NAMECALL                         R0 R0 K9 ["getText"]
       24 CALL                             R0 4 -1
       25 RETURN                           R0 -1

PROTO_8:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 0
        2 CALL                             R0 1 0
        3 GETUPVAL                         R0 1
        4 CALL                             R0 0 0
        5 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R4 0
        1 DUPTABLE                         R5 K3 [{"id", "text", "onActivated"}]
        2 SETTABLEKS                       R0 R5 K0 ["id"]
        4 SETTABLEKS                       R1 R5 K1 ["text"]
        6 NEWCLOSURE                       R6 P0
        7 CAPTURE                          UPVAL U1
        8 CAPTURE                          VAL R2
        9 SETTABLEKS                       R6 R5 K2 ["onActivated"]
       11 FASTCALL2                        TABLE_INSERT R4 R5 ; [+3]
       13 GETIMPORT                        R3 K6 [table.insert]
       15 CALL                             R3 2 0
       16 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 0
        2 CALL                             R0 1 0
        3 GETUPVAL                         R0 1
        4 CALL                             R0 0 0
        5 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 0
        2 CALL                             R0 1 0
        3 GETUPVAL                         R0 1
        4 CALL                             R0 0 0
        5 RETURN                           R0 0

PROTO_12:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 0
        2 CALL                             R0 1 0
        3 GETUPVAL                         R0 1
        4 GETTABLEKS                       R0 R0 K0 ["showSettings"]
        6 CALL                             R0 0 0
        7 RETURN                           R0 0

PROTO_13:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 0
        2 CALL                             R0 1 0
        3 GETUPVAL                         R0 1
        4 GETTABLEKS                       R0 R0 K0 ["showIntegrations"]
        6 CALL                             R0 0 0
        7 RETURN                           R0 0

PROTO_14:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 0
        2 CALL                             R0 1 0
        3 GETUPVAL                         R0 1
        4 GETTABLEKS                       R0 R0 K0 ["showSkills"]
        6 CALL                             R0 0 0
        7 RETURN                           R0 0

PROTO_15:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 0
        2 CALL                             R0 1 0
        3 GETUPVAL                         R0 1
        4 GETTABLEKS                       R0 R0 K0 ["showInternalSettings"]
        6 CALL                             R0 0 0
        7 RETURN                           R0 0

PROTO_16:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 0
        2 CALL                             R0 1 0
        3 GETUPVAL                         R0 1
        4 CALL                             R0 0 0
        5 RETURN                           R0 0

PROTO_17:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 0
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_18:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Disconnect"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_19:
        0 GETUPVAL                         R0 0
        1 JUMPIF                           R0 ; [+1]
        2 RETURN                           R0 0
        3 GETUPVAL                         R0 1
        4 GETTABLEKS                       R0 R0 K0 ["current"]
        6 JUMPIF                           R0 ; [+1]
        7 RETURN                           R0 0
        8 LOADK                            R3 K1 ["LayerCollector"]
        9 NAMECALL                         R1 R0 K2 ["FindFirstAncestorWhichIsA"]
       11 CALL                             R1 2 1
       12 JUMPIF                           R1 ; [+1]
       13 RETURN                           R0 0
       14 LOADK                            R4 K3 ["AbsoluteSize"]
       15 NAMECALL                         R2 R1 K4 ["GetPropertyChangedSignal"]
       17 CALL                             R2 2 1
       18 NEWCLOSURE                       R4 P0
       19 CAPTURE                          UPVAL U2
       20 NAMECALL                         R2 R2 K5 ["Connect"]
       22 CALL                             R2 2 1
       23 NEWCLOSURE                       R3 P1
       24 CAPTURE                          VAL R2
       25 RETURN                           R3 1

PROTO_20:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["FFlagAssistantUseFoundationOverflowMenu"]
        3 JUMPIFNOT                        R0 ; [+1]
        4 RETURN                           R0 0
        5 GETUPVAL                         R0 1
        6 GETTABLEKS                       R0 R0 K1 ["current"]
        8 JUMPIF                           R0 ; [+1]
        9 RETURN                           R0 0
       10 NAMECALL                         R1 R0 K2 ["GetDescendants"]
       12 CALL                             R1 1 3
       13 FORGPREP                         R1
       14 LOADK                            R8 K3 ["TextLabel"]
       15 NAMECALL                         R6 R5 K4 ["IsA"]
       17 CALL                             R6 2 1
       18 JUMPIFNOT                        R6 ; [+7]
       19 LOADB                            R6 0
       20 SETTABLEKS                       R6 R5 K5 ["TextWrapped"]
       22 GETIMPORT                        R6 K9 [Enum.TextTruncate.None]
       24 SETTABLEKS                       R6 R5 K7 ["TextTruncate"]
       26 FORGLOOP                         R1 2 ; [-13]
       28 RETURN                           R0 0

PROTO_21:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+4]
        2 GETUPVAL                         R0 1
        3 LOADB                            R1 0
        4 CALL                             R0 1 0
        5 RETURN                           R0 0
        6 GETUPVAL                         R0 2
        7 GETTABLEKS                       R0 R0 K0 ["current"]
        9 JUMPIFNOT                        R0 ; [+19]
       10 LOADK                            R3 K1 ["LayerCollector"]
       11 NAMECALL                         R1 R0 K2 ["FindFirstAncestorWhichIsA"]
       13 CALL                             R1 2 1
       14 JUMPIFNOT                        R1 ; [+14]
       15 GETTABLEKS                       R2 R1 K3 ["AbsoluteSize"]
       17 GETTABLEKS                       R2 R2 K4 ["Y"]
       19 GETUPVAL                         R3 3
       20 GETTABLEKS                       R3 R3 K5 ["FIntAssistantMinPopoverHeight"]
       22 JUMPIFNOTLT                      R2 R3 ; [+6]
       24 GETIMPORT                        R2 K7 [warn]
       26 LOADK                            R3 K8 ["Assistant: Widget too small to display settings menu"]
       27 CALL                             R2 1 0
       28 RETURN                           R0 0
       29 GETUPVAL                         R1 1
       30 LOADB                            R2 1
       31 CALL                             R1 1 0
       32 RETURN                           R0 0

PROTO_22:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 0
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_23:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 0
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_24:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["Hooks"]
        3 GETTABLEKS                       R1 R1 K1 ["useTokens"]
        5 CALL                             R1 0 1
        6 GETUPVAL                         R2 1
        7 GETTABLEKS                       R2 R2 K2 ["FFlagMCPAssistantManagementMenu"]
        9 JUMPIF                           R2 ; [+3]
       10 GETUPVAL                         R2 1
       11 GETTABLEKS                       R2 R2 K3 ["FFlagAssistantMultiEditExternalClient"]
       13 GETUPVAL                         R3 2
       14 GETTABLEKS                       R3 R3 K4 ["useState"]
       16 LOADB                            R4 0
       17 CALL                             R3 1 2
       18 GETUPVAL                         R5 3
       19 MOVE                             R6 R4
       20 CALL                             R5 1 0
       21 GETUPVAL                         R5 2
       22 GETTABLEKS                       R5 R5 K5 ["useContext"]
       24 GETUPVAL                         R6 4
       25 GETTABLEKS                       R6 R6 K6 ["Context"]
       27 CALL                             R5 1 1
       28 GETUPVAL                         R6 2
       29 GETTABLEKS                       R6 R6 K7 ["useMemo"]
       31 NEWCLOSURE                       R7 P0
       32 CAPTURE                          VAL R5
       33 CAPTURE                          UPVAL U5
       34 CAPTURE                          UPVAL U6
       35 NEWTABLE                         R8 0 2
       37 GETTABLEKS                       R9 R5 K8 ["selectedModel"]
       39 GETUPVAL                         R10 6
       40 GETTABLEKS                       R10 R10 K9 ["locale"]
       42 SETLIST                          R8 R9 2 [1]
       44 CALL                             R6 2 1
       45 GETUPVAL                         R7 2
       46 GETTABLEKS                       R7 R7 K5 ["useContext"]
       48 GETUPVAL                         R8 7
       49 GETTABLEKS                       R8 R8 K6 ["Context"]
       51 CALL                             R7 1 1
       52 GETTABLEKS                       R8 R7 K10 ["quotaSummary"]
       54 GETUPVAL                         R9 2
       55 GETTABLEKS                       R9 R9 K7 ["useMemo"]
       57 DUPCLOSURE                       R10 K11 [PROTO_6]
       58 CAPTURE                          UPVAL U6
       59 NEWTABLE                         R11 0 1
       61 GETUPVAL                         R12 6
       62 GETTABLEKS                       R12 R12 K9 ["locale"]
       64 SETLIST                          R11 R12 1 [1]
       66 CALL                             R9 2 1
       67 GETUPVAL                         R10 2
       68 GETTABLEKS                       R10 R10 K7 ["useMemo"]
       70 NEWCLOSURE                       R11 P2
       71 CAPTURE                          UPVAL U8
       72 CAPTURE                          VAL R8
       73 CAPTURE                          UPVAL U6
       74 CAPTURE                          UPVAL U9
       75 NEWTABLE                         R12 0 2
       77 MOVE                             R13 R8
       78 GETUPVAL                         R14 6
       79 GETTABLEKS                       R14 R14 K9 ["locale"]
       81 SETLIST                          R12 R13 2 [1]
       83 CALL                             R10 2 1
       84 NEWTABLE                         R11 0 0
       86 NEWTABLE                         R12 0 0
       88 NEWTABLE                         R13 0 0
       90 GETUPVAL                         R14 1
       91 GETTABLEKS                       R14 R14 K12 ["FFlagAssistantUseFoundationOverflowMenu"]
       93 JUMPIFNOT                        R14 ; [+191]
       94 NEWCLOSURE                       R14 P3
       95 CAPTURE                          VAL R11
       96 CAPTURE                          VAL R4
       97 GETUPVAL                         R15 8
       98 CALL                             R15 0 1
       99 JUMPIFNOT                        R15 ; [+22]
      100 GETTABLEKS                       R15 R0 K13 ["showSettings"]
      102 JUMPIFNOT                        R15 ; [+120]
      103 GETTABLEKS                       R15 R9 K14 ["AssistantSettings"]
      105 GETTABLEKS                       R16 R0 K13 ["showSettings"]
      107 DUPTABLE                         R19 K19 [{["id"] = "settings", ["text"], ["onActivated"]}]
      108 SETTABLEKS                       R15 R19 K17 ["text"]
      110 NEWCLOSURE                       R20 P4
      111 CAPTURE                          VAL R4
      112 CAPTURE                          VAL R16
      113 SETTABLEKS                       R20 R19 K18 ["onActivated"]
      115 FASTCALL2                        TABLE_INSERT R11 R19 ; [+4]
      117 MOVE                             R18 R11
      118 GETIMPORT                        R17 K22 [table.insert]
      120 CALL                             R17 2 0
      121 JUMP                             ; [+101]
      122 GETTABLEKS                       R15 R0 K13 ["showSettings"]
      124 JUMPIFNOT                        R15 ; [+34]
      125 GETTABLEKS                       R15 R9 K23 ["EditApiKeys"]
      127 GETTABLEKS                       R16 R0 K13 ["showSettings"]
      129 DUPTABLE                         R19 K25 [{["id"] = "api-keys", ["text"], ["onActivated"]}]
      130 SETTABLEKS                       R15 R19 K17 ["text"]
      132 NEWCLOSURE                       R20 P4
      133 CAPTURE                          VAL R4
      134 CAPTURE                          VAL R16
      135 SETTABLEKS                       R20 R19 K18 ["onActivated"]
      137 FASTCALL2                        TABLE_INSERT R11 R19 ; [+4]
      139 MOVE                             R18 R11
      140 GETIMPORT                        R17 K22 [table.insert]
      142 CALL                             R17 2 0
      143 LENGTH                           R16 R11
      144 GETTABLE                         R15 R11 R16
      145 DUPTABLE                         R16 K27 [{"type", "text"}]
      146 GETUPVAL                         R17 0
      147 GETTABLEKS                       R17 R17 K28 ["Enums"]
      149 GETTABLEKS                       R17 R17 K29 ["AccessoryType"]
      151 GETTABLEKS                       R17 R17 K30 ["Hint"]
      153 SETTABLEKS                       R17 R16 K26 ["type"]
      155 SETTABLEKS                       R6 R16 K17 ["text"]
      157 SETTABLEKS                       R16 R15 K31 ["trailing"]
      159 JUMPIFNOT                        R2 ; [+21]
      160 GETTABLEKS                       R15 R0 K32 ["showIntegrations"]
      162 JUMPIFNOT                        R15 ; [+18]
      163 GETTABLEKS                       R15 R9 K33 ["ManageIntegrations"]
      165 GETTABLEKS                       R16 R0 K32 ["showIntegrations"]
      167 DUPTABLE                         R19 K35 [{["id"] = "integrations", ["text"], ["onActivated"]}]
      168 SETTABLEKS                       R15 R19 K17 ["text"]
      170 NEWCLOSURE                       R20 P4
      171 CAPTURE                          VAL R4
      172 CAPTURE                          VAL R16
      173 SETTABLEKS                       R20 R19 K18 ["onActivated"]
      175 FASTCALL2                        TABLE_INSERT R11 R19 ; [+4]
      177 MOVE                             R18 R11
      178 GETIMPORT                        R17 K22 [table.insert]
      180 CALL                             R17 2 0
      181 GETTABLEKS                       R15 R0 K36 ["showSkills"]
      183 JUMPIFNOT                        R15 ; [+18]
      184 GETTABLEKS                       R15 R9 K37 ["ManageSkills"]
      186 GETTABLEKS                       R16 R0 K36 ["showSkills"]
      188 DUPTABLE                         R19 K39 [{["id"] = "skills", ["text"], ["onActivated"]}]
      189 SETTABLEKS                       R15 R19 K17 ["text"]
      191 NEWCLOSURE                       R20 P4
      192 CAPTURE                          VAL R4
      193 CAPTURE                          VAL R16
      194 SETTABLEKS                       R20 R19 K18 ["onActivated"]
      196 FASTCALL2                        TABLE_INSERT R11 R19 ; [+4]
      198 MOVE                             R18 R11
      199 GETIMPORT                        R17 K22 [table.insert]
      201 CALL                             R17 2 0
      202 GETTABLEKS                       R15 R0 K40 ["showInternalSettings"]
      204 JUMPIFNOT                        R15 ; [+18]
      205 GETTABLEKS                       R15 R9 K41 ["InternalSettings"]
      207 GETTABLEKS                       R16 R0 K40 ["showInternalSettings"]
      209 DUPTABLE                         R19 K43 [{["id"] = "internal-settings", ["text"], ["onActivated"]}]
      210 SETTABLEKS                       R15 R19 K17 ["text"]
      212 NEWCLOSURE                       R20 P4
      213 CAPTURE                          VAL R4
      214 CAPTURE                          VAL R16
      215 SETTABLEKS                       R20 R19 K18 ["onActivated"]
      217 FASTCALL2                        TABLE_INSERT R11 R19 ; [+4]
      219 MOVE                             R18 R11
      220 GETIMPORT                        R17 K22 [table.insert]
      222 CALL                             R17 2 0
      223 LENGTH                           R15 R11
      224 LOADN                            R16 0
      225 JUMPIFNOTLT                      R16 R15 ; [+10]
      227 DUPTABLE                         R17 K45 [{"items"}]
      228 SETTABLEKS                       R11 R17 K44 ["items"]
      230 FASTCALL2                        TABLE_INSERT R12 R17 ; [+4]
      232 MOVE                             R16 R12
      233 GETIMPORT                        R15 K22 [table.insert]
      235 CALL                             R15 2 0
      236 GETUPVAL                         R15 8
      237 CALL                             R15 0 1
      238 JUMPIFNOT                        R15 ; [+377]
      239 GETTABLEKS                       R15 R0 K46 ["showUsage"]
      241 JUMPIFNOT                        R15 ; [+374]
      242 GETTABLEKS                       R15 R0 K46 ["showUsage"]
      244 DUPTABLE                         R18 K45 [{"items"}]
      245 NEWTABLE                         R19 0 1
      247 DUPTABLE                         R20 K48 [{["id"] = "usage", ["text"], ["trailing"], ["onActivated"]}]
      248 GETTABLEKS                       R21 R9 K49 ["Usage"]
      250 SETTABLEKS                       R21 R20 K17 ["text"]
      252 JUMPIFNOT                        R10 ; [+13]
      253 DUPTABLE                         R21 K27 [{"type", "text"}]
      254 GETUPVAL                         R22 0
      255 GETTABLEKS                       R22 R22 K28 ["Enums"]
      257 GETTABLEKS                       R22 R22 K29 ["AccessoryType"]
      259 GETTABLEKS                       R22 R22 K30 ["Hint"]
      261 SETTABLEKS                       R22 R21 K26 ["type"]
      263 SETTABLEKS                       R10 R21 K17 ["text"]
      265 JUMP                             ; [+1]
      266 LOADNIL                          R21
      267 SETTABLEKS                       R21 R20 K31 ["trailing"]
      269 NEWCLOSURE                       R21 P5
      270 CAPTURE                          VAL R4
      271 CAPTURE                          VAL R15
      272 SETTABLEKS                       R21 R20 K18 ["onActivated"]
      274 SETLIST                          R19 R20 1 [1]
      276 SETTABLEKS                       R19 R18 K44 ["items"]
      278 FASTCALL2                        TABLE_INSERT R12 R18 ; [+4]
      280 MOVE                             R17 R12
      281 GETIMPORT                        R16 K22 [table.insert]
      283 CALL                             R16 2 0
      284 JUMP                             ; [+331]
      285 GETUPVAL                         R14 10
      286 CALL                             R14 0 1
      287 GETUPVAL                         R15 8
      288 CALL                             R15 0 1
      289 JUMPIFNOT                        R15 ; [+32]
      290 GETTABLEKS                       R15 R0 K13 ["showSettings"]
      292 JUMPIFNOT                        R15 ; [+249]
      293 GETTABLEKS                       R15 R0 K13 ["showSettings"]
      295 GETUPVAL                         R16 11
      296 GETUPVAL                         R17 12
      297 DUPTABLE                         R18 K53 [{["tag"] = "row align-y-center gap-small size-full-0 auto-y padding-x-small padding-y-xsmall radius-small", ["LayoutOrder"], ["onActivated"]}]
      298 MOVE                             R19 R14
      299 CALL                             R19 0 1
      300 SETTABLEKS                       R19 R18 K52 ["LayoutOrder"]
      302 NEWCLOSURE                       R19 P6
      303 CAPTURE                          VAL R4
      304 CAPTURE                          VAL R15
      305 SETTABLEKS                       R19 R18 K18 ["onActivated"]
      307 DUPTABLE                         R19 K55 [{"Label"}]
      308 GETUPVAL                         R20 11
      309 GETUPVAL                         R21 13
      310 DUPTABLE                         R22 K59 [{["tag"] = "auto-xy text-body-small text-align-x-left content-emphasis", ["Text"], ["LayoutOrder"] = 1}]
      311 GETTABLEKS                       R23 R9 K14 ["AssistantSettings"]
      313 SETTABLEKS                       R23 R22 K57 ["Text"]
      315 CALL                             R20 2 1
      316 SETTABLEKS                       R20 R19 K54 ["Label"]
      318 CALL                             R16 3 1
      319 SETTABLEKS                       R16 R13 K60 ["AssistantSettingsRow"]
      321 JUMP                             ; [+220]
      322 GETTABLEKS                       R15 R0 K13 ["showSettings"]
      324 JUMPIFNOT                        R15 ; [+69]
      325 GETUPVAL                         R15 11
      326 GETUPVAL                         R16 12
      327 DUPTABLE                         R17 K62 [{["tag"] = "col gap-xxsmall auto-xy", ["LayoutOrder"]}]
      328 MOVE                             R18 R14
      329 CALL                             R18 0 1
      330 SETTABLEKS                       R18 R17 K52 ["LayoutOrder"]
      332 DUPTABLE                         R18 K65 [{"EditApiKeysButton", "CurrentModelText"}]
      333 GETUPVAL                         R19 11
      334 GETUPVAL                         R20 14
      335 DUPTABLE                         R21 K69 [{"text", "size", "variant", "fillBehavior", "LayoutOrder", "onActivated"}]
      336 GETTABLEKS                       R22 R9 K23 ["EditApiKeys"]
      338 SETTABLEKS                       R22 R21 K17 ["text"]
      340 GETUPVAL                         R22 0
      341 GETTABLEKS                       R22 R22 K28 ["Enums"]
      343 GETTABLEKS                       R22 R22 K70 ["ButtonSize"]
      345 GETTABLEKS                       R22 R22 K71 ["XSmall"]
      347 SETTABLEKS                       R22 R21 K66 ["size"]
      349 GETUPVAL                         R22 0
      350 GETTABLEKS                       R22 R22 K28 ["Enums"]
      352 GETTABLEKS                       R22 R22 K72 ["ButtonVariant"]
      354 GETTABLEKS                       R22 R22 K57 ["Text"]
      356 SETTABLEKS                       R22 R21 K67 ["variant"]
      358 GETUPVAL                         R22 0
      359 GETTABLEKS                       R22 R22 K28 ["Enums"]
      361 GETTABLEKS                       R22 R22 K73 ["FillBehavior"]
      363 GETTABLEKS                       R22 R22 K74 ["Fill"]
      365 SETTABLEKS                       R22 R21 K68 ["fillBehavior"]
      367 MOVE                             R22 R14
      368 CALL                             R22 0 1
      369 SETTABLEKS                       R22 R21 K52 ["LayoutOrder"]
      371 NEWCLOSURE                       R22 P7
      372 CAPTURE                          VAL R4
      373 CAPTURE                          VAL R0
      374 SETTABLEKS                       R22 R21 K18 ["onActivated"]
      376 CALL                             R19 2 1
      377 SETTABLEKS                       R19 R18 K63 ["EditApiKeysButton"]
      379 GETUPVAL                         R19 11
      380 GETUPVAL                         R20 13
      381 DUPTABLE                         R21 K76 [{["tag"] = "auto-xy padding-left-small text-caption-medium text-wrap text-align-x-left", ["Text"], ["LayoutOrder"]}]
      382 SETTABLEKS                       R6 R21 K57 ["Text"]
      384 MOVE                             R22 R14
      385 CALL                             R22 0 1
      386 SETTABLEKS                       R22 R21 K52 ["LayoutOrder"]
      388 CALL                             R19 2 1
      389 SETTABLEKS                       R19 R18 K64 ["CurrentModelText"]
      391 CALL                             R15 3 1
      392 SETTABLEKS                       R15 R13 K77 ["EditApiKeysGroup"]
      394 JUMPIFNOT                        R2 ; [+49]
      395 GETTABLEKS                       R15 R0 K32 ["showIntegrations"]
      397 JUMPIFNOT                        R15 ; [+46]
      398 GETUPVAL                         R15 11
      399 GETUPVAL                         R16 14
      400 DUPTABLE                         R17 K69 [{"text", "size", "variant", "fillBehavior", "LayoutOrder", "onActivated"}]
      401 GETTABLEKS                       R18 R9 K33 ["ManageIntegrations"]
      403 SETTABLEKS                       R18 R17 K17 ["text"]
      405 GETUPVAL                         R18 0
      406 GETTABLEKS                       R18 R18 K28 ["Enums"]
      408 GETTABLEKS                       R18 R18 K70 ["ButtonSize"]
      410 GETTABLEKS                       R18 R18 K71 ["XSmall"]
      412 SETTABLEKS                       R18 R17 K66 ["size"]
      414 GETUPVAL                         R18 0
      415 GETTABLEKS                       R18 R18 K28 ["Enums"]
      417 GETTABLEKS                       R18 R18 K72 ["ButtonVariant"]
      419 GETTABLEKS                       R18 R18 K57 ["Text"]
      421 SETTABLEKS                       R18 R17 K67 ["variant"]
      423 GETUPVAL                         R18 0
      424 GETTABLEKS                       R18 R18 K28 ["Enums"]
      426 GETTABLEKS                       R18 R18 K73 ["FillBehavior"]
      428 GETTABLEKS                       R18 R18 K74 ["Fill"]
      430 SETTABLEKS                       R18 R17 K68 ["fillBehavior"]
      432 MOVE                             R18 R14
      433 CALL                             R18 0 1
      434 SETTABLEKS                       R18 R17 K52 ["LayoutOrder"]
      436 NEWCLOSURE                       R18 P8
      437 CAPTURE                          VAL R4
      438 CAPTURE                          VAL R0
      439 SETTABLEKS                       R18 R17 K18 ["onActivated"]
      441 CALL                             R15 2 1
      442 SETTABLEKS                       R15 R13 K78 ["ManageIntegrationsButton"]
      444 GETTABLEKS                       R15 R0 K36 ["showSkills"]
      446 JUMPIFNOT                        R15 ; [+46]
      447 GETUPVAL                         R15 11
      448 GETUPVAL                         R16 14
      449 DUPTABLE                         R17 K69 [{"text", "size", "variant", "fillBehavior", "LayoutOrder", "onActivated"}]
      450 GETTABLEKS                       R18 R9 K37 ["ManageSkills"]
      452 SETTABLEKS                       R18 R17 K17 ["text"]
      454 GETUPVAL                         R18 0
      455 GETTABLEKS                       R18 R18 K28 ["Enums"]
      457 GETTABLEKS                       R18 R18 K70 ["ButtonSize"]
      459 GETTABLEKS                       R18 R18 K71 ["XSmall"]
      461 SETTABLEKS                       R18 R17 K66 ["size"]
      463 GETUPVAL                         R18 0
      464 GETTABLEKS                       R18 R18 K28 ["Enums"]
      466 GETTABLEKS                       R18 R18 K72 ["ButtonVariant"]
      468 GETTABLEKS                       R18 R18 K57 ["Text"]
      470 SETTABLEKS                       R18 R17 K67 ["variant"]
      472 GETUPVAL                         R18 0
      473 GETTABLEKS                       R18 R18 K28 ["Enums"]
      475 GETTABLEKS                       R18 R18 K73 ["FillBehavior"]
      477 GETTABLEKS                       R18 R18 K74 ["Fill"]
      479 SETTABLEKS                       R18 R17 K68 ["fillBehavior"]
      481 MOVE                             R18 R14
      482 CALL                             R18 0 1
      483 SETTABLEKS                       R18 R17 K52 ["LayoutOrder"]
      485 NEWCLOSURE                       R18 P9
      486 CAPTURE                          VAL R4
      487 CAPTURE                          VAL R0
      488 SETTABLEKS                       R18 R17 K18 ["onActivated"]
      490 CALL                             R15 2 1
      491 SETTABLEKS                       R15 R13 K79 ["ManageSkillsButton"]
      493 GETTABLEKS                       R15 R0 K40 ["showInternalSettings"]
      495 JUMPIFNOT                        R15 ; [+46]
      496 GETUPVAL                         R15 11
      497 GETUPVAL                         R16 14
      498 DUPTABLE                         R17 K69 [{"text", "size", "variant", "fillBehavior", "LayoutOrder", "onActivated"}]
      499 GETTABLEKS                       R18 R9 K41 ["InternalSettings"]
      501 SETTABLEKS                       R18 R17 K17 ["text"]
      503 GETUPVAL                         R18 0
      504 GETTABLEKS                       R18 R18 K28 ["Enums"]
      506 GETTABLEKS                       R18 R18 K70 ["ButtonSize"]
      508 GETTABLEKS                       R18 R18 K71 ["XSmall"]
      510 SETTABLEKS                       R18 R17 K66 ["size"]
      512 GETUPVAL                         R18 0
      513 GETTABLEKS                       R18 R18 K28 ["Enums"]
      515 GETTABLEKS                       R18 R18 K72 ["ButtonVariant"]
      517 GETTABLEKS                       R18 R18 K57 ["Text"]
      519 SETTABLEKS                       R18 R17 K67 ["variant"]
      521 GETUPVAL                         R18 0
      522 GETTABLEKS                       R18 R18 K28 ["Enums"]
      524 GETTABLEKS                       R18 R18 K73 ["FillBehavior"]
      526 GETTABLEKS                       R18 R18 K74 ["Fill"]
      528 SETTABLEKS                       R18 R17 K68 ["fillBehavior"]
      530 MOVE                             R18 R14
      531 CALL                             R18 0 1
      532 SETTABLEKS                       R18 R17 K52 ["LayoutOrder"]
      534 NEWCLOSURE                       R18 P10
      535 CAPTURE                          VAL R4
      536 CAPTURE                          VAL R0
      537 SETTABLEKS                       R18 R17 K18 ["onActivated"]
      539 CALL                             R15 2 1
      540 SETTABLEKS                       R15 R13 K80 ["InternalSettingsButton"]
      542 GETUPVAL                         R15 8
      543 CALL                             R15 0 1
      544 JUMPIFNOT                        R15 ; [+71]
      545 GETTABLEKS                       R15 R0 K46 ["showUsage"]
      547 JUMPIFNOT                        R15 ; [+68]
      548 GETTABLEKS                       R15 R0 K46 ["showUsage"]
      550 GETTABLEKS                       R16 R13 K60 ["AssistantSettingsRow"]
      552 JUMPIFNOT                        R16 ; [+19]
      553 GETUPVAL                         R16 11
      554 GETUPVAL                         R17 15
      555 DUPTABLE                         R18 K81 [{"variant", "LayoutOrder"}]
      556 GETUPVAL                         R19 0
      557 GETTABLEKS                       R19 R19 K28 ["Enums"]
      559 GETTABLEKS                       R19 R19 K82 ["DividerVariant"]
      561 GETTABLEKS                       R19 R19 K83 ["Default"]
      563 SETTABLEKS                       R19 R18 K67 ["variant"]
      565 MOVE                             R19 R14
      566 CALL                             R19 0 1
      567 SETTABLEKS                       R19 R18 K52 ["LayoutOrder"]
      569 CALL                             R16 2 1
      570 SETTABLEKS                       R16 R13 K84 ["SettingsUsageDivider"]
      572 GETUPVAL                         R16 11
      573 GETUPVAL                         R17 12
      574 DUPTABLE                         R18 K86 [{["tag"] = "col gap-xxsmall size-full-0 auto-y padding-x-small padding-y-xsmall radius-small", ["LayoutOrder"], ["onActivated"]}]
      575 MOVE                             R19 R14
      576 CALL                             R19 0 1
      577 SETTABLEKS                       R19 R18 K52 ["LayoutOrder"]
      579 NEWCLOSURE                       R19 P11
      580 CAPTURE                          VAL R4
      581 CAPTURE                          VAL R15
      582 SETTABLEKS                       R19 R18 K18 ["onActivated"]
      584 DUPTABLE                         R19 K88 [{"TitleRow"}]
      585 GETUPVAL                         R20 11
      586 GETUPVAL                         R21 12
      587 DUPTABLE                         R22 K90 [{["tag"] = "row flex-between align-y-center size-full-0 auto-y", ["LayoutOrder"] = 1}]
      588 DUPTABLE                         R23 K92 [{"Label", "Summary"}]
      589 GETUPVAL                         R24 11
      590 GETUPVAL                         R25 13
      591 DUPTABLE                         R26 K59 [{["tag"] = "auto-xy text-body-small text-align-x-left content-emphasis", ["Text"], ["LayoutOrder"] = 1}]
      592 GETTABLEKS                       R27 R9 K49 ["Usage"]
      594 SETTABLEKS                       R27 R26 K57 ["Text"]
      596 CALL                             R24 2 1
      597 SETTABLEKS                       R24 R23 K54 ["Label"]
      599 JUMPIFNOT                        R10 ; [+7]
      600 GETUPVAL                         R24 11
      601 GETUPVAL                         R25 13
      602 DUPTABLE                         R26 K95 [{["tag"] = "auto-xy text-body-small text-align-x-right content-muted", ["Text"], ["LayoutOrder"] = 2}]
      603 SETTABLEKS                       R10 R26 K57 ["Text"]
      605 CALL                             R24 2 1
      606 JUMP                             ; [+1]
      607 LOADNIL                          R24
      608 SETTABLEKS                       R24 R23 K91 ["Summary"]
      610 CALL                             R20 3 1
      611 SETTABLEKS                       R20 R19 K87 ["TitleRow"]
      613 CALL                             R16 3 1
      614 SETTABLEKS                       R16 R13 K96 ["UsageRow"]
      616 GETUPVAL                         R14 2
      617 GETTABLEKS                       R14 R14 K97 ["useRef"]
      619 LOADNIL                          R15
      620 CALL                             R14 1 1
      621 GETUPVAL                         R15 2
      622 GETTABLEKS                       R15 R15 K97 ["useRef"]
      624 LOADNIL                          R16
      625 CALL                             R15 1 1
      626 GETUPVAL                         R16 2
      627 GETTABLEKS                       R16 R16 K98 ["useEffect"]
      629 NEWCLOSURE                       R17 P12
      630 CAPTURE                          VAL R3
      631 CAPTURE                          VAL R14
      632 CAPTURE                          VAL R4
      633 NEWTABLE                         R18 0 1
      635 MOVE                             R19 R3
      636 SETLIST                          R18 R19 1 [1]
      638 CALL                             R16 2 0
      639 GETUPVAL                         R16 2
      640 GETTABLEKS                       R16 R16 K98 ["useEffect"]
      642 NEWCLOSURE                       R17 P13
      643 CAPTURE                          UPVAL U1
      644 CAPTURE                          VAL R15
      645 NEWTABLE                         R18 0 1
      647 GETTABLEKS                       R19 R15 K99 ["current"]
      649 SETLIST                          R18 R19 1 [1]
      651 CALL                             R16 2 0
      652 GETUPVAL                         R16 2
      653 GETTABLEKS                       R16 R16 K100 ["useCallback"]
      655 NEWCLOSURE                       R17 P14
      656 CAPTURE                          VAL R3
      657 CAPTURE                          VAL R4
      658 CAPTURE                          VAL R14
      659 CAPTURE                          UPVAL U1
      660 NEWTABLE                         R18 0 1
      662 MOVE                             R19 R3
      663 SETLIST                          R18 R19 1 [1]
      665 CALL                             R16 2 1
      666 GETUPVAL                         R17 1
      667 GETTABLEKS                       R17 R17 K12 ["FFlagAssistantUseFoundationOverflowMenu"]
      669 JUMPIFNOT                        R17 ; [+87]
      670 GETUPVAL                         R17 11
      671 GETUPVAL                         R18 16
      672 DUPTABLE                         R19 K105 [{"size", "isOpen", "items", "align", "LayoutOrder", "testId", "onPressedOutside"}]
      673 GETUPVAL                         R20 0
      674 GETTABLEKS                       R20 R20 K28 ["Enums"]
      676 GETTABLEKS                       R20 R20 K106 ["InputSize"]
      678 GETTABLEKS                       R20 R20 K71 ["XSmall"]
      680 SETTABLEKS                       R20 R19 K66 ["size"]
      682 SETTABLEKS                       R3 R19 K101 ["isOpen"]
      684 SETTABLEKS                       R12 R19 K44 ["items"]
      686 GETUPVAL                         R20 0
      687 GETTABLEKS                       R20 R20 K28 ["Enums"]
      689 GETTABLEKS                       R20 R20 K107 ["PopoverAlign"]
      691 GETTABLEKS                       R20 R20 K108 ["End"]
      693 SETTABLEKS                       R20 R19 K102 ["align"]
      695 GETTABLEKS                       R20 R0 K52 ["LayoutOrder"]
      697 SETTABLEKS                       R20 R19 K52 ["LayoutOrder"]
      699 GETUPVAL                         R20 17
      700 GETTABLEKS                       R20 R20 K109 ["Header"]
      702 GETTABLEKS                       R20 R20 K110 ["SettingsMenu"]
      704 SETTABLEKS                       R20 R19 K103 ["testId"]
      706 NEWCLOSURE                       R20 P15
      707 CAPTURE                          VAL R4
      708 SETTABLEKS                       R20 R19 K104 ["onPressedOutside"]
      710 DUPTABLE                         R20 K112 [{"Button"}]
      711 GETUPVAL                         R21 11
      712 GETUPVAL                         R22 18
      713 DUPTABLE                         R23 K115 [{"ref", "icon", "size", "variant", "onActivated", "testId"}]
      714 SETTABLEKS                       R14 R23 K113 ["ref"]
      716 GETUPVAL                         R24 0
      717 GETTABLEKS                       R24 R24 K28 ["Enums"]
      719 GETTABLEKS                       R24 R24 K116 ["IconName"]
      721 GETTABLEKS                       R24 R24 K117 ["ThreeDotsHorizontal"]
      723 SETTABLEKS                       R24 R23 K114 ["icon"]
      725 GETUPVAL                         R24 0
      726 GETTABLEKS                       R24 R24 K28 ["Enums"]
      728 GETTABLEKS                       R24 R24 K106 ["InputSize"]
      730 GETTABLEKS                       R24 R24 K71 ["XSmall"]
      732 SETTABLEKS                       R24 R23 K66 ["size"]
      734 GETUPVAL                         R24 0
      735 GETTABLEKS                       R24 R24 K28 ["Enums"]
      737 GETTABLEKS                       R24 R24 K72 ["ButtonVariant"]
      739 GETTABLEKS                       R24 R24 K118 ["Utility"]
      741 SETTABLEKS                       R24 R23 K67 ["variant"]
      743 SETTABLEKS                       R16 R23 K18 ["onActivated"]
      745 GETUPVAL                         R24 17
      746 GETTABLEKS                       R24 R24 K109 ["Header"]
      748 GETTABLEKS                       R24 R24 K119 ["SettingsButton"]
      750 SETTABLEKS                       R24 R23 K103 ["testId"]
      752 CALL                             R21 2 1
      753 SETTABLEKS                       R21 R20 K111 ["Button"]
      755 CALL                             R17 3 -1
      756 RETURN                           R17 -1
      757 GETUPVAL                         R17 11
      758 GETUPVAL                         R18 19
      759 GETTABLEKS                       R18 R18 K120 ["Root"]
      761 DUPTABLE                         R19 K121 [{"isOpen"}]
      762 SETTABLEKS                       R3 R19 K101 ["isOpen"]
      764 DUPTABLE                         R20 K124 [{"SettingsAnchor", "Content"}]
      765 GETUPVAL                         R21 11
      766 GETUPVAL                         R22 19
      767 GETTABLEKS                       R22 R22 K125 ["Anchor"]
      769 DUPTABLE                         R23 K126 [{"LayoutOrder", "ref"}]
      770 GETTABLEKS                       R24 R0 K52 ["LayoutOrder"]
      772 SETTABLEKS                       R24 R23 K52 ["LayoutOrder"]
      774 SETTABLEKS                       R14 R23 K113 ["ref"]
      776 DUPTABLE                         R24 K112 [{"Button"}]
      777 GETUPVAL                         R25 11
      778 GETUPVAL                         R26 18
      779 DUPTABLE                         R27 K127 [{"icon", "size", "variant", "onActivated", "testId"}]
      780 GETUPVAL                         R28 0
      781 GETTABLEKS                       R28 R28 K28 ["Enums"]
      783 GETTABLEKS                       R28 R28 K116 ["IconName"]
      785 GETTABLEKS                       R28 R28 K117 ["ThreeDotsHorizontal"]
      787 SETTABLEKS                       R28 R27 K114 ["icon"]
      789 GETUPVAL                         R28 0
      790 GETTABLEKS                       R28 R28 K28 ["Enums"]
      792 GETTABLEKS                       R28 R28 K106 ["InputSize"]
      794 GETTABLEKS                       R28 R28 K71 ["XSmall"]
      796 SETTABLEKS                       R28 R27 K66 ["size"]
      798 GETUPVAL                         R28 0
      799 GETTABLEKS                       R28 R28 K28 ["Enums"]
      801 GETTABLEKS                       R28 R28 K72 ["ButtonVariant"]
      803 GETTABLEKS                       R28 R28 K118 ["Utility"]
      805 SETTABLEKS                       R28 R27 K67 ["variant"]
      807 SETTABLEKS                       R16 R27 K18 ["onActivated"]
      809 GETUPVAL                         R28 17
      810 GETTABLEKS                       R28 R28 K109 ["Header"]
      812 GETTABLEKS                       R28 R28 K119 ["SettingsButton"]
      814 SETTABLEKS                       R28 R27 K103 ["testId"]
      816 CALL                             R25 2 1
      817 SETTABLEKS                       R25 R24 K111 ["Button"]
      819 CALL                             R21 3 1
      820 SETTABLEKS                       R21 R20 K122 ["SettingsAnchor"]
      822 GETUPVAL                         R21 11
      823 GETUPVAL                         R22 19
      824 GETTABLEKS                       R22 R22 K123 ["Content"]
      826 DUPTABLE                         R23 K131 [{["side"], ["align"], ["hasArrow"] = False, ["onPressedOutside"]}]
      827 DUPTABLE                         R24 K134 [{"position", "offset"}]
      828 GETUPVAL                         R25 0
      829 GETTABLEKS                       R25 R25 K28 ["Enums"]
      831 GETTABLEKS                       R25 R25 K135 ["PopoverSide"]
      833 GETTABLEKS                       R25 R25 K136 ["Bottom"]
      835 SETTABLEKS                       R25 R24 K132 ["position"]
      837 GETTABLEKS                       R25 R1 K137 ["Gap"]
      839 GETTABLEKS                       R25 R25 K71 ["XSmall"]
      841 SETTABLEKS                       R25 R24 K133 ["offset"]
      843 SETTABLEKS                       R24 R23 K128 ["side"]
      845 GETUPVAL                         R25 8
      846 CALL                             R25 0 1
      847 JUMPIFNOT                        R25 ; [+18]
      848 DUPTABLE                         R24 K134 [{"position", "offset"}]
      849 GETUPVAL                         R25 0
      850 GETTABLEKS                       R25 R25 K28 ["Enums"]
      852 GETTABLEKS                       R25 R25 K107 ["PopoverAlign"]
      854 GETTABLEKS                       R25 R25 K108 ["End"]
      856 SETTABLEKS                       R25 R24 K132 ["position"]
      858 GETTABLEKS                       R26 R1 K137 ["Gap"]
      860 GETTABLEKS                       R26 R26 K71 ["XSmall"]
      862 MINUS                            R25 R26
      863 SETTABLEKS                       R25 R24 K133 ["offset"]
      865 JUMP                             ; [+7]
      866 GETUPVAL                         R24 0
      867 GETTABLEKS                       R24 R24 K28 ["Enums"]
      869 GETTABLEKS                       R24 R24 K107 ["PopoverAlign"]
      871 GETTABLEKS                       R24 R24 K138 ["Start"]
      873 SETTABLEKS                       R24 R23 K102 ["align"]
      875 NEWCLOSURE                       R24 P16
      876 CAPTURE                          VAL R4
      877 SETTABLEKS                       R24 R23 K104 ["onPressedOutside"]
      879 DUPTABLE                         R24 K140 [{"SettingsContent"}]
      880 GETUPVAL                         R26 8
      881 CALL                             R26 0 1
      882 JUMPIFNOT                        R26 ; [+22]
      883 GETUPVAL                         R25 11
      884 GETUPVAL                         R26 12
      885 DUPTABLE                         R27 K143 [{["tag"] = "col align-x-left gap-small auto-y padding-y-small stroke-standard stroke-default radius-medium bg-surface-100", ["Size"], ["ref"], ["testId"]}]
      886 GETIMPORT                        R28 K146 [UDim2.fromOffset]
      888 LOADN                            R29 180
      889 LOADN                            R30 0
      890 CALL                             R28 2 1
      891 SETTABLEKS                       R28 R27 K142 ["Size"]
      893 SETTABLEKS                       R15 R27 K113 ["ref"]
      895 GETUPVAL                         R28 17
      896 GETTABLEKS                       R28 R28 K109 ["Header"]
      898 GETTABLEKS                       R28 R28 K139 ["SettingsContent"]
      900 SETTABLEKS                       R28 R27 K103 ["testId"]
      902 MOVE                             R28 R13
      903 CALL                             R25 3 1
      904 JUMP                             ; [+24]
      905 GETUPVAL                         R25 11
      906 GETUPVAL                         R26 12
      907 DUPTABLE                         R27 K149 [{["tag"] = "col align-x-left gap-small auto-xy padding-small radius-medium bg-surface-100", ["ref"], ["testId"], ["sizeConstraint"]}]
      908 SETTABLEKS                       R15 R27 K113 ["ref"]
      910 GETUPVAL                         R28 17
      911 GETTABLEKS                       R28 R28 K109 ["Header"]
      913 GETTABLEKS                       R28 R28 K139 ["SettingsContent"]
      915 SETTABLEKS                       R28 R27 K103 ["testId"]
      917 DUPTABLE                         R28 K151 [{"MinSize"}]
      918 GETIMPORT                        R29 K154 [Vector2.new]
      920 LOADN                            R30 150
      921 LOADN                            R31 0
      922 CALL                             R29 2 1
      923 SETTABLEKS                       R29 R28 K150 ["MinSize"]
      925 SETTABLEKS                       R28 R27 K148 ["sizeConstraint"]
      927 MOVE                             R28 R13
      928 CALL                             R25 3 1
      929 SETTABLEKS                       R25 R24 K139 ["SettingsContent"]
      931 CALL                             R21 3 1
      932 SETTABLEKS                       R21 R20 K123 ["Content"]
      934 CALL                             R17 3 -1
      935 RETURN                           R17 -1

PROTO_25:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 0
        3 RETURN                           R0 0

PROTO_26:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Disconnect"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_27:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETTABLEKS                       R1 R1 K0 ["getVersionMismatch"]
        4 CALL                             R1 0 -1
        5 CALL                             R0 -1 0
        6 GETUPVAL                         R0 1
        7 GETTABLEKS                       R0 R0 K1 ["VersionMismatchChanged"]
        9 NEWCLOSURE                       R2 P0
       10 CAPTURE                          UPVAL U0
       11 NAMECALL                         R0 R0 K2 ["Connect"]
       13 CALL                             R0 2 1
       14 NEWCLOSURE                       R1 P1
       15 CAPTURE                          VAL R0
       16 RETURN                           R1 1

PROTO_28:
        0 DUPTABLE                         R0 K1 [{"VersionMismatchWarning"}]
        1 GETUPVAL                         R1 0
        2 LOADK                            R3 K2 ["VersionMismatch"]
        3 LOADK                            R4 K0 ["VersionMismatchWarning"]
        4 NAMECALL                         R1 R1 K3 ["getText"]
        6 CALL                             R1 3 1
        7 SETTABLEKS                       R1 R0 K0 ["VersionMismatchWarning"]
        9 RETURN                           R0 1

PROTO_29:
        0 GETUPVAL                         R1 0
        1 LOADB                            R2 1
        2 GETUPVAL                         R3 1
        3 GETTABLEKS                       R3 R3 K0 ["Enums"]
        5 GETTABLEKS                       R3 R3 K1 ["ControlState"]
        7 GETTABLEKS                       R3 R3 K2 ["Hover"]
        9 JUMPIFEQ                         R0 R3 ; [+12]
       11 GETUPVAL                         R3 1
       12 GETTABLEKS                       R3 R3 K0 ["Enums"]
       14 GETTABLEKS                       R3 R3 K1 ["ControlState"]
       16 GETTABLEKS                       R3 R3 K3 ["Pressed"]
       18 JUMPIFEQ                         R0 R3 ; [+2]
       20 LOADB                            R2 0 +1
       21 LOADB                            R2 1
       22 CALL                             R1 1 0
       23 RETURN                           R0 0

PROTO_30:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["Hooks"]
        3 GETTABLEKS                       R1 R1 K1 ["useTokens"]
        5 CALL                             R1 0 1
        6 GETUPVAL                         R2 1
        7 GETTABLEKS                       R2 R2 K2 ["useState"]
        9 LOADB                            R3 0
       10 CALL                             R2 1 2
       11 GETUPVAL                         R4 1
       12 GETTABLEKS                       R4 R4 K2 ["useState"]
       14 LOADB                            R5 0
       15 CALL                             R4 1 2
       16 GETUPVAL                         R6 1
       17 GETTABLEKS                       R6 R6 K3 ["useEffect"]
       19 NEWCLOSURE                       R7 P0
       20 CAPTURE                          VAL R5
       21 CAPTURE                          UPVAL U2
       22 NEWTABLE                         R8 0 0
       24 CALL                             R6 2 0
       25 GETUPVAL                         R6 1
       26 GETTABLEKS                       R6 R6 K4 ["useMemo"]
       28 DUPCLOSURE                       R7 K5 [PROTO_28]
       29 CAPTURE                          UPVAL U3
       30 NEWTABLE                         R8 0 1
       32 GETUPVAL                         R9 3
       33 GETTABLEKS                       R9 R9 K6 ["locale"]
       35 SETLIST                          R8 R9 1 [1]
       37 CALL                             R6 2 1
       38 JUMPIF                           R4 ; [+15]
       39 GETUPVAL                         R7 4
       40 GETUPVAL                         R8 5
       41 DUPTABLE                         R9 K11 [{["tag"] = "auto-xy text-caption-small content-muted", ["Text"], ["LayoutOrder"]}]
       42 GETUPVAL                         R10 2
       43 GETTABLEKS                       R10 R10 K12 ["getVersion"]
       45 CALL                             R10 0 1
       46 SETTABLEKS                       R10 R9 K9 ["Text"]
       48 GETTABLEKS                       R10 R0 K10 ["LayoutOrder"]
       50 SETTABLEKS                       R10 R9 K10 ["LayoutOrder"]
       52 CALL                             R7 2 -1
       53 RETURN                           R7 -1
       54 GETUPVAL                         R7 6
       55 CALL                             R7 0 1
       56 GETUPVAL                         R8 4
       57 GETUPVAL                         R9 7
       58 GETTABLEKS                       R9 R9 K13 ["Root"]
       60 DUPTABLE                         R10 K15 [{"isOpen"}]
       61 SETTABLEKS                       R2 R10 K14 ["isOpen"]
       63 DUPTABLE                         R11 K18 [{"SettingsAnchor", "Content"}]
       64 GETUPVAL                         R12 4
       65 GETUPVAL                         R13 7
       66 GETTABLEKS                       R13 R13 K19 ["Anchor"]
       68 DUPTABLE                         R14 K20 [{"LayoutOrder"}]
       69 GETTABLEKS                       R15 R0 K10 ["LayoutOrder"]
       71 SETTABLEKS                       R15 R14 K10 ["LayoutOrder"]
       73 DUPTABLE                         R15 K22 [{"Background"}]
       74 GETUPVAL                         R16 4
       75 GETUPVAL                         R17 8
       76 DUPTABLE                         R18 K25 [{["tag"] = "row align-x-center align-y-center gap-xsmall auto-xy padding-xsmall radius-medium", ["onStateChanged"], ["LayoutOrder"]}]
       77 NEWCLOSURE                       R19 P2
       78 CAPTURE                          VAL R3
       79 CAPTURE                          UPVAL U0
       80 SETTABLEKS                       R19 R18 K24 ["onStateChanged"]
       82 MOVE                             R19 R7
       83 CALL                             R19 0 1
       84 SETTABLEKS                       R19 R18 K10 ["LayoutOrder"]
       86 DUPTABLE                         R19 K28 [{"Icon", "Version"}]
       87 GETUPVAL                         R20 4
       88 GETUPVAL                         R21 9
       89 DUPTABLE                         R22 K33 [{"name", "style", "size", "LayoutOrder", "testId"}]
       90 GETUPVAL                         R23 0
       91 GETTABLEKS                       R23 R23 K34 ["Enums"]
       93 GETTABLEKS                       R23 R23 K35 ["IconName"]
       95 GETTABLEKS                       R23 R23 K36 ["TriangleExclamation"]
       97 SETTABLEKS                       R23 R22 K29 ["name"]
       99 GETTABLEKS                       R23 R1 K37 ["Color"]
      101 GETTABLEKS                       R23 R23 K38 ["System"]
      103 GETTABLEKS                       R23 R23 K39 ["Warning"]
      105 SETTABLEKS                       R23 R22 K30 ["style"]
      107 GETUPVAL                         R23 0
      108 GETTABLEKS                       R23 R23 K34 ["Enums"]
      110 GETTABLEKS                       R23 R23 K40 ["IconSize"]
      112 GETTABLEKS                       R23 R23 K41 ["Medium"]
      114 SETTABLEKS                       R23 R22 K31 ["size"]
      116 MOVE                             R23 R7
      117 CALL                             R23 0 1
      118 SETTABLEKS                       R23 R22 K10 ["LayoutOrder"]
      120 GETUPVAL                         R23 10
      121 GETTABLEKS                       R23 R23 K42 ["Header"]
      123 GETTABLEKS                       R23 R23 K43 ["VersionMismatchIcon"]
      125 SETTABLEKS                       R23 R22 K32 ["testId"]
      127 CALL                             R20 2 1
      128 SETTABLEKS                       R20 R19 K26 ["Icon"]
      130 GETUPVAL                         R20 4
      131 GETUPVAL                         R21 5
      132 DUPTABLE                         R22 K11 [{["tag"] = "auto-xy text-caption-small content-muted", ["Text"], ["LayoutOrder"]}]
      133 GETUPVAL                         R23 2
      134 GETTABLEKS                       R23 R23 K12 ["getVersion"]
      136 CALL                             R23 0 1
      137 SETTABLEKS                       R23 R22 K9 ["Text"]
      139 MOVE                             R23 R7
      140 CALL                             R23 0 1
      141 SETTABLEKS                       R23 R22 K10 ["LayoutOrder"]
      143 CALL                             R20 2 1
      144 SETTABLEKS                       R20 R19 K27 ["Version"]
      146 CALL                             R16 3 1
      147 SETTABLEKS                       R16 R15 K21 ["Background"]
      149 CALL                             R12 3 1
      150 SETTABLEKS                       R12 R11 K16 ["SettingsAnchor"]
      152 GETUPVAL                         R12 4
      153 GETUPVAL                         R13 7
      154 GETTABLEKS                       R13 R13 K17 ["Content"]
      156 DUPTABLE                         R14 K49 [{["side"], ["align"], ["backgroundStyle"], ["hasArrow"] = False}]
      157 DUPTABLE                         R15 K52 [{"position", "offset"}]
      158 GETUPVAL                         R16 0
      159 GETTABLEKS                       R16 R16 K34 ["Enums"]
      161 GETTABLEKS                       R16 R16 K53 ["PopoverSide"]
      163 GETTABLEKS                       R16 R16 K54 ["Bottom"]
      165 SETTABLEKS                       R16 R15 K50 ["position"]
      167 GETTABLEKS                       R16 R1 K55 ["Gap"]
      169 GETTABLEKS                       R16 R16 K56 ["XSmall"]
      171 SETTABLEKS                       R16 R15 K51 ["offset"]
      173 SETTABLEKS                       R15 R14 K44 ["side"]
      175 GETUPVAL                         R15 0
      176 GETTABLEKS                       R15 R15 K34 ["Enums"]
      178 GETTABLEKS                       R15 R15 K57 ["PopoverAlign"]
      180 GETTABLEKS                       R15 R15 K58 ["Center"]
      182 SETTABLEKS                       R15 R14 K45 ["align"]
      184 GETTABLEKS                       R15 R1 K37 ["Color"]
      186 GETTABLEKS                       R15 R15 K59 ["Surface"]
      188 GETTABLEKS                       R15 R15 K60 ["Surface_300"]
      190 SETTABLEKS                       R15 R14 K46 ["backgroundStyle"]
      192 DUPTABLE                         R15 K61 [{"Text"}]
      193 GETUPVAL                         R16 4
      194 GETUPVAL                         R17 5
      195 DUPTABLE                         R18 K63 [{["tag"] = "auto-xy padding-xsmall text-caption-medium text-wrap text-align-x-center content-warning", ["Text"], ["LayoutOrder"]}]
      196 GETTABLEKS                       R19 R6 K64 ["VersionMismatchWarning"]
      198 SETTABLEKS                       R19 R18 K9 ["Text"]
      200 MOVE                             R19 R7
      201 CALL                             R19 0 1
      202 SETTABLEKS                       R19 R18 K10 ["LayoutOrder"]
      204 CALL                             R16 2 1
      205 SETTABLEKS                       R16 R15 K9 ["Text"]
      207 CALL                             R12 3 1
      208 SETTABLEKS                       R12 R11 K17 ["Content"]
      210 CALL                             R8 3 -1
      211 RETURN                           R8 -1

PROTO_31:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["Hooks"]
        3 GETTABLEKS                       R1 R1 K1 ["useTokens"]
        5 CALL                             R1 0 1
        6 GETUPVAL                         R2 1
        7 CALL                             R2 0 1
        8 MOVE                             R3 R2
        9 JUMPIFNOT                        R3 ; [+2]
       10 GETTABLEKS                       R3 R2 K2 ["acpSessionId"]
       12 JUMPIF                           R3 ; [+2]
       13 LOADNIL                          R4
       14 RETURN                           R4 1
       15 GETTABLEKS                       R4 R1 K3 ["Typography"]
       17 GETTABLEKS                       R4 R4 K4 ["CaptionSmall"]
       19 GETTABLEKS                       R5 R1 K5 ["Color"]
       21 GETTABLEKS                       R5 R5 K6 ["Content"]
       23 GETTABLEKS                       R5 R5 K7 ["Muted"]
       25 GETUPVAL                         R6 2
       26 LOADK                            R7 K8 ["TextBox"]
       27 NEWTABLE                         R8 16 0
       29 SETTABLEKS                       R3 R8 K9 ["Text"]
       31 LOADB                            R9 0
       32 SETTABLEKS                       R9 R8 K10 ["TextEditable"]
       34 LOADB                            R9 0
       35 SETTABLEKS                       R9 R8 K11 ["ClearTextOnFocus"]
       37 GETTABLEKS                       R9 R5 K12 ["Color3"]
       39 SETTABLEKS                       R9 R8 K13 ["TextColor3"]
       41 GETTABLEKS                       R9 R5 K14 ["Transparency"]
       43 SETTABLEKS                       R9 R8 K15 ["TextTransparency"]
       45 GETUPVAL                         R9 3
       46 GETTABLEKS                       R10 R4 K16 ["Font"]
       48 CALL                             R9 1 1
       49 SETTABLEKS                       R9 R8 K17 ["FontFace"]
       51 GETTABLEKS                       R9 R4 K18 ["FontSize"]
       53 SETTABLEKS                       R9 R8 K19 ["TextSize"]
       55 GETTABLEKS                       R9 R4 K20 ["LineHeight"]
       57 SETTABLEKS                       R9 R8 K20 ["LineHeight"]
       59 GETIMPORT                        R9 K24 [Enum.TextXAlignment.Left]
       61 SETTABLEKS                       R9 R8 K22 ["TextXAlignment"]
       63 GETIMPORT                        R9 K27 [Enum.TextTruncate.SplitWord]
       65 SETTABLEKS                       R9 R8 K25 ["TextTruncate"]
       67 GETIMPORT                        R9 K30 [UDim2.fromOffset]
       69 LOADN                            R10 0
       70 LOADN                            R11 0
       71 CALL                             R9 2 1
       72 SETTABLEKS                       R9 R8 K31 ["Size"]
       74 GETIMPORT                        R9 K34 [Enum.AutomaticSize.Y]
       76 SETTABLEKS                       R9 R8 K32 ["AutomaticSize"]
       78 LOADN                            R9 1
       79 SETTABLEKS                       R9 R8 K35 ["BackgroundTransparency"]
       81 LOADN                            R9 0
       82 SETTABLEKS                       R9 R8 K36 ["BorderSizePixel"]
       84 GETTABLEKS                       R9 R0 K37 ["LayoutOrder"]
       86 SETTABLEKS                       R9 R8 K37 ["LayoutOrder"]
       88 GETUPVAL                         R9 4
       89 GETTABLEKS                       R9 R9 K38 ["Tag"]
       91 LOADK                            R10 K39 ["data-testid=%*"]
       92 GETUPVAL                         R12 5
       93 GETTABLEKS                       R12 R12 K40 ["Header"]
       95 GETTABLEKS                       R12 R12 K41 ["AcpSessionIdTag"]
       97 NAMECALL                         R10 R10 K42 ["format"]
       99 CALL                             R10 2 1
      100 SETTABLE                         R10 R8 R9
      101 DUPTABLE                         R9 K44 [{"Flex"}]
      102 GETUPVAL                         R10 2
      103 LOADK                            R11 K45 ["UIFlexItem"]
      104 DUPTABLE                         R12 K47 [{"FlexMode"}]
      105 GETIMPORT                        R13 K50 [Enum.UIFlexMode.Fill]
      107 SETTABLEKS                       R13 R12 K46 ["FlexMode"]
      109 CALL                             R10 2 1
      110 SETTABLEKS                       R10 R9 K43 ["Flex"]
      112 CALL                             R6 3 -1
      113 RETURN                           R6 -1

PROTO_32:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["get"]
        3 CALL                             R0 0 1
        4 GETTABLEKS                       R0 R0 K1 ["hasInternalPermission"]
        6 CALL                             R0 0 1
        7 JUMPIFNOT                        R0 ; [+4]
        8 GETUPVAL                         R0 1
        9 GETTABLEKS                       R0 R0 K2 ["showInternalSettings"]
       11 RETURN                           R0 1
       12 LOADNIL                          R0
       13 RETURN                           R0 1

PROTO_33:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 GETUPVAL                         R2 1
        3 CALL                             R2 0 1
        4 GETTABLEKS                       R3 R2 K0 ["showIntegrations"]
        6 GETTABLEKS                       R4 R2 K1 ["showSkills"]
        8 GETUPVAL                         R5 2
        9 CALL                             R5 0 1
       10 MOVE                             R6 R5
       11 JUMPIFNOT                        R6 ; [+8]
       12 GETUPVAL                         R6 3
       13 GETTABLEKS                       R6 R6 K2 ["FFlagAssistantDisableVersionTag"]
       15 JUMPIFNOT                        R6 ; [+4]
       16 GETUPVAL                         R7 3
       17 GETTABLEKS                       R7 R7 K3 ["FFlagDebugLogAssistantUI"]
       19 NOT                              R6 R7
       20 GETUPVAL                         R8 4
       21 CALL                             R8 0 1
       22 JUMPIF                           R8 ; [+1]
       23 JUMPIFNOT                        R5 ; [+8]
       24 GETUPVAL                         R8 5
       25 CALL                             R8 0 1
       26 JUMPIFNOT                        R8 ; [+3]
       27 GETTABLEKS                       R7 R2 K4 ["showUsage"]
       29 JUMP                             ; [+4]
       30 LOADNIL                          R7
       31 JUMP                             ; [+2]
       32 GETTABLEKS                       R7 R2 K5 ["showApiKeys"]
       34 GETTABLEKS                       R8 R2 K4 ["showUsage"]
       36 GETUPVAL                         R9 6
       37 GETTABLEKS                       R9 R9 K6 ["useMemo"]
       39 NEWCLOSURE                       R10 P0
       40 CAPTURE                          UPVAL U7
       41 CAPTURE                          VAL R2
       42 NEWTABLE                         R11 0 0
       44 CALL                             R9 2 1
       45 GETUPVAL                         R10 8
       46 GETUPVAL                         R11 9
       47 DUPTABLE                         R12 K10 [{["tag"] = "row align-y-center gap-xsmall size-full-0 auto-y padding-small", ["LayoutOrder"]}]
       48 GETTABLEKS                       R13 R0 K9 ["LayoutOrder"]
       50 SETTABLEKS                       R13 R12 K9 ["LayoutOrder"]
       52 DUPTABLE                         R13 K17 [{"FillArea", "Version", "HarnessSplitTag", "Expand", "Settings", "DialogWidget"}]
       53 GETUPVAL                         R14 8
       54 GETUPVAL                         R15 9
       55 DUPTABLE                         R16 K19 [{["tag"] = "row align-x-left align-y-center fill gap-xsmall auto-y", ["LayoutOrder"]}]
       56 MOVE                             R17 R1
       57 CALL                             R17 0 1
       58 SETTABLEKS                       R17 R16 K9 ["LayoutOrder"]
       60 DUPTABLE                         R17 K22 [{"ToggleThreadsMenuButton", "AcpSessionIdTag"}]
       61 JUMPIFNOT                        R5 ; [+2]
       62 LOADNIL                          R18
       63 JUMP                             ; [+8]
       64 GETUPVAL                         R18 8
       65 GETUPVAL                         R19 10
       66 DUPTABLE                         R20 K23 [{"LayoutOrder"}]
       67 MOVE                             R21 R1
       68 CALL                             R21 0 1
       69 SETTABLEKS                       R21 R20 K9 ["LayoutOrder"]
       71 CALL                             R18 2 1
       72 SETTABLEKS                       R18 R17 K20 ["ToggleThreadsMenuButton"]
       74 GETUPVAL                         R19 3
       75 GETTABLEKS                       R19 R19 K3 ["FFlagDebugLogAssistantUI"]
       77 JUMPIFNOT                        R19 ; [+9]
       78 GETUPVAL                         R18 8
       79 GETUPVAL                         R19 11
       80 DUPTABLE                         R20 K23 [{"LayoutOrder"}]
       81 MOVE                             R21 R1
       82 CALL                             R21 0 1
       83 SETTABLEKS                       R21 R20 K9 ["LayoutOrder"]
       85 CALL                             R18 2 1
       86 JUMP                             ; [+1]
       87 LOADNIL                          R18
       88 SETTABLEKS                       R18 R17 K21 ["AcpSessionIdTag"]
       90 CALL                             R14 3 1
       91 SETTABLEKS                       R14 R13 K11 ["FillArea"]
       93 JUMPIFNOT                        R6 ; [+2]
       94 LOADNIL                          R14
       95 JUMP                             ; [+27]
       96 GETUPVAL                         R15 3
       97 GETTABLEKS                       R15 R15 K24 ["FFlagAssistantVersionMismatchWarning"]
       99 JUMPIFNOT                        R15 ; [+9]
      100 GETUPVAL                         R14 8
      101 GETUPVAL                         R15 12
      102 DUPTABLE                         R16 K23 [{"LayoutOrder"}]
      103 MOVE                             R17 R1
      104 CALL                             R17 0 1
      105 SETTABLEKS                       R17 R16 K9 ["LayoutOrder"]
      107 CALL                             R14 2 1
      108 JUMP                             ; [+14]
      109 GETUPVAL                         R14 8
      110 GETUPVAL                         R15 13
      111 DUPTABLE                         R16 K27 [{["tag"] = "auto-xy text-caption-small content-muted", ["Text"], ["LayoutOrder"]}]
      112 GETUPVAL                         R17 14
      113 GETTABLEKS                       R17 R17 K28 ["getVersion"]
      115 CALL                             R17 0 1
      116 SETTABLEKS                       R17 R16 K26 ["Text"]
      118 MOVE                             R17 R1
      119 CALL                             R17 0 1
      120 SETTABLEKS                       R17 R16 K9 ["LayoutOrder"]
      122 CALL                             R14 2 1
      123 SETTABLEKS                       R14 R13 K12 ["Version"]
      125 JUMPIFNOT                        R6 ; [+2]
      126 LOADNIL                          R14
      127 JUMP                             ; [+23]
      128 GETUPVAL                         R14 8
      129 GETUPVAL                         R15 13
      130 DUPTABLE                         R16 K30 [{["tag"] = "auto-xy text-caption-small content-muted", ["Text"], ["LayoutOrder"], ["testId"]}]
      131 GETUPVAL                         R18 4
      132 CALL                             R18 0 1
      133 JUMPIFNOT                        R18 ; [+2]
      134 LOADK                            R17 K31 ["R"]
      135 JUMP                             ; [+1]
      136 LOADK                            R17 K32 ["ACP"]
      137 SETTABLEKS                       R17 R16 K26 ["Text"]
      139 MOVE                             R17 R1
      140 CALL                             R17 0 1
      141 SETTABLEKS                       R17 R16 K9 ["LayoutOrder"]
      143 GETUPVAL                         R17 15
      144 GETTABLEKS                       R17 R17 K33 ["Header"]
      146 GETTABLEKS                       R17 R17 K13 ["HarnessSplitTag"]
      148 SETTABLEKS                       R17 R16 K29 ["testId"]
      150 CALL                             R14 2 1
      151 SETTABLEKS                       R14 R13 K13 ["HarnessSplitTag"]
      153 GETUPVAL                         R14 8
      154 GETUPVAL                         R15 16
      155 DUPTABLE                         R16 K23 [{"LayoutOrder"}]
      156 MOVE                             R17 R1
      157 CALL                             R17 0 1
      158 SETTABLEKS                       R17 R16 K9 ["LayoutOrder"]
      160 CALL                             R14 2 1
      161 SETTABLEKS                       R14 R13 K14 ["Expand"]
      163 GETUPVAL                         R14 8
      164 GETUPVAL                         R15 17
      165 DUPTABLE                         R16 K36 [{"LayoutOrder", "showIntegrations", "showSettings", "showInternalSettings", "showSkills", "showUsage"}]
      166 MOVE                             R17 R1
      167 CALL                             R17 0 1
      168 SETTABLEKS                       R17 R16 K9 ["LayoutOrder"]
      170 SETTABLEKS                       R3 R16 K0 ["showIntegrations"]
      172 SETTABLEKS                       R7 R16 K34 ["showSettings"]
      174 SETTABLEKS                       R9 R16 K35 ["showInternalSettings"]
      176 SETTABLEKS                       R4 R16 K1 ["showSkills"]
      178 SETTABLEKS                       R8 R16 K4 ["showUsage"]
      180 CALL                             R14 2 1
      181 SETTABLEKS                       R14 R13 K15 ["Settings"]
      183 GETTABLEKS                       R14 R2 K37 ["root"]
      185 SETTABLEKS                       R14 R13 K16 ["DialogWidget"]
      187 CALL                             R10 3 -1
      188 RETURN                           R10 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssistantUI"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Components"]
       11 GETTABLEKS                       R2 R2 K7 ["Contexts"]
       13 GETTABLEKS                       R2 R2 K8 ["CreditMeteringContext"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K5 [require]
       18 GETTABLEKS                       R3 R0 K9 ["Guest"]
       20 GETTABLEKS                       R3 R3 K10 ["Environment"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K5 [require]
       25 GETTABLEKS                       R4 R0 K11 ["Flags"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K5 [require]
       30 GETTABLEKS                       R5 R0 K12 ["Parent"]
       32 GETTABLEKS                       R5 R5 K13 ["Foundation"]
       34 CALL                             R4 1 1
       35 GETIMPORT                        R5 K5 [require]
       37 GETTABLEKS                       R6 R0 K6 ["Components"]
       39 GETTABLEKS                       R6 R6 K7 ["Contexts"]
       41 GETTABLEKS                       R6 R6 K14 ["LLMProviderSelectionContext"]
       43 CALL                             R5 1 1
       44 GETIMPORT                        R6 K5 [require]
       46 GETTABLEKS                       R7 R0 K12 ["Parent"]
       48 GETTABLEKS                       R7 R7 K15 ["React"]
       50 CALL                             R6 1 1
       51 GETIMPORT                        R7 K5 [require]
       53 GETTABLEKS                       R8 R0 K12 ["Parent"]
       55 GETTABLEKS                       R8 R8 K16 ["ReactUtils"]
       57 CALL                             R7 1 1
       58 GETIMPORT                        R8 K5 [require]
       60 GETTABLEKS                       R9 R0 K17 ["Util"]
       62 GETTABLEKS                       R9 R9 K18 ["TestIds"]
       64 CALL                             R8 1 1
       65 GETIMPORT                        R9 K5 [require]
       67 GETTABLEKS                       R10 R0 K6 ["Components"]
       69 GETTABLEKS                       R10 R10 K19 ["ThreadsWindow"]
       71 GETTABLEKS                       R10 R10 K20 ["ToggleThreadsMenuButton"]
       73 CALL                             R9 1 1
       74 GETIMPORT                        R10 K5 [require]
       76 GETTABLEKS                       R11 R0 K21 ["Resources"]
       78 GETTABLEKS                       R11 R11 K22 ["Localization"]
       80 GETTABLEKS                       R11 R11 K23 ["Translator"]
       82 CALL                             R10 1 1
       83 GETIMPORT                        R11 K5 [require]
       85 GETTABLEKS                       R12 R0 K24 ["Types"]
       87 CALL                             R11 1 1
       88 GETIMPORT                        R12 K5 [require]
       90 GETTABLEKS                       R13 R0 K6 ["Components"]
       92 GETTABLEKS                       R13 R13 K25 ["DailyUsage"]
       94 GETTABLEKS                       R13 R13 K26 ["UsageFormat"]
       96 CALL                             R12 1 1
       97 GETIMPORT                        R13 K5 [require]
       99 GETTABLEKS                       R14 R0 K17 ["Util"]
      101 GETTABLEKS                       R14 R14 K27 ["VersionResolver"]
      103 CALL                             R13 1 1
      104 GETIMPORT                        R14 K5 [require]
      106 GETTABLEKS                       R15 R0 K28 ["Hooks"]
      108 GETTABLEKS                       R15 R15 K29 ["useCloseOnWidgetHidden"]
      110 CALL                             R14 1 1
      111 GETIMPORT                        R15 K5 [require]
      113 GETTABLEKS                       R16 R0 K28 ["Hooks"]
      115 GETTABLEKS                       R16 R16 K30 ["useCurrentThread"]
      117 CALL                             R15 1 1
      118 GETIMPORT                        R16 K5 [require]
      120 GETTABLEKS                       R17 R0 K28 ["Hooks"]
      122 GETTABLEKS                       R17 R17 K31 ["useEditContent"]
      124 CALL                             R16 1 1
      125 GETIMPORT                        R17 K5 [require]
      127 GETTABLEKS                       R18 R0 K28 ["Hooks"]
      129 GETTABLEKS                       R18 R18 K32 ["useGetThread"]
      131 CALL                             R17 1 1
      132 GETIMPORT                        R18 K5 [require]
      134 GETTABLEKS                       R19 R0 K28 ["Hooks"]
      136 GETTABLEKS                       R19 R19 K33 ["useSettingsDialog"]
      138 CALL                             R18 1 1
      139 GETTABLEKS                       R19 R4 K34 ["Button"]
      141 GETTABLEKS                       R20 R4 K35 ["Divider"]
      143 GETTABLEKS                       R21 R4 K36 ["Icon"]
      145 GETTABLEKS                       R22 R4 K37 ["IconButton"]
      147 GETTABLEKS                       R23 R4 K38 ["Image"]
      149 GETTABLEKS                       R24 R4 K39 ["Menu"]
      151 GETTABLEKS                       R25 R4 K40 ["Popover"]
      153 GETTABLEKS                       R26 R4 K41 ["Text"]
      155 GETTABLEKS                       R27 R4 K42 ["View"]
      157 GETTABLEKS                       R28 R4 K43 ["Utility"]
      159 GETTABLEKS                       R28 R28 K44 ["normalizeFontFace"]
      161 GETTABLEKS                       R29 R7 K45 ["createNextOrder"]
      163 GETTABLEKS                       R30 R6 K46 ["createElement"]
      165 GETIMPORT                        R31 K5 [require]
      167 GETTABLEKS                       R32 R0 K47 ["FlagUtils"]
      169 GETTABLEKS                       R32 R32 K48 ["getIsAssistantBuildParityUX"]
      171 CALL                             R31 1 1
      172 GETTABLEKS                       R31 R31 K49 ["get"]
      174 GETIMPORT                        R32 K5 [require]
      176 GETTABLEKS                       R33 R0 K47 ["FlagUtils"]
      178 GETTABLEKS                       R33 R33 K50 ["getIsAssistantUseRemoteService"]
      180 CALL                             R32 1 1
      181 GETTABLEKS                       R32 R32 K49 ["get"]
      183 GETIMPORT                        R33 K5 [require]
      185 GETTABLEKS                       R34 R0 K47 ["FlagUtils"]
      187 GETTABLEKS                       R34 R34 K51 ["getIsCreditMeteringEnabled"]
      189 CALL                             R33 1 1
      190 GETTABLEKS                       R34 R11 K52 ["DEFAULT_STUDIO_MODEL"]
      192 DUPCLOSURE                       R35 K53 [PROTO_0]
      193 CAPTURE                          VAL R3
      194 DUPTABLE                         R36 K58 [{["Dark"] = "rbxasset://studio_svg_textures/Shared/Navigation/Dark/Large/ExpandAll.png", ["Light"] = "rbxasset://studio_svg_textures/Shared/Navigation/Light/Large/ExpandAll.png"}]
      195 DUPCLOSURE                       R37 K59 [PROTO_4]
      196 CAPTURE                          VAL R16
      197 CAPTURE                          VAL R17
      198 CAPTURE                          VAL R4
      199 CAPTURE                          VAL R6
      200 CAPTURE                          VAL R30
      201 CAPTURE                          VAL R27
      202 CAPTURE                          VAL R23
      203 CAPTURE                          VAL R36
      204 DUPCLOSURE                       R38 K60 [PROTO_24]
      205 CAPTURE                          VAL R4
      206 CAPTURE                          VAL R3
      207 CAPTURE                          VAL R6
      208 CAPTURE                          VAL R14
      209 CAPTURE                          VAL R5
      210 CAPTURE                          VAL R34
      211 CAPTURE                          VAL R10
      212 CAPTURE                          VAL R1
      213 CAPTURE                          VAL R33
      214 CAPTURE                          VAL R12
      215 CAPTURE                          VAL R29
      216 CAPTURE                          VAL R30
      217 CAPTURE                          VAL R27
      218 CAPTURE                          VAL R26
      219 CAPTURE                          VAL R19
      220 CAPTURE                          VAL R20
      221 CAPTURE                          VAL R24
      222 CAPTURE                          VAL R8
      223 CAPTURE                          VAL R22
      224 CAPTURE                          VAL R25
      225 DUPCLOSURE                       R39 K61 [PROTO_30]
      226 CAPTURE                          VAL R4
      227 CAPTURE                          VAL R6
      228 CAPTURE                          VAL R13
      229 CAPTURE                          VAL R10
      230 CAPTURE                          VAL R30
      231 CAPTURE                          VAL R26
      232 CAPTURE                          VAL R29
      233 CAPTURE                          VAL R25
      234 CAPTURE                          VAL R27
      235 CAPTURE                          VAL R21
      236 CAPTURE                          VAL R8
      237 DUPCLOSURE                       R40 K62 [PROTO_31]
      238 CAPTURE                          VAL R4
      239 CAPTURE                          VAL R15
      240 CAPTURE                          VAL R30
      241 CAPTURE                          VAL R28
      242 CAPTURE                          VAL R6
      243 CAPTURE                          VAL R8
      244 DUPCLOSURE                       R41 K63 [PROTO_33]
      245 CAPTURE                          VAL R29
      246 CAPTURE                          VAL R18
      247 CAPTURE                          VAL R31
      248 CAPTURE                          VAL R3
      249 CAPTURE                          VAL R32
      250 CAPTURE                          VAL R33
      251 CAPTURE                          VAL R6
      252 CAPTURE                          VAL R2
      253 CAPTURE                          VAL R30
      254 CAPTURE                          VAL R27
      255 CAPTURE                          VAL R9
      256 CAPTURE                          VAL R40
      257 CAPTURE                          VAL R39
      258 CAPTURE                          VAL R26
      259 CAPTURE                          VAL R13
      260 CAPTURE                          VAL R8
      261 CAPTURE                          VAL R37
      262 CAPTURE                          VAL R38
      263 RETURN                           R41 1
