PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["props"]
        3 GETTABLEKS                       R0 R0 K1 ["assetId"]
        5 GETUPVAL                         R1 0
        6 GETTABLEKS                       R1 R1 K0 ["props"]
        8 GETTABLEKS                       R1 R1 K2 ["currentSoundId"]
       10 JUMPIFNOTEQ                      R1 R0 ; [+29]
       12 GETUPVAL                         R2 0
       13 GETTABLEKS                       R2 R2 K0 ["props"]
       15 GETTABLEKS                       R2 R2 K3 ["isPlaying"]
       17 JUMPIFNOT                        R2 ; [+11]
       18 GETUPVAL                         R2 0
       19 GETTABLEKS                       R2 R2 K0 ["props"]
       21 GETTABLEKS                       R2 R2 K4 ["pauseASound"]
       23 CALL                             R2 0 0
       24 GETUPVAL                         R2 1
       25 GETTABLEKS                       R2 R2 K5 ["onSoundPausedCounter"]
       27 CALL                             R2 0 0
       28 RETURN                           R0 0
       29 GETUPVAL                         R2 0
       30 GETTABLEKS                       R2 R2 K0 ["props"]
       32 GETTABLEKS                       R2 R2 K6 ["resumeASound"]
       34 CALL                             R2 0 0
       35 GETUPVAL                         R2 1
       36 GETTABLEKS                       R2 R2 K7 ["onSoundPlayedCounter"]
       38 CALL                             R2 0 0
       39 RETURN                           R0 0
       40 GETUPVAL                         R2 0
       41 GETTABLEKS                       R2 R2 K0 ["props"]
       43 GETTABLEKS                       R2 R2 K8 ["playASound"]
       45 MOVE                             R3 R0
       46 CALL                             R2 1 0
       47 GETUPVAL                         R2 1
       48 GETTABLEKS                       R2 R2 K7 ["onSoundPlayedCounter"]
       50 CALL                             R2 0 0
       51 RETURN                           R0 0

PROTO_1:
        0 NEWCLOSURE                       R1 P0
        1 CAPTURE                          VAL R0
        2 CAPTURE                          UPVAL U0
        3 SETTABLEKS                       R1 R0 K0 ["onPreviewAudioButtonClicked"]
        5 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["onPreviewAudioButtonClicked"]
        3 CALL                             R1 0 0
        4 RETURN                           R0 0

PROTO_3:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R1 K1 ["Stylizer"]
        4 GETIMPORT                        R3 K4 [UDim2.fromScale]
        6 LOADN                            R4 1
        7 LOADN                            R5 1
        8 CALL                             R3 2 1
        9 GETIMPORT                        R4 K6 [UDim2.fromOffset]
       11 GETUPVAL                         R5 0
       12 GETTABLEKS                       R5 R5 K7 ["ASSET_PLAY_AUDIO_ICON_SIZE"]
       14 GETUPVAL                         R6 0
       15 GETTABLEKS                       R6 R6 K7 ["ASSET_PLAY_AUDIO_ICON_SIZE"]
       17 CALL                             R4 2 1
       18 GETTABLEKS                       R6 R1 K9 ["ZIndex"]
       20 ORK                              R5 R6 K8 [0]
       21 GETTABLEKS                       R6 R1 K10 ["assetId"]
       23 GETTABLEKS                       R7 R1 K11 ["isLoading"]
       25 GETTABLEKS                       R8 R1 K12 ["currentSoundId"]
       27 GETTABLEKS                       R9 R1 K13 ["isPlaying"]
       29 LOADB                            R10 0
       30 JUMPIFNOTEQ                      R8 R6 ; [+2]
       32 MOVE                             R10 R9
       33 JUMPIFNOT                        R10 ; [+4]
       34 GETUPVAL                         R11 1
       35 GETTABLEKS                       R11 R11 K14 ["AUDIO_PREVIEW_PAUSE"]
       37 JUMPIF                           R11 ; [+3]
       38 GETUPVAL                         R11 1
       39 GETTABLEKS                       R11 R11 K15 ["AUDIO_PREVIEW_PLAY"]
       41 GETTABLEKS                       R12 R2 K16 ["asset"]
       43 GETTABLEKS                       R12 R12 K17 ["icon"]
       45 JUMPIFNOT                        R7 ; [+45]
       46 GETUPVAL                         R13 2
       47 GETTABLEKS                       R13 R13 K18 ["createElement"]
       49 GETUPVAL                         R14 3
       50 DUPTABLE                         R15 K22 [{"AnchorPoint", "Position", "Size"}]
       51 GETIMPORT                        R16 K25 [Vector2.new]
       53 LOADN                            R17 1
       54 LOADN                            R18 1
       55 CALL                             R16 2 1
       56 SETTABLEKS                       R16 R15 K19 ["AnchorPoint"]
       58 GETIMPORT                        R16 K26 [UDim2.new]
       60 GETTABLEKS                       R17 R3 K27 ["X"]
       62 GETIMPORT                        R18 K29 [UDim.new]
       64 GETTABLEKS                       R19 R3 K30 ["Y"]
       66 GETTABLEKS                       R19 R19 K31 ["Scale"]
       68 GETTABLEKS                       R21 R3 K30 ["Y"]
       70 GETTABLEKS                       R21 R21 K33 ["Offset"]
       72 SUBK                             R20 R21 K32 [5]
       73 CALL                             R18 2 -1
       74 CALL                             R16 -1 1
       75 SETTABLEKS                       R16 R15 K20 ["Position"]
       77 GETIMPORT                        R16 K26 [UDim2.new]
       79 GETTABLEKS                       R17 R4 K27 ["X"]
       81 GETIMPORT                        R18 K29 [UDim.new]
       83 LOADN                            R19 0
       84 LOADN                            R20 10
       85 CALL                             R18 2 -1
       86 CALL                             R16 -1 1
       87 SETTABLEKS                       R16 R15 K21 ["Size"]
       89 CALL                             R13 2 -1
       90 RETURN                           R13 -1
       91 GETUPVAL                         R13 2
       92 GETTABLEKS                       R13 R13 K18 ["createElement"]
       94 LOADK                            R14 K34 ["ImageButton"]
       95 NEWTABLE                         R15 8 0
       97 GETIMPORT                        R16 K25 [Vector2.new]
       99 LOADN                            R17 1
      100 LOADN                            R18 1
      101 CALL                             R16 2 1
      102 SETTABLEKS                       R16 R15 K19 ["AnchorPoint"]
      104 SETTABLEKS                       R3 R15 K20 ["Position"]
      106 SETTABLEKS                       R4 R15 K21 ["Size"]
      108 SETTABLEKS                       R5 R15 K9 ["ZIndex"]
      110 SETTABLEKS                       R11 R15 K35 ["Image"]
      112 GETTABLEKS                       R16 R12 K36 ["buttonColor"]
      114 SETTABLEKS                       R16 R15 K37 ["ImageColor3"]
      116 LOADN                            R16 1
      117 SETTABLEKS                       R16 R15 K38 ["BackgroundTransparency"]
      119 GETUPVAL                         R16 2
      120 GETTABLEKS                       R16 R16 K39 ["Event"]
      122 GETTABLEKS                       R16 R16 K40 ["MouseButton1Click"]
      124 NEWCLOSURE                       R17 P0
      125 CAPTURE                          VAL R0
      126 SETTABLE                         R17 R15 R16
      127 CALL                             R13 2 -1
      128 RETURN                           R13 -1

PROTO_4:
        0 MOVE                             R2 R0
        1 JUMPIF                           R2 ; [+2]
        2 NEWTABLE                         R2 0 0
        4 MOVE                             R0 R2
        5 GETTABLEKS                       R2 R0 K0 ["sound"]
        7 JUMPIF                           R2 ; [+2]
        8 NEWTABLE                         R2 0 0
       10 DUPTABLE                         R3 K2 [{"isPlaying"}]
       11 GETTABLEKS                       R5 R2 K1 ["isPlaying"]
       13 ORK                              R4 R5 K3 [False]
       14 SETTABLEKS                       R4 R3 K1 ["isPlaying"]
       16 RETURN                           R3 1

PROTO_5:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 CALL                             R1 0 -1
        3 CALL                             R0 -1 0
        4 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 MOVE                             R3 R0
        3 CALL                             R2 1 -1
        4 CALL                             R1 -1 0
        5 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 CALL                             R1 0 -1
        3 CALL                             R0 -1 0
        4 RETURN                           R0 0

PROTO_8:
        0 DUPTABLE                         R1 K3 [{"pauseASound", "playASound", "resumeASound"}]
        1 NEWCLOSURE                       R2 P0
        2 CAPTURE                          VAL R0
        3 CAPTURE                          UPVAL U0
        4 SETTABLEKS                       R2 R1 K0 ["pauseASound"]
        6 NEWCLOSURE                       R2 P1
        7 CAPTURE                          VAL R0
        8 CAPTURE                          UPVAL U1
        9 SETTABLEKS                       R2 R1 K1 ["playASound"]
       11 NEWCLOSURE                       R2 P2
       12 CAPTURE                          VAL R0
       13 CAPTURE                          UPVAL U2
       14 SETTABLEKS                       R2 R1 K2 ["resumeASound"]
       16 RETURN                           R1 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Toolbox"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETTABLEKS                       R1 R0 K4 ["Packages"]
        9 GETIMPORT                        R2 K6 [require]
       11 GETTABLEKS                       R3 R1 K7 ["Roact"]
       13 CALL                             R2 1 1
       14 GETIMPORT                        R3 K6 [require]
       16 GETTABLEKS                       R4 R1 K8 ["Framework"]
       18 CALL                             R3 1 1
       19 GETIMPORT                        R4 K6 [require]
       21 GETTABLEKS                       R5 R1 K9 ["RoactRodux"]
       23 CALL                             R4 1 1
       24 GETTABLEKS                       R5 R3 K10 ["UI"]
       26 GETTABLEKS                       R5 R5 K11 ["LoadingIndicator"]
       28 GETIMPORT                        R6 K6 [require]
       30 GETTABLEKS                       R7 R0 K12 ["Src"]
       32 GETTABLEKS                       R7 R7 K13 ["Util"]
       34 GETTABLEKS                       R7 R7 K14 ["Images"]
       36 CALL                             R6 1 1
       37 GETIMPORT                        R7 K6 [require]
       39 GETTABLEKS                       R8 R0 K12 ["Src"]
       41 GETTABLEKS                       R8 R8 K13 ["Util"]
       43 GETTABLEKS                       R8 R8 K15 ["Constants"]
       45 CALL                             R7 1 1
       46 GETTABLEKS                       R8 R3 K16 ["ContextServices"]
       48 GETTABLEKS                       R9 R8 K17 ["withContext"]
       50 GETIMPORT                        R10 K6 [require]
       52 GETTABLEKS                       R11 R0 K12 ["Src"]
       54 GETTABLEKS                       R11 R11 K13 ["Util"]
       56 GETTABLEKS                       R11 R11 K18 ["Analytics"]
       58 GETTABLEKS                       R11 R11 K18 ["Analytics"]
       60 CALL                             R10 1 1
       61 GETTABLEKS                       R11 R0 K12 ["Src"]
       63 GETTABLEKS                       R11 R11 K19 ["Actions"]
       65 GETIMPORT                        R12 K6 [require]
       67 GETTABLEKS                       R13 R11 K20 ["PlayPreviewSound"]
       69 CALL                             R12 1 1
       70 GETIMPORT                        R13 K6 [require]
       72 GETTABLEKS                       R14 R11 K21 ["PausePreviewSound"]
       74 CALL                             R13 1 1
       75 GETIMPORT                        R14 K6 [require]
       77 GETTABLEKS                       R15 R11 K22 ["ResumePreviewSound"]
       79 CALL                             R14 1 1
       80 GETTABLEKS                       R15 R2 K23 ["PureComponent"]
       82 LOADK                            R17 K24 ["AudioPreviewButton"]
       83 NAMECALL                         R15 R15 K25 ["extend"]
       85 CALL                             R15 2 1
       86 DUPCLOSURE                       R16 K26 [PROTO_1]
       87 CAPTURE                          VAL R10
       88 SETTABLEKS                       R16 R15 K27 ["init"]
       90 DUPCLOSURE                       R16 K28 [PROTO_3]
       91 CAPTURE                          VAL R7
       92 CAPTURE                          VAL R6
       93 CAPTURE                          VAL R2
       94 CAPTURE                          VAL R5
       95 SETTABLEKS                       R16 R15 K29 ["render"]
       97 MOVE                             R16 R9
       98 DUPTABLE                         R17 K31 [{"Stylizer"}]
       99 GETTABLEKS                       R18 R8 K30 ["Stylizer"]
      101 SETTABLEKS                       R18 R17 K30 ["Stylizer"]
      103 CALL                             R16 1 1
      104 MOVE                             R17 R15
      105 CALL                             R16 1 1
      106 MOVE                             R15 R16
      107 DUPCLOSURE                       R16 K32 [PROTO_4]
      108 DUPCLOSURE                       R17 K33 [PROTO_8]
      109 CAPTURE                          VAL R13
      110 CAPTURE                          VAL R12
      111 CAPTURE                          VAL R14
      112 GETTABLEKS                       R18 R4 K34 ["connect"]
      114 MOVE                             R19 R16
      115 MOVE                             R20 R17
      116 CALL                             R18 2 1
      117 MOVE                             R19 R15
      118 CALL                             R18 1 -1
      119 RETURN                           R18 -1
