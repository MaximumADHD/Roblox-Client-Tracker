PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETUPVAL                         R2 2
        3 CALL                             R0 2 -1
        4 RETURN                           R0 -1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETUPVAL                         R2 2
        3 GETTABLEKS                       R2 R2 K0 ["UniverseId"]
        5 CALL                             R1 1 1
        6 GETUPVAL                         R2 3
        7 LOADK                            R3 K1 ["Communication"]
        8 DUPTABLE                         R4 K5 [{"audio", "video", "chatGroupApi"}]
        9 DUPTABLE                         R5 K7 [{"enabled"}]
       10 GETUPVAL                         R6 4
       11 GETTABLEKS                       R6 R6 K8 ["getAvatarChatAudioEnabledKeyName"]
       13 CALL                             R6 0 1
       14 SETTABLEKS                       R6 R5 K6 ["enabled"]
       16 SETTABLEKS                       R5 R4 K2 ["audio"]
       18 DUPTABLE                         R5 K7 [{"enabled"}]
       19 GETUPVAL                         R6 4
       20 GETTABLEKS                       R6 R6 K9 ["getAvatarChatVideoEnabledKeyName"]
       22 CALL                             R6 0 1
       23 SETTABLEKS                       R6 R5 K6 ["enabled"]
       25 SETTABLEKS                       R5 R4 K3 ["video"]
       27 DUPTABLE                         R5 K7 [{"enabled"}]
       28 GETUPVAL                         R6 4
       29 GETTABLEKS                       R6 R6 K10 ["getChatGroupApiEnabledKeyName"]
       31 CALL                             R6 0 1
       32 SETTABLEKS                       R6 R5 K6 ["enabled"]
       34 SETTABLEKS                       R5 R4 K4 ["chatGroupApi"]
       36 CALL                             R0 4 -1
       37 RETURN                           R0 -1

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["set"]
        3 LOADK                            R2 K1 ["Communication"]
        4 MOVE                             R3 R0
        5 CALL                             R1 2 0
        6 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R1 0
        1 MOVE                             R3 R0
        2 NAMECALL                         R1 R1 K0 ["OpenBrowserWindow"]
        4 CALL                             R1 2 0
        5 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useContext"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["Context"]
        6 CALL                             R1 1 1
        7 GETUPVAL                         R2 0
        8 GETTABLEKS                       R2 R2 K2 ["useMemo"]
       10 NEWCLOSURE                       R3 P0
       11 CAPTURE                          UPVAL U2
       12 CAPTURE                          VAL R1
       13 CAPTURE                          UPVAL U3
       14 NEWTABLE                         R4 0 1
       16 MOVE                             R5 R1
       17 SETLIST                          R4 R5 1 [1]
       19 CALL                             R2 2 1
       20 GETUPVAL                         R3 0
       21 GETTABLEKS                       R3 R3 K2 ["useMemo"]
       23 NEWCLOSURE                       R4 P1
       24 CAPTURE                          UPVAL U4
       25 CAPTURE                          UPVAL U5
       26 CAPTURE                          VAL R0
       27 CAPTURE                          UPVAL U6
       28 CAPTURE                          UPVAL U7
       29 NEWTABLE                         R5 0 1
       31 GETTABLEKS                       R6 R0 K3 ["UniverseId"]
       33 SETLIST                          R5 R6 1 [1]
       35 CALL                             R3 2 1
       36 GETUPVAL                         R4 0
       37 GETTABLEKS                       R4 R4 K4 ["createElement"]
       39 GETUPVAL                         R5 8
       40 DUPTABLE                         R6 K12 [{"key", "labels", "fetchPage", "savePage", "translate", "onDirtyChange", "openLink"}]
       41 GETTABLEKS                       R8 R0 K3 ["UniverseId"]
       43 FASTCALL1                        TOSTRING R8 ; [+2]
       44 GETIMPORT                        R7 K14 [tostring]
       46 CALL                             R7 1 1
       47 SETTABLEKS                       R7 R6 K5 ["key"]
       49 GETUPVAL                         R7 9
       50 SETTABLEKS                       R7 R6 K6 ["labels"]
       52 GETTABLEKS                       R7 R3 K15 ["fetch"]
       54 SETTABLEKS                       R7 R6 K7 ["fetchPage"]
       56 GETTABLEKS                       R7 R3 K16 ["save"]
       58 SETTABLEKS                       R7 R6 K8 ["savePage"]
       60 SETTABLEKS                       R2 R6 K9 ["translate"]
       62 DUPCLOSURE                       R7 K17 [PROTO_2]
       63 CAPTURE                          UPVAL U10
       64 SETTABLEKS                       R7 R6 K10 ["onDirtyChange"]
       66 DUPCLOSURE                       R7 K18 [PROTO_3]
       67 CAPTURE                          UPVAL U11
       68 SETTABLEKS                       R7 R6 K11 ["openLink"]
       70 CALL                             R4 2 -1
       71 RETURN                           R4 -1

PROTO_5:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["createElement"]
        3 GETUPVAL                         R2 1
        4 DUPTABLE                         R3 K2 [{"localization"}]
        5 GETUPVAL                         R4 2
        6 SETTABLEKS                       R4 R3 K1 ["localization"]
        8 DUPTABLE                         R4 K4 [{"Content"}]
        9 GETUPVAL                         R5 0
       10 GETTABLEKS                       R5 R5 K0 ["createElement"]
       12 GETUPVAL                         R6 3
       13 DUPTABLE                         R7 K6 [{"UniverseId"}]
       14 GETTABLEKS                       R8 R0 K7 ["props"]
       16 GETTABLEKS                       R8 R8 K5 ["UniverseId"]
       18 SETTABLEKS                       R8 R7 K5 ["UniverseId"]
       20 CALL                             R5 2 1
       21 SETTABLEKS                       R5 R4 K3 ["Content"]
       23 CALL                             R1 3 -1
       24 RETURN                           R1 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETTABLEKS                       R1 R0 K3 ["Packages"]
       11 GETIMPORT                        R2 K5 [require]
       13 GETTABLEKS                       R3 R1 K6 ["React"]
       15 CALL                             R2 1 1
       16 GETIMPORT                        R3 K5 [require]
       18 GETTABLEKS                       R4 R0 K7 ["Src"]
       20 GETTABLEKS                       R4 R4 K8 ["Sdui"]
       22 GETTABLEKS                       R4 R4 K9 ["Communication"]
       24 GETTABLEKS                       R4 R4 K10 ["createTranslator"]
       26 CALL                             R3 1 1
       27 GETIMPORT                        R4 K5 [require]
       29 GETTABLEKS                       R5 R1 K11 ["StudioFoundation"]
       31 CALL                             R4 1 1
       32 GETIMPORT                        R5 K5 [require]
       34 GETTABLEKS                       R6 R1 K12 ["CommunicationSettings"]
       36 CALL                             R5 1 1
       37 GETTABLEKS                       R5 R5 K13 ["data"]
       39 GETTABLEKS                       R5 R5 K14 ["labels"]
       41 GETTABLEKS                       R5 R5 K15 ["COMMUNICATION_SETTINGS_LABELS"]
       43 GETIMPORT                        R6 K5 [require]
       45 GETTABLEKS                       R7 R0 K7 ["Src"]
       47 GETTABLEKS                       R7 R7 K8 ["Sdui"]
       49 GETTABLEKS                       R7 R7 K16 ["SduiPageProvider"]
       51 CALL                             R6 1 1
       52 GETIMPORT                        R7 K5 [require]
       54 GETTABLEKS                       R8 R0 K7 ["Src"]
       56 GETTABLEKS                       R8 R8 K8 ["Sdui"]
       58 GETTABLEKS                       R8 R8 K17 ["ThemedSduiPage"]
       60 CALL                             R7 1 1
       61 GETIMPORT                        R8 K5 [require]
       63 GETTABLEKS                       R9 R0 K7 ["Src"]
       65 GETTABLEKS                       R9 R9 K8 ["Sdui"]
       67 GETTABLEKS                       R9 R9 K18 ["createCommunicationSettingsClient"]
       69 CALL                             R8 1 1
       70 GETIMPORT                        R9 K5 [require]
       72 GETTABLEKS                       R10 R0 K7 ["Src"]
       74 GETTABLEKS                       R10 R10 K8 ["Sdui"]
       76 GETTABLEKS                       R10 R10 K19 ["withSettingsAnalytics"]
       78 CALL                             R9 1 1
       79 GETIMPORT                        R10 K5 [require]
       81 GETTABLEKS                       R11 R0 K7 ["Src"]
       83 GETTABLEKS                       R11 R11 K20 ["Util"]
       85 GETTABLEKS                       R11 R11 K21 ["Analytics"]
       87 CALL                             R10 1 1
       88 GETIMPORT                        R11 K5 [require]
       90 GETTABLEKS                       R12 R0 K7 ["Src"]
       92 GETTABLEKS                       R12 R12 K20 ["Util"]
       94 GETTABLEKS                       R12 R12 K22 ["KeyProvider"]
       96 CALL                             R11 1 1
       97 GETIMPORT                        R12 K5 [require]
       99 GETIMPORT                        R13 K1 [script]
      101 GETTABLEKS                       R13 R13 K2 ["Parent"]
      103 GETTABLEKS                       R13 R13 K23 ["links"]
      105 CALL                             R12 1 1
      106 GETIMPORT                        R13 K5 [require]
      108 GETTABLEKS                       R14 R0 K7 ["Src"]
      110 GETTABLEKS                       R14 R14 K8 ["Sdui"]
      112 GETTABLEKS                       R14 R14 K24 ["SduiDirtyRegistry"]
      114 CALL                             R13 1 1
      115 GETIMPORT                        R14 K26 [game]
      117 LOADK                            R16 K27 ["BrowserService"]
      118 NAMECALL                         R14 R14 K28 ["GetService"]
      120 CALL                             R14 2 1
      121 GETTABLEKS                       R15 R4 K29 ["Contexts"]
      123 GETTABLEKS                       R15 R15 K30 ["Localization"]
      125 GETTABLEKS                       R16 R15 K30 ["Localization"]
      127 GETTABLEKS                       R16 R16 K31 ["new"]
      129 DUPTABLE                         R17 K38 [{["stringResourceTable"], ["translationResourceTable"], ["namespace"] = "Studio", ["pluginName"] = "GameSettings"}]
      130 GETTABLEKS                       R18 R0 K7 ["Src"]
      132 GETTABLEKS                       R18 R18 K39 ["Resources"]
      134 GETTABLEKS                       R18 R18 K40 ["SourceStrings"]
      136 SETTABLEKS                       R18 R17 K32 ["stringResourceTable"]
      138 GETTABLEKS                       R18 R0 K7 ["Src"]
      140 GETTABLEKS                       R18 R18 K39 ["Resources"]
      142 GETTABLEKS                       R18 R18 K41 ["LocalizedStrings"]
      144 SETTABLEKS                       R18 R17 K33 ["translationResourceTable"]
      146 CALL                             R16 1 1
      147 DUPCLOSURE                       R17 K42 [PROTO_4]
      148 CAPTURE                          VAL R2
      149 CAPTURE                          VAL R15
      150 CAPTURE                          VAL R3
      151 CAPTURE                          VAL R12
      152 CAPTURE                          VAL R9
      153 CAPTURE                          VAL R8
      154 CAPTURE                          VAL R10
      155 CAPTURE                          VAL R11
      156 CAPTURE                          VAL R7
      157 CAPTURE                          VAL R5
      158 CAPTURE                          VAL R13
      159 CAPTURE                          VAL R14
      160 GETTABLEKS                       R18 R2 K43 ["PureComponent"]
      162 LOADK                            R20 K44 ["CommunicationSdui"]
      163 NAMECALL                         R18 R18 K45 ["extend"]
      165 CALL                             R18 2 1
      166 DUPCLOSURE                       R19 K46 [PROTO_5]
      167 CAPTURE                          VAL R2
      168 CAPTURE                          VAL R6
      169 CAPTURE                          VAL R16
      170 CAPTURE                          VAL R17
      171 SETTABLEKS                       R19 R18 K47 ["render"]
      173 LOADK                            R19 K9 ["Communication"]
      174 SETTABLEKS                       R19 R18 K48 ["LocalizationId"]
      176 LOADB                            R19 1
      177 SETTABLEKS                       R19 R18 K49 ["UsesGameId"]
      179 LOADB                            R19 1
      180 SETTABLEKS                       R19 R18 K50 ["HideFooter"]
      182 LOADB                            R19 1
      183 SETTABLEKS                       R19 R18 K51 ["KeepMounted"]
      185 RETURN                           R18 1
