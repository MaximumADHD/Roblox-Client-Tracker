PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["use"]
        3 CALL                             R1 0 1
        4 NAMECALL                         R1 R1 K1 ["get"]
        6 CALL                             R1 1 1
        7 GETUPVAL                         R2 1
        8 MOVE                             R3 R1
        9 GETTABLEKS                       R4 R0 K2 ["reloadRequiredSignal"]
       11 CALL                             R2 2 1
       12 GETUPVAL                         R3 2
       13 GETTABLEKS                       R4 R0 K3 ["sessionRestartAnnouncedSignal"]
       15 GETTABLEKS                       R5 R0 K4 ["sessionRestartCancelledSignal"]
       17 CALL                             R3 2 1
       18 GETUPVAL                         R4 3
       19 CALL                             R4 0 1
       20 JUMPIFNOT                        R4 ; [+78]
       21 LOADNIL                          R4
       22 GETTABLEKS                       R5 R2 K5 ["countdownDisconnectAt"]
       24 JUMPIF                           R5 ; [+3]
       25 GETTABLEKS                       R5 R2 K6 ["isVisible"]
       27 JUMPIFNOT                        R5 ; [+28]
       28 GETUPVAL                         R5 4
       29 GETTABLEKS                       R5 R5 K7 ["createElement"]
       31 GETUPVAL                         R6 5
       32 DUPTABLE                         R7 K12 [{"isRestarting", "isTeamCreate", "countdownDisconnectAt", "onClose", "onRestart"}]
       33 GETTABLEKS                       R8 R2 K8 ["isRestarting"]
       35 SETTABLEKS                       R8 R7 K8 ["isRestarting"]
       37 GETTABLEKS                       R8 R2 K9 ["isTeamCreate"]
       39 SETTABLEKS                       R8 R7 K9 ["isTeamCreate"]
       41 GETTABLEKS                       R8 R2 K5 ["countdownDisconnectAt"]
       43 SETTABLEKS                       R8 R7 K5 ["countdownDisconnectAt"]
       45 GETTABLEKS                       R8 R2 K13 ["close"]
       47 SETTABLEKS                       R8 R7 K10 ["onClose"]
       49 GETTABLEKS                       R8 R2 K14 ["restart"]
       51 SETTABLEKS                       R8 R7 K11 ["onRestart"]
       53 CALL                             R5 2 1
       54 MOVE                             R4 R5
       55 JUMP                             ; [+29]
       56 GETTABLEKS                       R5 R3 K15 ["notice"]
       58 JUMPIFNOT                        R5 ; [+24]
       59 GETUPVAL                         R5 4
       60 GETTABLEKS                       R5 R5 K7 ["createElement"]
       62 GETUPVAL                         R6 6
       63 DUPTABLE                         R7 K19 [{"requestedByName", "disconnectAt", "onDismiss"}]
       64 GETTABLEKS                       R8 R3 K15 ["notice"]
       66 GETTABLEKS                       R8 R8 K16 ["requestedByName"]
       68 SETTABLEKS                       R8 R7 K16 ["requestedByName"]
       70 GETTABLEKS                       R8 R3 K15 ["notice"]
       72 GETTABLEKS                       R8 R8 K17 ["disconnectAt"]
       74 SETTABLEKS                       R8 R7 K17 ["disconnectAt"]
       76 GETTABLEKS                       R8 R3 K20 ["dismiss"]
       78 SETTABLEKS                       R8 R7 K18 ["onDismiss"]
       80 CALL                             R5 2 1
       81 MOVE                             R4 R5
       82 JUMP                             ; [+2]
       83 LOADNIL                          R5
       84 RETURN                           R5 1
       85 GETUPVAL                         R5 4
       86 GETTABLEKS                       R5 R5 K7 ["createElement"]
       88 GETUPVAL                         R6 7
       89 DUPTABLE                         R7 K22 [{"overlayGui"}]
       90 GETTABLEKS                       R8 R0 K21 ["overlayGui"]
       92 SETTABLEKS                       R8 R7 K21 ["overlayGui"]
       94 DUPTABLE                         R8 K24 [{"Dialog"}]
       95 SETTABLEKS                       R4 R8 K23 ["Dialog"]
       97 CALL                             R5 3 -1
       98 RETURN                           R5 -1
       99 GETTABLEKS                       R4 R2 K6 ["isVisible"]
      101 JUMPIF                           R4 ; [+2]
      102 LOADNIL                          R4
      103 RETURN                           R4 1
      104 GETUPVAL                         R4 4
      105 GETTABLEKS                       R4 R4 K7 ["createElement"]
      107 GETUPVAL                         R5 7
      108 DUPTABLE                         R6 K22 [{"overlayGui"}]
      109 GETTABLEKS                       R7 R0 K21 ["overlayGui"]
      111 SETTABLEKS                       R7 R6 K21 ["overlayGui"]
      113 DUPTABLE                         R7 K24 [{"Dialog"}]
      114 GETUPVAL                         R8 4
      115 GETTABLEKS                       R8 R8 K7 ["createElement"]
      117 GETUPVAL                         R9 5
      118 DUPTABLE                         R10 K25 [{"isRestarting", "onClose", "onRestart"}]
      119 GETTABLEKS                       R11 R2 K8 ["isRestarting"]
      121 SETTABLEKS                       R11 R10 K8 ["isRestarting"]
      123 GETTABLEKS                       R11 R2 K13 ["close"]
      125 SETTABLEKS                       R11 R10 K10 ["onClose"]
      127 GETTABLEKS                       R11 R2 K14 ["restart"]
      129 SETTABLEKS                       R11 R10 K11 ["onRestart"]
      131 CALL                             R8 2 1
      132 SETTABLEKS                       R8 R7 K23 ["Dialog"]
      134 CALL                             R4 3 -1
      135 RETURN                           R4 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["TerrainEditor"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Framework"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["React"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Packages"]
       25 GETTABLEKS                       R4 R4 K9 ["StudioFoundation"]
       27 CALL                             R3 1 1
       28 GETTABLEKS                       R4 R1 K10 ["ContextServices"]
       30 GETTABLEKS                       R4 R4 K11 ["Plugin"]
       32 GETTABLEKS                       R5 R3 K12 ["Components"]
       34 GETTABLEKS                       R5 R5 K13 ["FoundationProviderAdapter"]
       36 GETIMPORT                        R6 K5 [require]
       38 GETIMPORT                        R7 K1 [script]
       40 GETTABLEKS                       R7 R7 K14 ["Parent"]
       42 GETTABLEKS                       R7 R7 K15 ["Dialog"]
       44 CALL                             R6 1 1
       45 GETIMPORT                        R7 K5 [require]
       47 GETIMPORT                        R8 K1 [script]
       49 GETTABLEKS                       R8 R8 K14 ["Parent"]
       51 GETTABLEKS                       R8 R8 K16 ["CollaboratorNoticeDialog"]
       53 CALL                             R7 1 1
       54 GETIMPORT                        R8 K5 [require]
       56 GETTABLEKS                       R9 R0 K17 ["Src"]
       58 GETTABLEKS                       R9 R9 K18 ["Flags"]
       60 GETTABLEKS                       R9 R9 K19 ["getEngineFeatureTerrainTeamCreateNewRestartFlow"]
       62 CALL                             R8 1 1
       63 GETIMPORT                        R9 K5 [require]
       65 GETTABLEKS                       R10 R0 K17 ["Src"]
       67 GETTABLEKS                       R10 R10 K20 ["Hooks"]
       69 GETTABLEKS                       R10 R10 K21 ["useExpandedTerrainRestart"]
       71 CALL                             R9 1 1
       72 GETIMPORT                        R10 K5 [require]
       74 GETTABLEKS                       R11 R0 K17 ["Src"]
       76 GETTABLEKS                       R11 R11 K20 ["Hooks"]
       78 GETTABLEKS                       R11 R11 K22 ["useSessionRestartNotice"]
       80 CALL                             R10 1 1
       81 DUPCLOSURE                       R11 K23 [PROTO_0]
       82 CAPTURE                          VAL R4
       83 CAPTURE                          VAL R9
       84 CAPTURE                          VAL R10
       85 CAPTURE                          VAL R8
       86 CAPTURE                          VAL R2
       87 CAPTURE                          VAL R6
       88 CAPTURE                          VAL R7
       89 CAPTURE                          VAL R5
       90 RETURN                           R11 1
