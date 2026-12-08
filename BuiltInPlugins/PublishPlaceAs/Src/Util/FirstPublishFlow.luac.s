PROTO_0:
        0 GETUPVAL                         R2 0
        1 CALL                             R2 0 -1
        2 FASTCALL                         ASSERT ; [+2]
        3 GETIMPORT                        R1 K1 [assert]
        5 CALL                             R1 -1 0
        6 GETTABLEKS                       R1 R0 K2 ["statusFetchFailed"]
        8 JUMPIFNOT                        R1 ; [+18]
        9 GETTABLEKS                       R1 R0 K3 ["isExperimentActive"]
       11 JUMPIFNOT                        R1 ; [+13]
       12 DUPTABLE                         R1 K12 [{["closeMode"], ["teamCreateEnabled"] = False, ["useTeamCreateSetting"] = False, ["keepOnDialogOpen"] = True, ["isFirstPublish"] = False, ["publishAction"], ["statusFetchFailed"] = True}]
       13 GETIMPORT                        R2 K16 [Enum.StudioCloseMode.None]
       15 SETTABLEKS                       R2 R1 K4 ["closeMode"]
       17 GETUPVAL                         R2 1
       18 GETTABLEKS                       R2 R2 K17 ["PublishAction"]
       20 GETTABLEKS                       R2 R2 K18 ["Publish"]
       22 SETTABLEKS                       R2 R1 K11 ["publishAction"]
       24 RETURN                           R1 1
       25 LOADNIL                          R1
       26 RETURN                           R1 1
       27 GETTABLEKS                       R1 R0 K19 ["hasPublishedVersion"]
       29 JUMPIF                           R1 ; [+13]
       30 DUPTABLE                         R1 K20 [{["closeMode"], ["teamCreateEnabled"] = False, ["useTeamCreateSetting"] = False, ["keepOnDialogOpen"] = True, ["isFirstPublish"] = True, ["publishAction"]}]
       31 GETIMPORT                        R2 K16 [Enum.StudioCloseMode.None]
       33 SETTABLEKS                       R2 R1 K4 ["closeMode"]
       35 GETUPVAL                         R2 1
       36 GETTABLEKS                       R2 R2 K17 ["PublishAction"]
       38 GETTABLEKS                       R2 R2 K18 ["Publish"]
       40 SETTABLEKS                       R2 R1 K11 ["publishAction"]
       42 RETURN                           R1 1
       43 GETTABLEKS                       R1 R0 K3 ["isExperimentActive"]
       45 JUMPIFNOT                        R1 ; [+50]
       46 LOADNIL                          R1
       47 LOADB                            R2 0
       48 GETTABLEKS                       R4 R0 K21 ["gameConfig"]
       50 FASTCALL1                        TYPE R4 ; [+2]
       51 GETIMPORT                        R3 K23 [type]
       53 CALL                             R3 1 1
       54 JUMPIFNOTEQKS                    R3 K24 ["table"] ; [+23]
       56 GETUPVAL                         R3 2
       57 CALL                             R3 0 1
       58 JUMPIFNOT                        R3 ; [+10]
       59 GETUPVAL                         R3 3
       60 GETTABLEKS                       R3 R3 K25 ["audiencesIncludePublic"]
       62 GETTABLEKS                       R4 R0 K21 ["gameConfig"]
       64 GETTABLEKS                       R4 R4 K26 ["audiences"]
       66 CALL                             R3 1 1
       67 MOVE                             R1 R3
       68 JUMP                             ; [+10]
       69 GETTABLEKS                       R3 R0 K21 ["gameConfig"]
       71 GETTABLEKS                       R3 R3 K27 ["privacyType"]
       73 JUMPIFEQKS                       R3 K28 ["Public"] ; [+2]
       75 LOADB                            R1 0 +1
       76 LOADB                            R1 1
       77 JUMP                             ; [+1]
       78 LOADB                            R2 1
       79 DUPTABLE                         R3 K30 [{["closeMode"], ["teamCreateEnabled"] = False, ["useTeamCreateSetting"] = False, ["keepOnDialogOpen"] = True, ["isFirstPublish"] = False, ["isPublic"], ["publishAction"], ["statusFetchFailed"]}]
       80 GETIMPORT                        R4 K16 [Enum.StudioCloseMode.None]
       82 SETTABLEKS                       R4 R3 K4 ["closeMode"]
       84 SETTABLEKS                       R1 R3 K29 ["isPublic"]
       86 GETUPVAL                         R4 1
       87 GETTABLEKS                       R4 R4 K17 ["PublishAction"]
       89 GETTABLEKS                       R4 R4 K18 ["Publish"]
       91 SETTABLEKS                       R4 R3 K11 ["publishAction"]
       93 SETTABLEKS                       R2 R3 K2 ["statusFetchFailed"]
       95 RETURN                           R3 1
       96 LOADNIL                          R1
       97 RETURN                           R1 1

PROTO_1:
        0 MOVE                             R2 R0
        1 JUMPIFNOT                        R2 ; [+4]
        2 JUMPIFEQKN                       R1 K0 [0] ; [+2]
        4 LOADB                            R2 0 +1
        5 LOADB                            R2 1
        6 RETURN                           R2 1

PROTO_2:
        0 GETUPVAL                         R2 0
        1 CALL                             R2 0 -1
        2 FASTCALL                         ASSERT ; [+2]
        3 GETIMPORT                        R1 K1 [assert]
        5 CALL                             R1 -1 0
        6 GETUPVAL                         R1 1
        7 CALL                             R1 0 1
        8 LOADN                            R2 0
        9 JUMPIFNOTLE                      R1 R2 ; [+3]
       11 LOADNIL                          R2
       12 RETURN                           R2 1
       13 LOADN                            R2 0
       14 JUMPIFNOTLE                      R0 R2 ; [+3]
       16 LOADNIL                          R2
       17 RETURN                           R2 1
       18 MODK                             R2 R0 K2 [100]
       19 JUMPIFNOTLT                      R2 R1 ; [+7]
       21 GETUPVAL                         R2 2
       22 GETTABLEKS                       R2 R2 K3 ["DontShowAgainVariant"]
       24 GETTABLEKS                       R2 R2 K4 ["Treatment"]
       26 RETURN                           R2 1
       27 GETUPVAL                         R2 2
       28 GETTABLEKS                       R2 R2 K3 ["DontShowAgainVariant"]
       30 GETTABLEKS                       R2 R2 K5 ["Control"]
       32 RETURN                           R2 1

PROTO_3:
        0 GETUPVAL                         R0 0
        1 LOADB                            R2 0
        2 NAMECALL                         R0 R0 K0 ["GenerateGUID"]
        4 CALL                             R0 2 -1
        5 RETURN                           R0 -1

PROTO_4:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["reportFirstPublishFlow"]
        3 LOADK                            R3 K1 ["FirstPublishDialogOpened"]
        4 DUPTABLE                         R4 K6 [{"funnelId", "showGameSelect", "originPlaceId", "originUniverseId"}]
        5 SETTABLEKS                       R0 R4 K2 ["funnelId"]
        7 SETTABLEKS                       R1 R4 K3 ["showGameSelect"]
        9 GETIMPORT                        R5 K8 [game]
       11 GETTABLEKS                       R5 R5 K9 ["PlaceId"]
       13 SETTABLEKS                       R5 R4 K4 ["originPlaceId"]
       15 GETIMPORT                        R5 K8 [game]
       17 GETTABLEKS                       R5 R5 K10 ["GameId"]
       19 SETTABLEKS                       R5 R4 K5 ["originUniverseId"]
       21 CALL                             R2 2 0
       22 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R4 0
        1 GETTABLEKS                       R4 R4 K0 ["reportFirstPublishFlow"]
        3 LOADK                            R5 K1 ["FirstPublishFinished"]
        4 DUPTABLE                         R6 K7 [{"funnelId", "success", "outcome", "destinationPlaceId", "destinationUniverseId"}]
        5 SETTABLEKS                       R0 R6 K2 ["funnelId"]
        7 SETTABLEKS                       R1 R6 K3 ["success"]
        9 MOVE                             R7 R3
       10 JUMPIF                           R7 ; [+4]
       11 JUMPIFNOT                        R1 ; [+2]
       12 LOADK                            R7 K3 ["success"]
       13 JUMP                             ; [+1]
       14 LOADK                            R7 K8 ["failure"]
       15 SETTABLEKS                       R7 R6 K4 ["outcome"]
       17 JUMPIFNOT                        R1 ; [+5]
       18 GETIMPORT                        R7 K10 [game]
       20 GETTABLEKS                       R7 R7 K11 ["PlaceId"]
       22 JUMP                             ; [+1]
       23 LOADNIL                          R7
       24 SETTABLEKS                       R7 R6 K5 ["destinationPlaceId"]
       26 SETTABLEKS                       R2 R6 K6 ["destinationUniverseId"]
       28 CALL                             R4 2 0
       29 RETURN                           R0 0

PROTO_6:
        0 GETTABLEKS                       R1 R0 K0 ["publishStatusPanel"]
        2 DUPTABLE                         R3 K6 [{"universeId", "onClose", "showDontShowAgain", "entryPoint", "dontShowAgainVariant"}]
        3 GETTABLEKS                       R4 R0 K1 ["universeId"]
        5 SETTABLEKS                       R4 R3 K1 ["universeId"]
        7 GETTABLEKS                       R4 R0 K2 ["onClose"]
        9 SETTABLEKS                       R4 R3 K2 ["onClose"]
       11 GETUPVAL                         R5 0
       12 CALL                             R5 0 1
       13 JUMPIFNOT                        R5 ; [+3]
       14 GETTABLEKS                       R4 R0 K3 ["showDontShowAgain"]
       16 JUMP                             ; [+1]
       17 LOADNIL                          R4
       18 SETTABLEKS                       R4 R3 K3 ["showDontShowAgain"]
       20 GETUPVAL                         R5 0
       21 CALL                             R5 0 1
       22 JUMPIFNOT                        R5 ; [+3]
       23 GETTABLEKS                       R4 R0 K4 ["entryPoint"]
       25 JUMP                             ; [+1]
       26 LOADNIL                          R4
       27 SETTABLEKS                       R4 R3 K4 ["entryPoint"]
       29 GETUPVAL                         R5 0
       30 CALL                             R5 0 1
       31 JUMPIFNOT                        R5 ; [+9]
       32 GETUPVAL                         R4 1
       33 GETTABLEKS                       R4 R4 K7 ["getDontShowAgainVariant"]
       35 GETUPVAL                         R5 2
       36 NAMECALL                         R5 R5 K8 ["GetUserId"]
       38 CALL                             R5 1 -1
       39 CALL                             R4 -1 1
       40 JUMP                             ; [+1]
       41 LOADNIL                          R4
       42 SETTABLEKS                       R4 R3 K5 ["dontShowAgainVariant"]
       44 NAMECALL                         R1 R1 K9 ["open"]
       46 CALL                             R1 2 1
       47 GETUPVAL                         R2 3
       48 GETTABLEKS                       R2 R2 K10 ["reportFirstPublishFlow"]
       50 LOADK                            R3 K11 ["PublishStatusOpenResult"]
       51 DUPTABLE                         R4 K16 [{"funnelId", "source", "opened", "requestedUniverseId"}]
       52 GETTABLEKS                       R5 R0 K12 ["funnelId"]
       54 SETTABLEKS                       R5 R4 K12 ["funnelId"]
       56 GETTABLEKS                       R5 R0 K13 ["source"]
       58 SETTABLEKS                       R5 R4 K13 ["source"]
       60 SETTABLEKS                       R1 R4 K14 ["opened"]
       62 GETTABLEKS                       R5 R0 K1 ["universeId"]
       64 JUMPIF                           R5 ; [+4]
       65 GETIMPORT                        R5 K18 [game]
       67 GETTABLEKS                       R5 R5 K19 ["GameId"]
       69 SETTABLEKS                       R5 R4 K15 ["requestedUniverseId"]
       71 CALL                             R2 2 0
       72 RETURN                           R1 1

PROTO_7:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+1]
        2 RETURN                           R0 0
        3 LOADB                            R0 1
        4 SETUPVAL                         R0 0
        5 GETUPVAL                         R0 1
        6 GETTABLEKS                       R0 R0 K0 ["studioPublishService"]
        8 GETUPVAL                         R2 1
        9 GETTABLEKS                       R2 R2 K1 ["closeMode"]
       11 NAMECALL                         R0 R0 K2 ["CloseAfterPublish"]
       13 CALL                             R0 2 0
       14 GETUPVAL                         R0 1
       15 GETTABLEKS                       R0 R0 K3 ["teamCreateEnabled"]
       17 JUMPIFNOT                        R0 ; [+6]
       18 GETUPVAL                         R0 1
       19 GETTABLEKS                       R0 R0 K0 ["studioPublishService"]
       21 NAMECALL                         R0 R0 K4 ["PublishThenTurnOnTeamCreate"]
       23 CALL                             R0 1 0
       24 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOT                        R1 ; [+18]
        2 GETUPVAL                         R1 1
        3 GETTABLEKS                       R1 R1 K0 ["reportPublishModalAutoOpenDecision"]
        5 DUPTABLE                         R2 K5 [{"universeId", "arm", "publishAction", "decision"}]
        6 GETUPVAL                         R3 2
        7 GETTABLEKS                       R3 R3 K1 ["universeId"]
        9 SETTABLEKS                       R3 R2 K1 ["universeId"]
       11 GETUPVAL                         R3 0
       12 SETTABLEKS                       R3 R2 K2 ["arm"]
       14 GETUPVAL                         R3 3
       15 SETTABLEKS                       R3 R2 K3 ["publishAction"]
       17 SETTABLEKS                       R0 R2 K4 ["decision"]
       19 CALL                             R1 1 0
       20 RETURN                           R0 0

PROTO_9:
        0 LOADB                            R1 0
        1 NEWCLOSURE                       R2 P0
        2 CAPTURE                          REF R1
        3 CAPTURE                          VAL R0
        4 GETTABLEKS                       R3 R0 K0 ["closeSaveDialog"]
        6 CALL                             R3 0 0
        7 GETUPVAL                         R3 0
        8 CALL                             R3 0 1
        9 JUMPIF                           R3 ; [+40]
       10 GETUPVAL                         R3 1
       11 GETTABLEKS                       R3 R3 K1 ["openPublishStatus"]
       13 DUPTABLE                         R4 K10 [{["publishStatusPanel"], ["universeId"], ["onClose"], ["entryPoint"] = , ["funnelId"], ["source"] = "autoAfterFirstPublish"}]
       14 GETTABLEKS                       R5 R0 K2 ["publishStatusPanel"]
       16 SETTABLEKS                       R5 R4 K2 ["publishStatusPanel"]
       18 GETTABLEKS                       R5 R0 K3 ["universeId"]
       20 SETTABLEKS                       R5 R4 K3 ["universeId"]
       22 SETTABLEKS                       R2 R4 K4 ["onClose"]
       24 GETTABLEKS                       R5 R0 K7 ["funnelId"]
       26 SETTABLEKS                       R5 R4 K7 ["funnelId"]
       28 CALL                             R3 1 1
       29 JUMPIF                           R3 ; [+18]
       30 JUMPIFNOT                        R1 ; [+1]
       31 JUMP                             ; [+16]
       32 LOADB                            R1 1
       33 GETTABLEKS                       R4 R0 K11 ["studioPublishService"]
       35 GETTABLEKS                       R6 R0 K12 ["closeMode"]
       37 NAMECALL                         R4 R4 K13 ["CloseAfterPublish"]
       39 CALL                             R4 2 0
       40 GETTABLEKS                       R4 R0 K14 ["teamCreateEnabled"]
       42 JUMPIFNOT                        R4 ; [+5]
       43 GETTABLEKS                       R4 R0 K11 ["studioPublishService"]
       45 NAMECALL                         R4 R4 K15 ["PublishThenTurnOnTeamCreate"]
       47 CALL                             R4 1 0
       48 CLOSEUPVALS                      R1
       49 RETURN                           R3 1
       50 GETUPVAL                         R3 1
       51 GETTABLEKS                       R3 R3 K16 ["getDontShowAgainVariant"]
       53 GETUPVAL                         R4 2
       54 NAMECALL                         R4 R4 K17 ["GetUserId"]
       56 CALL                             R4 1 -1
       57 CALL                             R3 -1 1
       58 GETUPVAL                         R5 3
       59 GETTABLEKS                       R5 R5 K18 ["DontShowAgainVariant"]
       61 GETTABLEKS                       R5 R5 K19 ["Treatment"]
       63 JUMPIFEQ                         R3 R5 ; [+2]
       65 LOADB                            R4 0 +1
       66 LOADB                            R4 1
       67 GETTABLEKS                       R5 R0 K20 ["isFirstPublish"]
       69 GETTABLEKS                       R6 R0 K21 ["publishAction"]
       71 NEWCLOSURE                       R7 P1
       72 CAPTURE                          VAL R3
       73 CAPTURE                          UPVAL U4
       74 CAPTURE                          VAL R0
       75 CAPTURE                          VAL R6
       76 JUMPIF                           R5 ; [+45]
       77 GETTABLEKS                       R8 R0 K22 ["statusFetchFailed"]
       79 JUMPIFNOT                        R8 ; [+42]
       80 GETUPVAL                         R8 3
       81 GETTABLEKS                       R8 R8 K23 ["AutoOpenDecision"]
       83 GETTABLEKS                       R8 R8 K24 ["Error"]
       85 JUMPIFNOT                        R3 ; [+15]
       86 GETUPVAL                         R9 4
       87 GETTABLEKS                       R9 R9 K25 ["reportPublishModalAutoOpenDecision"]
       89 DUPTABLE                         R10 K28 [{"universeId", "arm", "publishAction", "decision"}]
       90 GETTABLEKS                       R11 R0 K3 ["universeId"]
       92 SETTABLEKS                       R11 R10 K3 ["universeId"]
       94 SETTABLEKS                       R3 R10 K26 ["arm"]
       96 SETTABLEKS                       R6 R10 K21 ["publishAction"]
       98 SETTABLEKS                       R8 R10 K27 ["decision"]
      100 CALL                             R9 1 0
      101 JUMPIFNOT                        R1 ; [+1]
      102 JUMP                             ; [+16]
      103 LOADB                            R1 1
      104 GETTABLEKS                       R8 R0 K11 ["studioPublishService"]
      106 GETTABLEKS                       R10 R0 K12 ["closeMode"]
      108 NAMECALL                         R8 R8 K13 ["CloseAfterPublish"]
      110 CALL                             R8 2 0
      111 GETTABLEKS                       R8 R0 K14 ["teamCreateEnabled"]
      113 JUMPIFNOT                        R8 ; [+5]
      114 GETTABLEKS                       R8 R0 K11 ["studioPublishService"]
      116 NAMECALL                         R8 R8 K15 ["PublishThenTurnOnTeamCreate"]
      118 CALL                             R8 1 0
      119 LOADB                            R8 0
      120 CLOSEUPVALS                      R1
      121 RETURN                           R8 1
      122 JUMPIF                           R5 ; [+45]
      123 GETTABLEKS                       R8 R0 K29 ["isPublic"]
      125 JUMPIFNOT                        R8 ; [+42]
      126 GETUPVAL                         R8 3
      127 GETTABLEKS                       R8 R8 K23 ["AutoOpenDecision"]
      129 GETTABLEKS                       R8 R8 K30 ["SkippedPublic"]
      131 JUMPIFNOT                        R3 ; [+15]
      132 GETUPVAL                         R9 4
      133 GETTABLEKS                       R9 R9 K25 ["reportPublishModalAutoOpenDecision"]
      135 DUPTABLE                         R10 K28 [{"universeId", "arm", "publishAction", "decision"}]
      136 GETTABLEKS                       R11 R0 K3 ["universeId"]
      138 SETTABLEKS                       R11 R10 K3 ["universeId"]
      140 SETTABLEKS                       R3 R10 K26 ["arm"]
      142 SETTABLEKS                       R6 R10 K21 ["publishAction"]
      144 SETTABLEKS                       R8 R10 K27 ["decision"]
      146 CALL                             R9 1 0
      147 JUMPIFNOT                        R1 ; [+1]
      148 JUMP                             ; [+16]
      149 LOADB                            R1 1
      150 GETTABLEKS                       R8 R0 K11 ["studioPublishService"]
      152 GETTABLEKS                       R10 R0 K12 ["closeMode"]
      154 NAMECALL                         R8 R8 K13 ["CloseAfterPublish"]
      156 CALL                             R8 2 0
      157 GETTABLEKS                       R8 R0 K14 ["teamCreateEnabled"]
      159 JUMPIFNOT                        R8 ; [+5]
      160 GETTABLEKS                       R8 R0 K11 ["studioPublishService"]
      162 NAMECALL                         R8 R8 K15 ["PublishThenTurnOnTeamCreate"]
      164 CALL                             R8 1 0
      165 LOADB                            R8 0
      166 CLOSEUPVALS                      R1
      167 RETURN                           R8 1
      168 JUMPIF                           R5 ; [+43]
      169 JUMPIF                           R4 ; [+42]
      170 GETUPVAL                         R8 3
      171 GETTABLEKS                       R8 R8 K23 ["AutoOpenDecision"]
      173 GETTABLEKS                       R8 R8 K31 ["ControlNoPopup"]
      175 JUMPIFNOT                        R3 ; [+15]
      176 GETUPVAL                         R9 4
      177 GETTABLEKS                       R9 R9 K25 ["reportPublishModalAutoOpenDecision"]
      179 DUPTABLE                         R10 K28 [{"universeId", "arm", "publishAction", "decision"}]
      180 GETTABLEKS                       R11 R0 K3 ["universeId"]
      182 SETTABLEKS                       R11 R10 K3 ["universeId"]
      184 SETTABLEKS                       R3 R10 K26 ["arm"]
      186 SETTABLEKS                       R6 R10 K21 ["publishAction"]
      188 SETTABLEKS                       R8 R10 K27 ["decision"]
      190 CALL                             R9 1 0
      191 JUMPIFNOT                        R1 ; [+1]
      192 JUMP                             ; [+16]
      193 LOADB                            R1 1
      194 GETTABLEKS                       R8 R0 K11 ["studioPublishService"]
      196 GETTABLEKS                       R10 R0 K12 ["closeMode"]
      198 NAMECALL                         R8 R8 K13 ["CloseAfterPublish"]
      200 CALL                             R8 2 0
      201 GETTABLEKS                       R8 R0 K14 ["teamCreateEnabled"]
      203 JUMPIFNOT                        R8 ; [+5]
      204 GETTABLEKS                       R8 R0 K11 ["studioPublishService"]
      206 NAMECALL                         R8 R8 K15 ["PublishThenTurnOnTeamCreate"]
      208 CALL                             R8 1 0
      209 LOADB                            R8 0
      210 CLOSEUPVALS                      R1
      211 RETURN                           R8 1
      212 JUMPIFNOT                        R4 ; [+50]
      213 GETTABLEKS                       R8 R0 K2 ["publishStatusPanel"]
      215 GETTABLEKS                       R10 R0 K3 ["universeId"]
      217 NAMECALL                         R8 R8 K32 ["getDoNotShowAgain"]
      219 CALL                             R8 2 1
      220 JUMPIFNOT                        R8 ; [+42]
      221 GETUPVAL                         R8 3
      222 GETTABLEKS                       R8 R8 K23 ["AutoOpenDecision"]
      224 GETTABLEKS                       R8 R8 K33 ["SkippedDontShow"]
      226 JUMPIFNOT                        R3 ; [+15]
      227 GETUPVAL                         R9 4
      228 GETTABLEKS                       R9 R9 K25 ["reportPublishModalAutoOpenDecision"]
      230 DUPTABLE                         R10 K28 [{"universeId", "arm", "publishAction", "decision"}]
      231 GETTABLEKS                       R11 R0 K3 ["universeId"]
      233 SETTABLEKS                       R11 R10 K3 ["universeId"]
      235 SETTABLEKS                       R3 R10 K26 ["arm"]
      237 SETTABLEKS                       R6 R10 K21 ["publishAction"]
      239 SETTABLEKS                       R8 R10 K27 ["decision"]
      241 CALL                             R9 1 0
      242 JUMPIFNOT                        R1 ; [+1]
      243 JUMP                             ; [+16]
      244 LOADB                            R1 1
      245 GETTABLEKS                       R8 R0 K11 ["studioPublishService"]
      247 GETTABLEKS                       R10 R0 K12 ["closeMode"]
      249 NAMECALL                         R8 R8 K13 ["CloseAfterPublish"]
      251 CALL                             R8 2 0
      252 GETTABLEKS                       R8 R0 K14 ["teamCreateEnabled"]
      254 JUMPIFNOT                        R8 ; [+5]
      255 GETTABLEKS                       R8 R0 K11 ["studioPublishService"]
      257 NAMECALL                         R8 R8 K15 ["PublishThenTurnOnTeamCreate"]
      259 CALL                             R8 1 0
      260 LOADB                            R8 0
      261 CLOSEUPVALS                      R1
      262 RETURN                           R8 1
      263 JUMPIF                           R5 ; [+62]
      264 GETTABLEKS                       R8 R0 K2 ["publishStatusPanel"]
      266 GETTABLEKS                       R10 R0 K3 ["universeId"]
      268 NAMECALL                         R8 R8 K34 ["getLastAutoOpenedAt"]
      270 CALL                             R8 2 1
      271 GETUPVAL                         R9 5
      272 CALL                             R9 0 1
      273 JUMPIFEQKNIL                     R8 ; [+52]
      275 GETIMPORT                        R11 K37 [os.time]
      277 CALL                             R11 0 1
      278 SUB                              R10 R11 R8
      279 LOADN                            R11 0
      280 JUMPIFNOTLE                      R11 R10 ; [+45]
      282 JUMPIFNOTLT                      R10 R9 ; [+43]
      284 GETUPVAL                         R11 3
      285 GETTABLEKS                       R11 R11 K23 ["AutoOpenDecision"]
      287 GETTABLEKS                       R11 R11 K38 ["SkippedCooldown"]
      289 JUMPIFNOT                        R3 ; [+15]
      290 GETUPVAL                         R12 4
      291 GETTABLEKS                       R12 R12 K25 ["reportPublishModalAutoOpenDecision"]
      293 DUPTABLE                         R13 K28 [{"universeId", "arm", "publishAction", "decision"}]
      294 GETTABLEKS                       R14 R0 K3 ["universeId"]
      296 SETTABLEKS                       R14 R13 K3 ["universeId"]
      298 SETTABLEKS                       R3 R13 K26 ["arm"]
      300 SETTABLEKS                       R6 R13 K21 ["publishAction"]
      302 SETTABLEKS                       R11 R13 K27 ["decision"]
      304 CALL                             R12 1 0
      305 JUMPIFNOT                        R1 ; [+1]
      306 JUMP                             ; [+16]
      307 LOADB                            R1 1
      308 GETTABLEKS                       R11 R0 K11 ["studioPublishService"]
      310 GETTABLEKS                       R13 R0 K12 ["closeMode"]
      312 NAMECALL                         R11 R11 K13 ["CloseAfterPublish"]
      314 CALL                             R11 2 0
      315 GETTABLEKS                       R11 R0 K14 ["teamCreateEnabled"]
      317 JUMPIFNOT                        R11 ; [+5]
      318 GETTABLEKS                       R11 R0 K11 ["studioPublishService"]
      320 NAMECALL                         R11 R11 K15 ["PublishThenTurnOnTeamCreate"]
      322 CALL                             R11 1 0
      323 LOADB                            R11 0
      324 CLOSEUPVALS                      R1
      325 RETURN                           R11 1
      326 GETUPVAL                         R8 1
      327 GETTABLEKS                       R8 R8 K1 ["openPublishStatus"]
      329 DUPTABLE                         R9 K40 [{"publishStatusPanel", "universeId", "onClose", "showDontShowAgain", "entryPoint", "funnelId", "source"}]
      330 GETTABLEKS                       R10 R0 K2 ["publishStatusPanel"]
      332 SETTABLEKS                       R10 R9 K2 ["publishStatusPanel"]
      334 GETTABLEKS                       R10 R0 K3 ["universeId"]
      336 SETTABLEKS                       R10 R9 K3 ["universeId"]
      338 SETTABLEKS                       R2 R9 K4 ["onClose"]
      340 SETTABLEKS                       R4 R9 K39 ["showDontShowAgain"]
      342 JUMPIFNOT                        R5 ; [+6]
      343 GETUPVAL                         R10 3
      344 GETTABLEKS                       R10 R10 K41 ["EntryPoint"]
      346 GETTABLEKS                       R10 R10 K42 ["FirstPublish"]
      348 JUMP                             ; [+5]
      349 GETUPVAL                         R10 3
      350 GETTABLEKS                       R10 R10 K41 ["EntryPoint"]
      352 GETTABLEKS                       R10 R10 K43 ["FollowupPublish"]
      354 SETTABLEKS                       R10 R9 K5 ["entryPoint"]
      356 GETTABLEKS                       R10 R0 K7 ["funnelId"]
      358 SETTABLEKS                       R10 R9 K7 ["funnelId"]
      360 JUMPIFNOT                        R5 ; [+2]
      361 LOADK                            R10 K9 ["autoAfterFirstPublish"]
      362 JUMP                             ; [+1]
      363 LOADK                            R10 K44 ["autoAfterFollowupPublish"]
      364 SETTABLEKS                       R10 R9 K8 ["source"]
      366 CALL                             R8 1 1
      367 JUMPIFNOT                        R8 ; [+40]
      368 JUMPIFNOT                        R4 ; [+10]
      369 GETTABLEKS                       R9 R0 K2 ["publishStatusPanel"]
      371 GETTABLEKS                       R11 R0 K3 ["universeId"]
      373 GETIMPORT                        R12 K37 [os.time]
      375 CALL                             R12 0 -1
      376 NAMECALL                         R9 R9 K45 ["setLastAutoOpenedAt"]
      378 CALL                             R9 -1 0
      379 JUMPIFNOT                        R5 ; [+6]
      380 GETUPVAL                         R9 3
      381 GETTABLEKS                       R9 R9 K23 ["AutoOpenDecision"]
      383 GETTABLEKS                       R9 R9 K46 ["ShownFirstPublish"]
      385 JUMP                             ; [+5]
      386 GETUPVAL                         R9 3
      387 GETTABLEKS                       R9 R9 K23 ["AutoOpenDecision"]
      389 GETTABLEKS                       R9 R9 K47 ["ShownFollowupPublish"]
      391 JUMPIFNOT                        R3 ; [+55]
      392 GETUPVAL                         R10 4
      393 GETTABLEKS                       R10 R10 K25 ["reportPublishModalAutoOpenDecision"]
      395 DUPTABLE                         R11 K28 [{"universeId", "arm", "publishAction", "decision"}]
      396 GETTABLEKS                       R12 R0 K3 ["universeId"]
      398 SETTABLEKS                       R12 R11 K3 ["universeId"]
      400 SETTABLEKS                       R3 R11 K26 ["arm"]
      402 SETTABLEKS                       R6 R11 K21 ["publishAction"]
      404 SETTABLEKS                       R9 R11 K27 ["decision"]
      406 CALL                             R10 1 0
      407 JUMP                             ; [+39]
      408 GETUPVAL                         R9 3
      409 GETTABLEKS                       R9 R9 K23 ["AutoOpenDecision"]
      411 GETTABLEKS                       R9 R9 K24 ["Error"]
      413 JUMPIFNOT                        R3 ; [+15]
      414 GETUPVAL                         R10 4
      415 GETTABLEKS                       R10 R10 K25 ["reportPublishModalAutoOpenDecision"]
      417 DUPTABLE                         R11 K28 [{"universeId", "arm", "publishAction", "decision"}]
      418 GETTABLEKS                       R12 R0 K3 ["universeId"]
      420 SETTABLEKS                       R12 R11 K3 ["universeId"]
      422 SETTABLEKS                       R3 R11 K26 ["arm"]
      424 SETTABLEKS                       R6 R11 K21 ["publishAction"]
      426 SETTABLEKS                       R9 R11 K27 ["decision"]
      428 CALL                             R10 1 0
      429 JUMPIFNOT                        R1 ; [+1]
      430 JUMP                             ; [+16]
      431 LOADB                            R1 1
      432 GETTABLEKS                       R9 R0 K11 ["studioPublishService"]
      434 GETTABLEKS                       R11 R0 K12 ["closeMode"]
      436 NAMECALL                         R9 R9 K13 ["CloseAfterPublish"]
      438 CALL                             R9 2 0
      439 GETTABLEKS                       R9 R0 K14 ["teamCreateEnabled"]
      441 JUMPIFNOT                        R9 ; [+5]
      442 GETTABLEKS                       R9 R0 K11 ["studioPublishService"]
      444 NAMECALL                         R9 R9 K15 ["PublishThenTurnOnTeamCreate"]
      446 CALL                             R9 1 0
      447 CLOSEUPVALS                      R1
      448 RETURN                           R8 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["HttpService"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K1 [game]
        9 LOADK                            R3 K4 ["StudioService"]
       10 NAMECALL                         R1 R1 K3 ["GetService"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K6 [script]
       15 GETTABLEKS                       R2 R2 K7 ["Parent"]
       17 GETTABLEKS                       R2 R2 K7 ["Parent"]
       19 GETTABLEKS                       R2 R2 K7 ["Parent"]
       21 GETIMPORT                        R3 K9 [require]
       23 GETTABLEKS                       R4 R2 K10 ["Src"]
       25 GETTABLEKS                       R4 R4 K11 ["Util"]
       27 GETTABLEKS                       R4 R4 K12 ["Analytics"]
       29 CALL                             R3 1 1
       30 GETIMPORT                        R4 K9 [require]
       32 GETTABLEKS                       R5 R2 K10 ["Src"]
       34 GETTABLEKS                       R5 R5 K11 ["Util"]
       36 GETTABLEKS                       R5 R5 K13 ["AudienceUtils"]
       38 CALL                             R4 1 1
       39 GETIMPORT                        R5 K9 [require]
       41 GETTABLEKS                       R6 R2 K10 ["Src"]
       43 GETTABLEKS                       R6 R6 K11 ["Util"]
       45 GETTABLEKS                       R6 R6 K14 ["PublishStatusInfo"]
       47 CALL                             R5 1 1
       48 GETIMPORT                        R6 K9 [require]
       50 GETTABLEKS                       R7 R2 K10 ["Src"]
       52 GETTABLEKS                       R7 R7 K15 ["Flags"]
       54 GETTABLEKS                       R7 R7 K16 ["getFFlagPublishPlaceAsAudiencesReplacement"]
       56 CALL                             R6 1 1
       57 GETIMPORT                        R7 K9 [require]
       59 GETTABLEKS                       R8 R2 K10 ["Src"]
       61 GETTABLEKS                       R8 R8 K15 ["Flags"]
       63 GETTABLEKS                       R8 R8 K17 ["getFFlagSTUDIOPLAT45880PublishStatusDontShowAgain"]
       65 CALL                             R7 1 1
       66 GETIMPORT                        R8 K9 [require]
       68 GETTABLEKS                       R9 R2 K10 ["Src"]
       70 GETTABLEKS                       R9 R9 K15 ["Flags"]
       72 GETTABLEKS                       R9 R9 K18 ["getFIntSTUDIOPLAT45880PublishStatusAutoOpenCooldownSeconds"]
       74 CALL                             R8 1 1
       75 GETIMPORT                        R9 K9 [require]
       77 GETTABLEKS                       R10 R2 K10 ["Src"]
       79 GETTABLEKS                       R10 R10 K15 ["Flags"]
       81 GETTABLEKS                       R10 R10 K19 ["getFIntSTUDIOPLAT45880PublishStatusDontShowAgainRolloutPercent"]
       83 CALL                             R9 1 1
       84 NEWTABLE                         R10 8 0
       86 DUPCLOSURE                       R11 K20 [PROTO_0]
       87 CAPTURE                          VAL R7
       88 CAPTURE                          VAL R5
       89 CAPTURE                          VAL R6
       90 CAPTURE                          VAL R4
       91 SETTABLEKS                       R11 R10 K21 ["buildPendingPublishStatus"]
       93 DUPCLOSURE                       R11 K22 [PROTO_1]
       94 SETTABLEKS                       R11 R10 K23 ["isFirstPublish"]
       96 DUPCLOSURE                       R11 K24 [PROTO_2]
       97 CAPTURE                          VAL R7
       98 CAPTURE                          VAL R9
       99 CAPTURE                          VAL R5
      100 SETTABLEKS                       R11 R10 K25 ["getDontShowAgainVariant"]
      102 DUPCLOSURE                       R11 K26 [PROTO_3]
      103 CAPTURE                          VAL R0
      104 SETTABLEKS                       R11 R10 K27 ["createFunnelId"]
      106 DUPCLOSURE                       R11 K28 [PROTO_4]
      107 CAPTURE                          VAL R3
      108 SETTABLEKS                       R11 R10 K29 ["reportDialogOpened"]
      110 DUPCLOSURE                       R11 K30 [PROTO_5]
      111 CAPTURE                          VAL R3
      112 SETTABLEKS                       R11 R10 K31 ["reportFinished"]
      114 DUPCLOSURE                       R11 K32 [PROTO_6]
      115 CAPTURE                          VAL R7
      116 CAPTURE                          VAL R10
      117 CAPTURE                          VAL R1
      118 CAPTURE                          VAL R3
      119 SETTABLEKS                       R11 R10 K33 ["openPublishStatus"]
      121 DUPCLOSURE                       R11 K34 [PROTO_9]
      122 CAPTURE                          VAL R7
      123 CAPTURE                          VAL R10
      124 CAPTURE                          VAL R1
      125 CAPTURE                          VAL R5
      126 CAPTURE                          VAL R3
      127 CAPTURE                          VAL R8
      128 SETTABLEKS                       R11 R10 K35 ["showPublishStatus"]
      130 RETURN                           R10 1
