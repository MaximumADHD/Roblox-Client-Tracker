PROTO_0:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+3]
        2 GETUPVAL                         R0 0
        3 LOADK                            R1 K0 ["settings dialog activity"]
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+3]
        2 GETUPVAL                         R0 0
        3 LOADK                            R1 K0 ["settings dialog interaction"]
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 1
        2 JUMPIFNOT                        R0 ; [+5]
        3 GETUPVAL                         R0 1
        4 JUMPIFNOT                        R0 ; [+3]
        5 GETUPVAL                         R0 1
        6 LOADK                            R1 K0 ["settings dialog closed"]
        7 CALL                             R0 1 0
        8 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["current"]
        3 JUMPIFNOT                        R0 ; [+4]
        4 GETUPVAL                         R0 0
        5 GETTABLEKS                       R0 R0 K0 ["current"]
        7 CALL                             R0 0 0
        8 RETURN                           R0 0

PROTO_4:
        0 DUPTABLE                         R0 K1 [{"AssistantSettings"}]
        1 GETUPVAL                         R1 0
        2 LOADK                            R3 K2 ["SettingsDialog"]
        3 LOADK                            R4 K3 ["Title"]
        4 NAMECALL                         R1 R1 K4 ["getText"]
        6 CALL                             R1 3 1
        7 SETTABLEKS                       R1 R0 K0 ["AssistantSettings"]
        9 RETURN                           R0 1

PROTO_5:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 DUPTABLE                         R2 K2 [{"initialTab", "onClose"}]
        3 GETUPVAL                         R3 2
        4 SETTABLEKS                       R3 R2 K0 ["initialTab"]
        6 GETUPVAL                         R3 3
        7 SETTABLEKS                       R3 R2 K1 ["onClose"]
        9 CALL                             R0 2 -1
       10 RETURN                           R0 -1

PROTO_6:
        0 GETUPVAL                         R0 0
        1 LOADK                            R1 K0 ["integrations"]
        2 CALL                             R0 1 0
        3 GETUPVAL                         R0 1
        4 GETTABLEKS                       R0 R0 K1 ["show"]
        6 CALL                             R0 0 0
        7 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 1
        2 JUMPIF                           R0 ; [+3]
        3 GETUPVAL                         R0 1
        4 CALL                             R0 0 1
        5 JUMPIFNOT                        R0 ; [+11]
        6 GETUPVAL                         R0 2
        7 CALL                             R0 0 1
        8 JUMPIFNOT                        R0 ; [+4]
        9 GETUPVAL                         R0 3
       10 LOADK                            R1 K0 ["usage"]
       11 CALL                             R0 1 0
       12 JUMP                             ; [+7]
       13 GETUPVAL                         R0 3
       14 LOADK                            R1 K1 ["integrations"]
       15 CALL                             R0 1 0
       16 JUMP                             ; [+3]
       17 GETUPVAL                         R0 3
       18 LOADK                            R1 K2 ["apiKeys"]
       19 CALL                             R0 1 0
       20 GETUPVAL                         R0 4
       21 GETTABLEKS                       R0 R0 K3 ["show"]
       23 CALL                             R0 0 0
       24 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R0 0
        1 LOADK                            R1 K0 ["internal"]
        2 CALL                             R0 1 0
        3 GETUPVAL                         R0 1
        4 GETTABLEKS                       R0 R0 K1 ["show"]
        6 CALL                             R0 0 0
        7 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R0 0
        1 LOADK                            R1 K0 ["permissions"]
        2 CALL                             R0 1 0
        3 GETUPVAL                         R0 1
        4 GETTABLEKS                       R0 R0 K1 ["show"]
        6 CALL                             R0 0 0
        7 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R0 0
        1 LOADK                            R1 K0 ["skills"]
        2 CALL                             R0 1 0
        3 GETUPVAL                         R0 1
        4 GETTABLEKS                       R0 R0 K1 ["show"]
        6 CALL                             R0 0 0
        7 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 1
        2 JUMPIF                           R0 ; [+1]
        3 RETURN                           R0 0
        4 GETUPVAL                         R0 1
        5 LOADK                            R1 K0 ["usage"]
        6 CALL                             R0 1 0
        7 GETUPVAL                         R0 2
        8 GETTABLEKS                       R0 R0 K1 ["show"]
       10 CALL                             R0 0 0
       11 RETURN                           R0 0

PROTO_12:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 1
        2 GETUPVAL                         R1 1
        3 GETTABLEKS                       R1 R1 K0 ["useContext"]
        5 GETUPVAL                         R2 2
        6 GETTABLEKS                       R2 R2 K1 ["Context"]
        8 CALL                             R1 1 1
        9 GETTABLEKS                       R2 R1 K2 ["notifyPanelActivity"]
       11 GETUPVAL                         R3 1
       12 GETTABLEKS                       R3 R3 K3 ["useCallback"]
       14 NEWCLOSURE                       R4 P0
       15 CAPTURE                          VAL R2
       16 NEWTABLE                         R5 0 1
       18 MOVE                             R6 R2
       19 SETLIST                          R5 R6 1 [1]
       21 CALL                             R3 2 1
       22 GETUPVAL                         R4 1
       23 GETTABLEKS                       R4 R4 K3 ["useCallback"]
       25 NEWCLOSURE                       R5 P1
       26 CAPTURE                          VAL R2
       27 NEWTABLE                         R6 0 1
       29 MOVE                             R7 R2
       30 SETLIST                          R6 R7 1 [1]
       32 CALL                             R4 2 1
       33 GETUPVAL                         R5 1
       34 GETTABLEKS                       R5 R5 K3 ["useCallback"]
       36 NEWCLOSURE                       R6 P2
       37 CAPTURE                          UPVAL U3
       38 CAPTURE                          VAL R2
       39 NEWTABLE                         R7 0 1
       41 MOVE                             R8 R2
       42 SETLIST                          R7 R8 1 [1]
       44 CALL                             R5 2 1
       45 GETUPVAL                         R6 1
       46 GETTABLEKS                       R6 R6 K4 ["useState"]
       48 LOADK                            R7 K5 ["integrations"]
       49 CALL                             R6 1 2
       50 GETUPVAL                         R8 1
       51 GETTABLEKS                       R8 R8 K6 ["useRef"]
       53 LOADNIL                          R9
       54 CALL                             R8 1 1
       55 GETUPVAL                         R9 1
       56 GETTABLEKS                       R9 R9 K3 ["useCallback"]
       58 NEWCLOSURE                       R10 P3
       59 CAPTURE                          VAL R8
       60 NEWTABLE                         R11 0 0
       62 CALL                             R9 2 1
       63 GETUPVAL                         R10 1
       64 GETTABLEKS                       R10 R10 K7 ["useMemo"]
       66 DUPCLOSURE                       R11 K8 [PROTO_4]
       67 CAPTURE                          UPVAL U4
       68 NEWTABLE                         R12 0 1
       70 GETUPVAL                         R13 4
       71 GETTABLEKS                       R13 R13 K9 ["locale"]
       73 SETLIST                          R12 R13 1 [1]
       75 CALL                             R10 2 1
       76 GETUPVAL                         R11 1
       77 GETTABLEKS                       R11 R11 K7 ["useMemo"]
       79 NEWCLOSURE                       R12 P5
       80 CAPTURE                          UPVAL U5
       81 CAPTURE                          UPVAL U6
       82 CAPTURE                          VAL R6
       83 CAPTURE                          VAL R9
       84 NEWTABLE                         R13 0 2
       86 MOVE                             R14 R6
       87 MOVE                             R15 R9
       88 SETLIST                          R13 R14 2 [1]
       90 CALL                             R11 2 1
       91 MOVE                             R12 R0
       92 DUPTABLE                         R13 K18 [{["Contents"], ["Size"], ["Title"], ["Modal"] = True, ["onHide"], ["onWidgetActivity"], ["onWidgetInteraction"]}]
       93 SETTABLEKS                       R11 R13 K10 ["Contents"]
       95 GETUPVAL                         R14 7
       96 SETTABLEKS                       R14 R13 K11 ["Size"]
       98 GETTABLEKS                       R14 R10 K19 ["AssistantSettings"]
      100 SETTABLEKS                       R14 R13 K12 ["Title"]
      102 GETUPVAL                         R15 3
      103 CALL                             R15 0 1
      104 JUMPIFNOT                        R15 ; [+2]
      105 MOVE                             R14 R5
      106 JUMP                             ; [+1]
      107 LOADNIL                          R14
      108 SETTABLEKS                       R14 R13 K15 ["onHide"]
      110 GETUPVAL                         R15 3
      111 CALL                             R15 0 1
      112 JUMPIFNOT                        R15 ; [+2]
      113 MOVE                             R14 R3
      114 JUMP                             ; [+1]
      115 LOADNIL                          R14
      116 SETTABLEKS                       R14 R13 K16 ["onWidgetActivity"]
      118 GETUPVAL                         R15 3
      119 CALL                             R15 0 1
      120 JUMPIFNOT                        R15 ; [+2]
      121 MOVE                             R14 R4
      122 JUMP                             ; [+1]
      123 LOADNIL                          R14
      124 SETTABLEKS                       R14 R13 K17 ["onWidgetInteraction"]
      126 CALL                             R12 1 1
      127 GETTABLEKS                       R13 R12 K20 ["hide"]
      129 SETTABLEKS                       R13 R8 K21 ["current"]
      131 GETUPVAL                         R13 1
      132 GETTABLEKS                       R13 R13 K3 ["useCallback"]
      134 NEWCLOSURE                       R14 P6
      135 CAPTURE                          VAL R7
      136 CAPTURE                          VAL R12
      137 NEWTABLE                         R15 0 1
      139 GETTABLEKS                       R16 R12 K22 ["show"]
      141 SETLIST                          R15 R16 1 [1]
      143 CALL                             R13 2 1
      144 GETUPVAL                         R14 1
      145 GETTABLEKS                       R14 R14 K3 ["useCallback"]
      147 NEWCLOSURE                       R15 P7
      148 CAPTURE                          UPVAL U8
      149 CAPTURE                          UPVAL U9
      150 CAPTURE                          UPVAL U3
      151 CAPTURE                          VAL R7
      152 CAPTURE                          VAL R12
      153 NEWTABLE                         R16 0 1
      155 GETTABLEKS                       R17 R12 K22 ["show"]
      157 SETLIST                          R16 R17 1 [1]
      159 CALL                             R14 2 1
      160 GETUPVAL                         R15 1
      161 GETTABLEKS                       R15 R15 K3 ["useCallback"]
      163 NEWCLOSURE                       R16 P8
      164 CAPTURE                          VAL R7
      165 CAPTURE                          VAL R12
      166 NEWTABLE                         R17 0 1
      168 GETTABLEKS                       R18 R12 K22 ["show"]
      170 SETLIST                          R17 R18 1 [1]
      172 CALL                             R15 2 1
      173 GETUPVAL                         R16 1
      174 GETTABLEKS                       R16 R16 K3 ["useCallback"]
      176 NEWCLOSURE                       R17 P9
      177 CAPTURE                          VAL R7
      178 CAPTURE                          VAL R12
      179 NEWTABLE                         R18 0 1
      181 GETTABLEKS                       R19 R12 K22 ["show"]
      183 SETLIST                          R18 R19 1 [1]
      185 CALL                             R16 2 1
      186 GETUPVAL                         R17 1
      187 GETTABLEKS                       R17 R17 K3 ["useCallback"]
      189 NEWCLOSURE                       R18 P10
      190 CAPTURE                          VAL R7
      191 CAPTURE                          VAL R12
      192 NEWTABLE                         R19 0 1
      194 GETTABLEKS                       R20 R12 K22 ["show"]
      196 SETLIST                          R19 R20 1 [1]
      198 CALL                             R17 2 1
      199 GETUPVAL                         R18 1
      200 GETTABLEKS                       R18 R18 K3 ["useCallback"]
      202 NEWCLOSURE                       R19 P11
      203 CAPTURE                          UPVAL U3
      204 CAPTURE                          VAL R7
      205 CAPTURE                          VAL R12
      206 NEWTABLE                         R20 0 1
      208 GETTABLEKS                       R21 R12 K22 ["show"]
      210 SETLIST                          R20 R21 1 [1]
      212 CALL                             R18 2 1
      213 DUPTABLE                         R19 K30 [{"showIntegrations", "showApiKeys", "showInternalSettings", "showExecutionPermissions", "showSkills", "showUsage", "hide", "root"}]
      214 SETTABLEKS                       R13 R19 K23 ["showIntegrations"]
      216 SETTABLEKS                       R14 R19 K24 ["showApiKeys"]
      218 SETTABLEKS                       R15 R19 K25 ["showInternalSettings"]
      220 SETTABLEKS                       R16 R19 K26 ["showExecutionPermissions"]
      222 SETTABLEKS                       R17 R19 K27 ["showSkills"]
      224 SETTABLEKS                       R18 R19 K28 ["showUsage"]
      226 GETTABLEKS                       R20 R12 K20 ["hide"]
      228 SETTABLEKS                       R20 R19 K20 ["hide"]
      230 GETTABLEKS                       R20 R12 K29 ["root"]
      232 SETTABLEKS                       R20 R19 K29 ["root"]
      234 RETURN                           R19 1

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
       18 GETTABLEKS                       R3 R0 K6 ["Components"]
       20 GETTABLEKS                       R3 R3 K9 ["IntegrationManagement"]
       22 GETTABLEKS                       R3 R3 K10 ["IntegrationMenu"]
       24 CALL                             R2 1 1
       25 GETIMPORT                        R3 K5 [require]
       27 GETTABLEKS                       R4 R0 K11 ["Parent"]
       29 GETTABLEKS                       R4 R4 K12 ["React"]
       31 CALL                             R3 1 1
       32 GETIMPORT                        R4 K5 [require]
       34 GETTABLEKS                       R5 R0 K13 ["Resources"]
       36 GETTABLEKS                       R5 R5 K14 ["Localization"]
       38 GETTABLEKS                       R5 R5 K15 ["Translator"]
       40 CALL                             R4 1 1
       41 GETIMPORT                        R5 K5 [require]
       43 GETTABLEKS                       R6 R0 K16 ["FlagUtils"]
       45 GETTABLEKS                       R6 R6 K17 ["getIsAssistantBuildParityUX"]
       47 CALL                             R5 1 1
       48 GETTABLEKS                       R5 R5 K18 ["get"]
       50 GETIMPORT                        R6 K5 [require]
       52 GETTABLEKS                       R7 R0 K16 ["FlagUtils"]
       54 GETTABLEKS                       R7 R7 K19 ["getIsAssistantUseRemoteService"]
       56 CALL                             R6 1 1
       57 GETTABLEKS                       R6 R6 K18 ["get"]
       59 GETIMPORT                        R7 K5 [require]
       61 GETTABLEKS                       R8 R0 K16 ["FlagUtils"]
       63 GETTABLEKS                       R8 R8 K20 ["getIsCreditMeteringEnabled"]
       65 CALL                             R7 1 1
       66 GETIMPORT                        R8 K5 [require]
       68 GETTABLEKS                       R9 R0 K21 ["Hooks"]
       70 GETTABLEKS                       R9 R9 K22 ["useGetDialogWidget"]
       72 CALL                             R8 1 1
       73 GETTABLEKS                       R9 R3 K23 ["createElement"]
       75 GETIMPORT                        R10 K26 [Vector2.new]
       77 LOADN                            R11 720
       78 LOADN                            R12 480
       79 CALL                             R10 2 1
       80 DUPCLOSURE                       R11 K27 [PROTO_12]
       81 CAPTURE                          VAL R8
       82 CAPTURE                          VAL R3
       83 CAPTURE                          VAL R1
       84 CAPTURE                          VAL R7
       85 CAPTURE                          VAL R4
       86 CAPTURE                          VAL R9
       87 CAPTURE                          VAL R2
       88 CAPTURE                          VAL R10
       89 CAPTURE                          VAL R6
       90 CAPTURE                          VAL R5
       91 RETURN                           R11 1
