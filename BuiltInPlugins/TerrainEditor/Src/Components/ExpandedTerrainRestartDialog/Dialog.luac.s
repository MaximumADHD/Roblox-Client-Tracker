PROTO_0:
        0 GETUPVAL                         R1 0
        1 NAMECALL                         R1 R1 K0 ["use"]
        3 CALL                             R1 1 1
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K0 ["use"]
        7 CALL                             R2 0 1
        8 NAMECALL                         R2 R2 K1 ["get"]
       10 CALL                             R2 1 1
       11 GETUPVAL                         R3 2
       12 CALL                             R3 0 1
       13 JUMPIFNOT                        R3 ; [+6]
       14 GETTABLEKS                       R4 R0 K2 ["countdownDisconnectAt"]
       16 JUMPIFNOTEQKNIL                  R4 ; [+2]
       18 LOADB                            R3 0 +1
       19 LOADB                            R3 1
       20 GETUPVAL                         R5 3
       21 JUMPIFNOT                        R3 ; [+3]
       22 GETTABLEKS                       R6 R0 K2 ["countdownDisconnectAt"]
       24 JUMP                             ; [+1]
       25 LOADNIL                          R6
       26 CALL                             R5 1 1
       27 ORK                              R4 R5 K3 [0]
       28 GETUPVAL                         R5 4
       29 GETTABLEKS                       R5 R5 K4 ["join"]
       31 NAMECALL                         R6 R2 K5 ["GetUri"]
       33 CALL                             R6 1 1
       34 DUPTABLE                         R7 K10 [{["Category"] = "Panels", ["ItemId"] = "ExpandedTerrainRestartDialog"}]
       35 CALL                             R5 2 1
       36 GETUPVAL                         R6 4
       37 GETTABLEKS                       R6 R6 K4 ["join"]
       39 MOVE                             R7 R5
       40 DUPTABLE                         R8 K12 [{["Category"] = "Widgets"}]
       41 CALL                             R6 2 1
       42 GETUPVAL                         R7 5
       43 GETTABLEKS                       R7 R7 K13 ["createElement"]
       45 GETUPVAL                         R8 6
       46 DUPTABLE                         R9 K23 [{["uri"], ["type"] = "Warning", ["title"], ["description"], ["showIndeterminateProgressIndicator"], ["primaryAction"], ["secondaryAction"], ["escapeAction"]}]
       47 SETTABLEKS                       R5 R9 K14 ["uri"]
       49 LOADK                            R12 K9 ["ExpandedTerrainRestartDialog"]
       50 LOADK                            R13 K24 ["Title"]
       51 NAMECALL                         R10 R1 K25 ["getText"]
       53 CALL                             R10 3 1
       54 SETTABLEKS                       R10 R9 K17 ["title"]
       56 JUMPIFNOT                        R3 ; [+9]
       57 LOADK                            R12 K9 ["ExpandedTerrainRestartDialog"]
       58 LOADK                            R13 K26 ["CountdownDescription"]
       59 DUPTABLE                         R14 K28 [{"seconds"}]
       60 SETTABLEKS                       R4 R14 K27 ["seconds"]
       62 NAMECALL                         R10 R1 K25 ["getText"]
       64 CALL                             R10 4 1
       65 JUMP                             ; [+17]
       66 GETUPVAL                         R11 2
       67 CALL                             R11 0 1
       68 JUMPIFNOT                        R11 ; [+9]
       69 GETTABLEKS                       R11 R0 K29 ["isTeamCreate"]
       71 JUMPIFNOT                        R11 ; [+6]
       72 LOADK                            R12 K9 ["ExpandedTerrainRestartDialog"]
       73 LOADK                            R13 K30 ["TeamCreateDescription"]
       74 NAMECALL                         R10 R1 K25 ["getText"]
       76 CALL                             R10 3 1
       77 JUMP                             ; [+5]
       78 LOADK                            R12 K9 ["ExpandedTerrainRestartDialog"]
       79 LOADK                            R13 K31 ["Description"]
       80 NAMECALL                         R10 R1 K25 ["getText"]
       82 CALL                             R10 3 1
       83 SETTABLEKS                       R10 R9 K18 ["description"]
       85 MOVE                             R10 R3
       86 JUMPIF                           R10 ; [+2]
       87 GETTABLEKS                       R10 R0 K32 ["isRestarting"]
       89 SETTABLEKS                       R10 R9 K19 ["showIndeterminateProgressIndicator"]
       91 JUMPIFNOT                        R3 ; [+2]
       92 LOADNIL                          R10
       93 JUMP                             ; [+24]
       94 DUPTABLE                         R10 K36 [{"uri", "text", "disabled", "onActivated"}]
       95 GETUPVAL                         R11 4
       96 GETTABLEKS                       R11 R11 K37 ["child"]
       98 MOVE                             R12 R6
       99 LOADK                            R13 K38 ["Restart"]
      100 CALL                             R11 2 1
      101 SETTABLEKS                       R11 R10 K14 ["uri"]
      103 LOADK                            R13 K9 ["ExpandedTerrainRestartDialog"]
      104 LOADK                            R14 K38 ["Restart"]
      105 NAMECALL                         R11 R1 K25 ["getText"]
      107 CALL                             R11 3 1
      108 SETTABLEKS                       R11 R10 K33 ["text"]
      110 GETTABLEKS                       R11 R0 K32 ["isRestarting"]
      112 SETTABLEKS                       R11 R10 K34 ["disabled"]
      114 GETTABLEKS                       R11 R0 K39 ["onRestart"]
      116 SETTABLEKS                       R11 R10 K35 ["onActivated"]
      118 SETTABLEKS                       R10 R9 K20 ["primaryAction"]
      120 JUMPIFNOT                        R3 ; [+25]
      121 DUPTABLE                         R10 K36 [{"uri", "text", "disabled", "onActivated"}]
      122 GETUPVAL                         R11 4
      123 GETTABLEKS                       R11 R11 K37 ["child"]
      125 MOVE                             R12 R6
      126 LOADK                            R13 K40 ["Cancel"]
      127 CALL                             R11 2 1
      128 SETTABLEKS                       R11 R10 K14 ["uri"]
      130 LOADK                            R13 K41 ["Dialog"]
      131 LOADK                            R14 K40 ["Cancel"]
      132 NAMECALL                         R11 R1 K25 ["getText"]
      134 CALL                             R11 3 1
      135 SETTABLEKS                       R11 R10 K33 ["text"]
      137 GETTABLEKS                       R11 R0 K32 ["isRestarting"]
      139 SETTABLEKS                       R11 R10 K34 ["disabled"]
      141 GETTABLEKS                       R11 R0 K42 ["onClose"]
      143 SETTABLEKS                       R11 R10 K35 ["onActivated"]
      145 JUMP                             ; [+38]
      146 DUPTABLE                         R10 K36 [{"uri", "text", "disabled", "onActivated"}]
      147 GETUPVAL                         R11 4
      148 GETTABLEKS                       R11 R11 K37 ["child"]
      150 MOVE                             R12 R6
      151 GETUPVAL                         R14 7
      152 CALL                             R14 0 1
      153 JUMPIFNOT                        R14 ; [+2]
      154 LOADK                            R13 K40 ["Cancel"]
      155 JUMP                             ; [+1]
      156 LOADK                            R13 K43 ["RestartLater"]
      157 CALL                             R11 2 1
      158 SETTABLEKS                       R11 R10 K14 ["uri"]
      160 GETUPVAL                         R12 7
      161 CALL                             R12 0 1
      162 JUMPIFNOT                        R12 ; [+6]
      163 LOADK                            R13 K41 ["Dialog"]
      164 LOADK                            R14 K40 ["Cancel"]
      165 NAMECALL                         R11 R1 K25 ["getText"]
      167 CALL                             R11 3 1
      168 JUMP                             ; [+5]
      169 LOADK                            R13 K9 ["ExpandedTerrainRestartDialog"]
      170 LOADK                            R14 K43 ["RestartLater"]
      171 NAMECALL                         R11 R1 K25 ["getText"]
      173 CALL                             R11 3 1
      174 SETTABLEKS                       R11 R10 K33 ["text"]
      176 GETTABLEKS                       R11 R0 K32 ["isRestarting"]
      178 SETTABLEKS                       R11 R10 K34 ["disabled"]
      180 GETTABLEKS                       R11 R0 K42 ["onClose"]
      182 SETTABLEKS                       R11 R10 K35 ["onActivated"]
      184 SETTABLEKS                       R10 R9 K21 ["secondaryAction"]
      186 DUPTABLE                         R10 K44 [{"uri", "onClose"}]
      187 GETUPVAL                         R11 4
      188 GETTABLEKS                       R11 R11 K37 ["child"]
      190 MOVE                             R12 R6
      191 LOADK                            R13 K45 ["Close"]
      192 CALL                             R11 2 1
      193 SETTABLEKS                       R11 R10 K14 ["uri"]
      195 GETTABLEKS                       R11 R0 K42 ["onClose"]
      197 SETTABLEKS                       R11 R10 K42 ["onClose"]
      199 SETTABLEKS                       R10 R9 K22 ["escapeAction"]
      201 CALL                             R7 2 -1
      202 RETURN                           R7 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["TerrainEditor"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["React"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["Framework"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Packages"]
       25 GETTABLEKS                       R4 R4 K9 ["StudioFoundation"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K5 [require]
       30 GETTABLEKS                       R5 R0 K10 ["Src"]
       32 GETTABLEKS                       R5 R5 K11 ["Flags"]
       34 GETTABLEKS                       R5 R5 K12 ["getEngineFeatureTerrainRestartDialogCancel"]
       36 CALL                             R4 1 1
       37 GETTABLEKS                       R5 R2 K13 ["ContextServices"]
       39 GETTABLEKS                       R5 R5 K14 ["Localization"]
       41 GETTABLEKS                       R6 R2 K13 ["ContextServices"]
       43 GETTABLEKS                       R6 R6 K15 ["Plugin"]
       45 GETTABLEKS                       R7 R3 K16 ["Components"]
       47 GETTABLEKS                       R7 R7 K17 ["Dialog"]
       49 GETTABLEKS                       R8 R3 K18 ["Util"]
       51 GETTABLEKS                       R8 R8 K19 ["StudioUri"]
       53 GETIMPORT                        R9 K5 [require]
       55 GETTABLEKS                       R10 R0 K10 ["Src"]
       57 GETTABLEKS                       R10 R10 K11 ["Flags"]
       59 GETTABLEKS                       R10 R10 K20 ["getEngineFeatureTerrainTeamCreateNewRestartFlow"]
       61 CALL                             R9 1 1
       62 GETIMPORT                        R10 K5 [require]
       64 GETTABLEKS                       R11 R0 K10 ["Src"]
       66 GETTABLEKS                       R11 R11 K21 ["Hooks"]
       68 GETTABLEKS                       R11 R11 K22 ["useSecondsUntilServerTime"]
       70 CALL                             R10 1 1
       71 DUPCLOSURE                       R11 K23 [PROTO_0]
       72 CAPTURE                          VAL R5
       73 CAPTURE                          VAL R6
       74 CAPTURE                          VAL R9
       75 CAPTURE                          VAL R10
       76 CAPTURE                          VAL R8
       77 CAPTURE                          VAL R1
       78 CAPTURE                          VAL R7
       79 CAPTURE                          VAL R4
       80 RETURN                           R11 1
