PROTO_0:
        0 GETUPVAL                         R1 0
        1 MOVE                             R3 R0
        2 NAMECALL                         R1 R1 K0 ["OpenBrowserWindow"]
        4 CALL                             R1 2 0
        5 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETUPVAL                         R2 2
        3 CALL                             R0 2 -1
        4 RETURN                           R0 -1

PROTO_2:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["getIsTeamCreateEnabled"]
        3 CALL                             R0 1 -1
        4 RETURN                           R0 -1

PROTO_3:
        0 GETUPVAL                         R1 0
        1 MOVE                             R3 R0
        2 NAMECALL                         R1 R1 K0 ["setIsTeamCreateEnabled"]
        4 CALL                             R1 2 0
        5 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETIMPORT                        R2 K1 [game]
        3 NAMECALL                         R0 R0 K2 ["getScriptCollaborationEnabled"]
        5 CALL                             R0 2 -1
        6 RETURN                           R0 -1

PROTO_5:
        0 GETUPVAL                         R0 0
        1 GETIMPORT                        R2 K1 [game]
        3 NAMECALL                         R0 R0 K2 ["getScriptCollaborationEnabledOnServer"]
        5 CALL                             R0 2 -1
        6 RETURN                           R0 -1

PROTO_6:
        0 GETUPVAL                         R1 0
        1 GETIMPORT                        R3 K1 [game]
        3 MOVE                             R4 R0
        4 NAMECALL                         R1 R1 K2 ["setScriptCollaborationEnabled"]
        6 CALL                             R1 3 0
        7 RETURN                           R0 0

PROTO_7:
        0 LOADB                            R0 1
        1 GETIMPORT                        R1 K1 [game]
        3 GETTABLEKS                       R1 R1 K2 ["CreatorType"]
        5 GETIMPORT                        R2 K5 [Enum.CreatorType.Group]
        7 JUMPIFEQ                         R1 R2 ; [+13]
        9 GETIMPORT                        R1 K1 [game]
       11 GETTABLEKS                       R1 R1 K6 ["CreatorId"]
       13 GETUPVAL                         R2 0
       14 NAMECALL                         R2 R2 K7 ["GetUserId"]
       16 CALL                             R2 1 1
       17 JUMPIFEQ                         R1 R2 ; [+2]
       19 LOADB                            R0 0 +1
       20 LOADB                            R0 1
       21 RETURN                           R0 1

PROTO_8:
        0 GETIMPORT                        R1 K2 [task.wait]
        2 MOVE                             R2 R0
        3 CALL                             R1 1 0
        4 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R0 0
        1 DUPTABLE                         R1 K11 [{"getTeamCreateEnabled", "setTeamCreateEnabled", "getDraftsModeEnabled", "getDraftsModeEnabledOnServer", "setDraftsModeEnabled", "canEdit", "hasOtherUnsavedChanges", "blockEditor", "unblockEditor", "wait", "isEditorOpen"}]
        2 DUPCLOSURE                       R2 K12 [PROTO_2]
        3 CAPTURE                          UPVAL U1
        4 SETTABLEKS                       R2 R1 K0 ["getTeamCreateEnabled"]
        6 DUPCLOSURE                       R2 K13 [PROTO_3]
        7 CAPTURE                          UPVAL U1
        8 SETTABLEKS                       R2 R1 K1 ["setTeamCreateEnabled"]
       10 DUPCLOSURE                       R2 K14 [PROTO_4]
       11 CAPTURE                          UPVAL U1
       12 SETTABLEKS                       R2 R1 K2 ["getDraftsModeEnabled"]
       14 DUPCLOSURE                       R2 K15 [PROTO_5]
       15 CAPTURE                          UPVAL U1
       16 SETTABLEKS                       R2 R1 K3 ["getDraftsModeEnabledOnServer"]
       18 DUPCLOSURE                       R2 K16 [PROTO_6]
       19 CAPTURE                          UPVAL U1
       20 SETTABLEKS                       R2 R1 K4 ["setDraftsModeEnabled"]
       22 DUPCLOSURE                       R2 K17 [PROTO_7]
       23 CAPTURE                          UPVAL U2
       24 SETTABLEKS                       R2 R1 K5 ["canEdit"]
       26 GETUPVAL                         R2 3
       27 GETTABLEKS                       R2 R2 K18 ["HasOtherUnsavedChanges"]
       29 SETTABLEKS                       R2 R1 K6 ["hasOtherUnsavedChanges"]
       31 GETUPVAL                         R2 3
       32 GETTABLEKS                       R2 R2 K19 ["BlockForTeamCreate"]
       34 SETTABLEKS                       R2 R1 K7 ["blockEditor"]
       36 GETUPVAL                         R2 3
       37 GETTABLEKS                       R2 R2 K20 ["UnblockForTeamCreate"]
       39 SETTABLEKS                       R2 R1 K8 ["unblockEditor"]
       41 DUPCLOSURE                       R2 K21 [PROTO_8]
       42 SETTABLEKS                       R2 R1 K9 ["wait"]
       44 GETUPVAL                         R2 3
       45 GETTABLEKS                       R2 R2 K22 ["IsEditorOpen"]
       47 SETTABLEKS                       R2 R1 K10 ["isEditorOpen"]
       49 CALL                             R0 1 -1
       50 RETURN                           R0 -1

PROTO_10:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["set"]
        3 LOADK                            R2 K1 ["Collaboration"]
        4 MOVE                             R3 R0
        5 CALL                             R1 2 0
        6 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useContext"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["Context"]
        6 CALL                             R1 1 1
        7 GETUPVAL                         R2 0
        8 GETTABLEKS                       R2 R2 K2 ["useMemo"]
       10 NEWCLOSURE                       R3 P0
       11 CAPTURE                          UPVAL U2
       12 CAPTURE                          UPVAL U3
       13 CAPTURE                          VAL R1
       14 NEWTABLE                         R4 0 1
       16 MOVE                             R5 R1
       17 SETLIST                          R4 R5 1 [1]
       19 CALL                             R2 2 1
       20 GETUPVAL                         R3 0
       21 GETTABLEKS                       R3 R3 K2 ["useMemo"]
       23 NEWCLOSURE                       R4 P1
       24 CAPTURE                          UPVAL U4
       25 CAPTURE                          UPVAL U5
       26 CAPTURE                          UPVAL U6
       27 CAPTURE                          VAL R0
       28 NEWTABLE                         R5 0 0
       30 CALL                             R3 2 1
       31 GETUPVAL                         R4 0
       32 GETTABLEKS                       R4 R4 K3 ["createElement"]
       34 GETUPVAL                         R5 7
       35 DUPTABLE                         R6 K10 [{"labels", "fetchPage", "savePage", "translate", "openLink", "onDirtyChange"}]
       36 GETTABLEKS                       R7 R3 K4 ["labels"]
       38 SETTABLEKS                       R7 R6 K4 ["labels"]
       40 GETTABLEKS                       R7 R3 K11 ["fetch"]
       42 SETTABLEKS                       R7 R6 K5 ["fetchPage"]
       44 GETTABLEKS                       R7 R3 K12 ["save"]
       46 SETTABLEKS                       R7 R6 K6 ["savePage"]
       48 SETTABLEKS                       R2 R6 K7 ["translate"]
       50 GETUPVAL                         R7 8
       51 SETTABLEKS                       R7 R6 K8 ["openLink"]
       53 DUPCLOSURE                       R7 K13 [PROTO_10]
       54 CAPTURE                          UPVAL U9
       55 SETTABLEKS                       R7 R6 K9 ["onDirtyChange"]
       57 CALL                             R4 2 -1
       58 RETURN                           R4 -1

PROTO_12:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["createElement"]
        3 GETUPVAL                         R2 1
        4 LOADNIL                          R3
        5 DUPTABLE                         R4 K2 [{"Content"}]
        6 GETUPVAL                         R5 0
        7 GETTABLEKS                       R5 R5 K0 ["createElement"]
        9 GETUPVAL                         R6 2
       10 DUPTABLE                         R7 K7 [{"HasOtherUnsavedChanges", "BlockForTeamCreate", "UnblockForTeamCreate", "IsEditorOpen"}]
       11 GETTABLEKS                       R8 R0 K8 ["props"]
       13 GETTABLEKS                       R8 R8 K3 ["HasOtherUnsavedChanges"]
       15 SETTABLEKS                       R8 R7 K3 ["HasOtherUnsavedChanges"]
       17 GETTABLEKS                       R8 R0 K8 ["props"]
       19 GETTABLEKS                       R8 R8 K4 ["BlockForTeamCreate"]
       21 SETTABLEKS                       R8 R7 K4 ["BlockForTeamCreate"]
       23 GETTABLEKS                       R8 R0 K8 ["props"]
       25 GETTABLEKS                       R8 R8 K5 ["UnblockForTeamCreate"]
       27 SETTABLEKS                       R8 R7 K5 ["UnblockForTeamCreate"]
       29 GETTABLEKS                       R8 R0 K8 ["props"]
       31 GETTABLEKS                       R8 R8 K6 ["IsEditorOpen"]
       33 SETTABLEKS                       R8 R7 K6 ["IsEditorOpen"]
       35 CALL                             R5 2 1
       36 SETTABLEKS                       R5 R4 K1 ["Content"]
       38 CALL                             R1 3 -1
       39 RETURN                           R1 -1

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
       22 GETTABLEKS                       R4 R4 K9 ["Collaboration"]
       24 GETTABLEKS                       R4 R4 K10 ["createTranslator"]
       26 CALL                             R3 1 1
       27 GETIMPORT                        R4 K5 [require]
       29 GETTABLEKS                       R5 R1 K11 ["StudioFoundation"]
       31 CALL                             R4 1 1
       32 GETIMPORT                        R5 K5 [require]
       34 GETTABLEKS                       R6 R0 K7 ["Src"]
       36 GETTABLEKS                       R6 R6 K8 ["Sdui"]
       38 GETTABLEKS                       R6 R6 K12 ["createCollaborationSettingsClient"]
       40 CALL                             R5 1 1
       41 GETIMPORT                        R6 K5 [require]
       43 GETTABLEKS                       R7 R0 K7 ["Src"]
       45 GETTABLEKS                       R7 R7 K8 ["Sdui"]
       47 GETTABLEKS                       R7 R7 K13 ["SduiPageProvider"]
       49 CALL                             R6 1 1
       50 GETIMPORT                        R7 K5 [require]
       52 GETTABLEKS                       R8 R0 K7 ["Src"]
       54 GETTABLEKS                       R8 R8 K8 ["Sdui"]
       56 GETTABLEKS                       R8 R8 K14 ["ThemedSduiPage"]
       58 CALL                             R7 1 1
       59 GETIMPORT                        R8 K5 [require]
       61 GETTABLEKS                       R9 R0 K7 ["Src"]
       63 GETTABLEKS                       R9 R9 K15 ["Controllers"]
       65 GETTABLEKS                       R9 R9 K16 ["GameOptionsController"]
       67 CALL                             R8 1 1
       68 GETIMPORT                        R9 K5 [require]
       70 GETTABLEKS                       R10 R0 K7 ["Src"]
       72 GETTABLEKS                       R10 R10 K8 ["Sdui"]
       74 GETTABLEKS                       R10 R10 K17 ["SduiDirtyRegistry"]
       76 CALL                             R9 1 1
       77 GETTABLEKS                       R10 R4 K18 ["Contexts"]
       79 GETTABLEKS                       R10 R10 K19 ["Localization"]
       81 GETIMPORT                        R11 K21 [game]
       83 LOADK                            R13 K22 ["StudioService"]
       84 NAMECALL                         R11 R11 K23 ["GetService"]
       86 CALL                             R11 2 1
       87 GETIMPORT                        R12 K21 [game]
       89 LOADK                            R14 K24 ["BrowserService"]
       90 NAMECALL                         R12 R12 K23 ["GetService"]
       92 CALL                             R12 2 1
       93 GETIMPORT                        R13 K5 [require]
       95 GETTABLEKS                       R14 R0 K7 ["Src"]
       97 GETTABLEKS                       R14 R14 K8 ["Sdui"]
       99 GETTABLEKS                       R14 R14 K9 ["Collaboration"]
      101 GETTABLEKS                       R14 R14 K25 ["createOpenLink"]
      103 CALL                             R13 1 1
      104 MOVE                             R14 R13
      105 DUPCLOSURE                       R15 K26 [PROTO_0]
      106 CAPTURE                          VAL R12
      107 CALL                             R14 1 1
      108 GETTABLEKS                       R15 R8 K27 ["new"]
      110 CALL                             R15 0 1
      111 GETTABLEKS                       R16 R10 K19 ["Localization"]
      113 GETTABLEKS                       R16 R16 K27 ["new"]
      115 DUPTABLE                         R17 K34 [{["stringResourceTable"], ["translationResourceTable"], ["namespace"] = "Studio", ["pluginName"] = "GameSettings"}]
      116 GETTABLEKS                       R18 R0 K7 ["Src"]
      118 GETTABLEKS                       R18 R18 K35 ["Resources"]
      120 GETTABLEKS                       R18 R18 K36 ["SourceStrings"]
      122 SETTABLEKS                       R18 R17 K28 ["stringResourceTable"]
      124 GETTABLEKS                       R18 R0 K7 ["Src"]
      126 GETTABLEKS                       R18 R18 K35 ["Resources"]
      128 GETTABLEKS                       R18 R18 K37 ["LocalizedStrings"]
      130 SETTABLEKS                       R18 R17 K29 ["translationResourceTable"]
      132 CALL                             R16 1 1
      133 DUPCLOSURE                       R17 K38 [PROTO_11]
      134 CAPTURE                          VAL R2
      135 CAPTURE                          VAL R10
      136 CAPTURE                          VAL R3
      137 CAPTURE                          VAL R16
      138 CAPTURE                          VAL R5
      139 CAPTURE                          VAL R15
      140 CAPTURE                          VAL R11
      141 CAPTURE                          VAL R7
      142 CAPTURE                          VAL R14
      143 CAPTURE                          VAL R9
      144 GETTABLEKS                       R18 R2 K39 ["PureComponent"]
      146 LOADK                            R20 K40 ["CollaborationPage"]
      147 NAMECALL                         R18 R18 K41 ["extend"]
      149 CALL                             R18 2 1
      150 DUPCLOSURE                       R19 K42 [PROTO_12]
      151 CAPTURE                          VAL R2
      152 CAPTURE                          VAL R6
      153 CAPTURE                          VAL R17
      154 SETTABLEKS                       R19 R18 K43 ["render"]
      156 LOADK                            R19 K9 ["Collaboration"]
      157 SETTABLEKS                       R19 R18 K44 ["LocalizationId"]
      159 LOADK                            R19 K9 ["Collaboration"]
      160 SETTABLEKS                       R19 R18 K45 ["MenuTitleFallback"]
      162 LOADB                            R19 1
      163 SETTABLEKS                       R19 R18 K46 ["UsesGameId"]
      165 LOADB                            R19 1
      166 SETTABLEKS                       R19 R18 K47 ["HideFooter"]
      168 RETURN                           R18 1
