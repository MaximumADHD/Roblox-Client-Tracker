PROTO_0:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["destroy"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 1
        2 JUMPIFNOT                        R0 ; [+27]
        3 GETUPVAL                         R0 1
        4 JUMPIFNOT                        R0 ; [+25]
        5 GETUPVAL                         R0 1
        6 GETTABLEKS                       R0 R0 K0 ["funnelId"]
        8 JUMPIFNOT                        R0 ; [+21]
        9 GETUPVAL                         R0 2
       10 NAMECALL                         R0 R0 K1 ["getState"]
       12 CALL                             R0 1 1
       13 GETTABLEKS                       R0 R0 K2 ["PublishedPlace"]
       15 GETTABLEKS                       R0 R0 K3 ["isPublishing"]
       17 JUMPIF                           R0 ; [+12]
       18 GETUPVAL                         R0 3
       19 GETTABLEKS                       R0 R0 K4 ["reportFinished"]
       21 GETUPVAL                         R1 1
       22 GETTABLEKS                       R1 R1 K0 ["funnelId"]
       24 LOADB                            R2 0
       25 LOADNIL                          R3
       26 LOADK                            R4 K5 ["cancelled"]
       27 CALL                             R0 4 0
       28 LOADNIL                          R0
       29 SETUPVAL                         R0 1
       30 GETUPVAL                         R0 4
       31 JUMPIFNOT                        R0 ; [+10]
       32 GETUPVAL                         R0 5
       33 GETTABLEKS                       R0 R0 K6 ["unmount"]
       35 GETUPVAL                         R1 4
       36 CALL                             R0 1 0
       37 GETUPVAL                         R0 6
       38 CALL                             R0 0 1
       39 JUMPIFNOT                        R0 ; [+2]
       40 LOADNIL                          R0
       41 SETUPVAL                         R0 4
       42 GETUPVAL                         R0 7
       43 LOADB                            R1 0
       44 SETTABLEKS                       R1 R0 K7 ["Enabled"]
       46 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R2 0
        1 CALL                             R2 0 1
        2 JUMPIF                           R2 ; [+1]
        3 RETURN                           R0 0
        4 GETUPVAL                         R2 1
        5 LOADNIL                          R3
        6 SETUPVAL                         R3 1
        7 JUMPIFNOT                        R2 ; [+11]
        8 GETTABLEKS                       R3 R2 K0 ["funnelId"]
       10 JUMPIFNOT                        R3 ; [+8]
       11 GETUPVAL                         R3 2
       12 GETTABLEKS                       R3 R3 K1 ["reportFinished"]
       14 GETTABLEKS                       R4 R2 K0 ["funnelId"]
       16 MOVE                             R5 R0
       17 MOVE                             R6 R1
       18 CALL                             R3 3 0
       19 JUMPIFNOT                        R0 ; [+3]
       20 JUMPIFNOT                        R2 ; [+2]
       21 GETUPVAL                         R3 3
       22 JUMPIF                           R3 ; [+1]
       23 RETURN                           R0 0
       24 GETUPVAL                         R4 4
       25 CALL                             R4 0 1
       26 JUMPIFNOT                        R4 ; [+7]
       27 GETTABLEKS                       R4 R2 K2 ["teamCreateEnabled"]
       29 JUMPIFEQKB                       R4 TRUE ; [+2]
       31 LOADB                            R3 0 +1
       32 LOADB                            R3 1
       33 JUMP                             ; [+17]
       34 GETTABLEKS                       R3 R2 K3 ["useTeamCreateSetting"]
       36 JUMPIFNOT                        R3 ; [+14]
       37 GETUPVAL                         R4 5
       38 NAMECALL                         R4 R4 K4 ["getState"]
       40 CALL                             R4 1 1
       41 GETTABLEKS                       R4 R4 K5 ["NewGameSettings"]
       43 GETTABLEKS                       R4 R4 K6 ["changed"]
       45 GETTABLEKS                       R4 R4 K2 ["teamCreateEnabled"]
       47 JUMPIFEQKB                       R4 TRUE ; [+2]
       49 LOADB                            R3 0 +1
       50 LOADB                            R3 1
       51 GETUPVAL                         R4 2
       52 GETTABLEKS                       R4 R4 K7 ["showPublishStatus"]
       54 DUPTABLE                         R5 K17 [{"publishStatusPanel", "studioPublishService", "universeId", "closeMode", "teamCreateEnabled", "closeSaveDialog", "funnelId", "isFirstPublish", "isPublic", "publishAction", "statusFetchFailed"}]
       55 GETUPVAL                         R6 3
       56 SETTABLEKS                       R6 R5 K8 ["publishStatusPanel"]
       58 GETUPVAL                         R6 6
       59 SETTABLEKS                       R6 R5 K9 ["studioPublishService"]
       61 SETTABLEKS                       R1 R5 K10 ["universeId"]
       63 GETTABLEKS                       R6 R2 K11 ["closeMode"]
       65 SETTABLEKS                       R6 R5 K11 ["closeMode"]
       67 SETTABLEKS                       R3 R5 K2 ["teamCreateEnabled"]
       69 GETUPVAL                         R6 7
       70 SETTABLEKS                       R6 R5 K12 ["closeSaveDialog"]
       72 GETTABLEKS                       R6 R2 K0 ["funnelId"]
       74 SETTABLEKS                       R6 R5 K0 ["funnelId"]
       76 GETUPVAL                         R7 8
       77 CALL                             R7 0 1
       78 JUMPIFNOT                        R7 ; [+3]
       79 GETTABLEKS                       R6 R2 K13 ["isFirstPublish"]
       81 JUMP                             ; [+1]
       82 LOADNIL                          R6
       83 SETTABLEKS                       R6 R5 K13 ["isFirstPublish"]
       85 GETUPVAL                         R7 8
       86 CALL                             R7 0 1
       87 JUMPIFNOT                        R7 ; [+3]
       88 GETTABLEKS                       R6 R2 K14 ["isPublic"]
       90 JUMP                             ; [+1]
       91 LOADNIL                          R6
       92 SETTABLEKS                       R6 R5 K14 ["isPublic"]
       94 GETUPVAL                         R7 8
       95 CALL                             R7 0 1
       96 JUMPIFNOT                        R7 ; [+3]
       97 GETTABLEKS                       R6 R2 K15 ["publishAction"]
       99 JUMP                             ; [+1]
      100 LOADNIL                          R6
      101 SETTABLEKS                       R6 R5 K15 ["publishAction"]
      103 GETUPVAL                         R7 8
      104 CALL                             R7 0 1
      105 JUMPIFNOT                        R7 ; [+3]
      106 GETTABLEKS                       R6 R2 K16 ["statusFetchFailed"]
      108 JUMP                             ; [+1]
      109 LOADNIL                          R6
      110 SETTABLEKS                       R6 R5 K16 ["statusFetchFailed"]
      112 CALL                             R4 1 0
      113 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+4]
        2 GETUPVAL                         R0 1
        3 NAMECALL                         R0 R0 K0 ["SaveOrPublishPlaceToRobloxIsCanceled"]
        5 CALL                             R0 1 0
        6 GETUPVAL                         R0 2
        7 CALL                             R0 0 0
        8 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["Name"]
        3 GETUPVAL                         R1 1
        4 CALL                             R1 0 1
        5 LOADN                            R2 0
        6 GETUPVAL                         R3 2
        7 CALL                             R3 0 1
        8 JUMPIFNOT                        R3 ; [+5]
        9 JUMPIFNOT                        R1 ; [+2]
       10 LOADN                            R3 90
       11 JUMP                             ; [+1]
       12 LOADN                            R3 114
       13 ADD                              R2 R2 R3
       14 GETUPVAL                         R3 3
       15 CALL                             R3 0 1
       16 JUMPIFNOT                        R3 ; [+1]
       17 ADDK                             R2 R2 K1 [65]
       18 GETUPVAL                         R3 4
       19 CALL                             R3 0 1
       20 JUMPIFNOT                        R3 ; [+1]
       21 ADDK                             R2 R2 K2 [85]
       22 JUMPIFNOT                        R1 ; [+3]
       23 GETUPVAL                         R3 5
       24 CALL                             R3 0 1
       25 JUMP                             ; [+1]
       26 LOADN                            R3 960
       27 JUMPIFNOT                        R1 ; [+3]
       28 GETUPVAL                         R5 6
       29 CALL                             R5 0 1
       30 JUMP                             ; [+1]
       31 LOADN                            R5 720
       32 SUB                              R4 R5 R2
       33 GETUPVAL                         R5 8
       34 MOVE                             R7 R0
       35 DUPTABLE                         R8 K10 [{["Size"], ["MinSize"], ["MaxSize"], ["Resizable"], ["Modal"], ["InitialEnabled"] = False}]
       36 GETIMPORT                        R9 K13 [Vector2.new]
       38 MOVE                             R10 R3
       39 MOVE                             R11 R4
       40 CALL                             R9 2 1
       41 SETTABLEKS                       R9 R8 K3 ["Size"]
       43 GETIMPORT                        R9 K13 [Vector2.new]
       45 LOADN                            R11 890
       46 FASTCALL2                        MATH_MIN R11 R3 ; [+4]
       48 MOVE                             R12 R3
       49 GETIMPORT                        R10 K16 [math.min]
       51 CALL                             R10 2 1
       52 SUBRK                            R12 K17 [550] R2
       53 FASTCALL2                        MATH_MIN R12 R4 ; [+4]
       55 MOVE                             R13 R4
       56 GETIMPORT                        R11 K16 [math.min]
       58 CALL                             R11 2 1
       59 CALL                             R9 2 1
       60 SETTABLEKS                       R9 R8 K4 ["MinSize"]
       62 GETIMPORT                        R9 K13 [Vector2.new]
       64 LOADN                            R11 960
       65 FASTCALL2                        MATH_MAX R11 R3 ; [+4]
       67 MOVE                             R12 R3
       68 GETIMPORT                        R10 K19 [math.max]
       70 CALL                             R10 2 1
       71 LOADN                            R12 750
       72 FASTCALL2                        MATH_MAX R12 R4 ; [+4]
       74 MOVE                             R13 R4
       75 GETIMPORT                        R11 K19 [math.max]
       77 CALL                             R11 2 1
       78 CALL                             R9 2 1
       79 SETTABLEKS                       R9 R8 K5 ["MaxSize"]
       81 NOT                              R9 R1
       82 SETTABLEKS                       R9 R8 K6 ["Resizable"]
       84 GETUPVAL                         R10 9
       85 NOT                              R9 R10
       86 SETTABLEKS                       R9 R8 K7 ["Modal"]
       88 NAMECALL                         R5 R5 K20 ["CreateQWidgetPluginGui"]
       90 CALL                             R5 3 1
       91 SETUPVAL                         R5 7
       92 GETUPVAL                         R5 7
       93 GETUPVAL                         R6 0
       94 GETTABLEKS                       R6 R6 K0 ["Name"]
       96 SETTABLEKS                       R6 R5 K0 ["Name"]
       98 GETUPVAL                         R5 7
       99 GETUPVAL                         R6 10
      100 LOADK                            R8 K21 ["General"]
      101 LOADK                            R9 K22 ["PublishPlace"]
      102 NAMECALL                         R6 R6 K23 ["getText"]
      104 CALL                             R6 3 1
      105 SETTABLEKS                       R6 R5 K24 ["Title"]
      107 GETUPVAL                         R5 7
      108 GETIMPORT                        R6 K28 [Enum.ZIndexBehavior.Sibling]
      110 SETTABLEKS                       R6 R5 K26 ["ZIndexBehavior"]
      112 GETUPVAL                         R5 7
      113 NEWCLOSURE                       R7 P0
      114 CAPTURE                          UPVAL U11
      115 CAPTURE                          UPVAL U12
      116 CAPTURE                          UPVAL U13
      117 NAMECALL                         R5 R5 K29 ["BindToClose"]
      119 CALL                             R5 2 0
      120 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOT                        R1 ; [+7]
        2 GETUPVAL                         R1 0
        3 JUMPIFEQKB                       R0 TRUE ; [+2]
        5 LOADB                            R2 0 +1
        6 LOADB                            R2 1
        7 SETTABLEKS                       R2 R1 K0 ["teamCreateEnabled"]
        9 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R3 0
        1 CALL                             R3 0 1
        2 JUMPIFNOT                        R3 ; [+62]
        3 GETUPVAL                         R3 1
        4 GETTABLEKS                       R3 R3 K0 ["isFirstPublish"]
        6 MOVE                             R4 R1
        7 GETIMPORT                        R5 K2 [game]
        9 GETTABLEKS                       R5 R5 K3 ["GameId"]
       11 CALL                             R3 2 1
       12 JUMPIFNOT                        R3 ; [+44]
       13 GETUPVAL                         R3 1
       14 GETTABLEKS                       R3 R3 K4 ["createFunnelId"]
       16 CALL                             R3 0 1
       17 DUPTABLE                         R4 K13 [{["closeMode"], ["teamCreateEnabled"] = False, ["useTeamCreateSetting"] = True, ["keepOnDialogOpen"] = False, ["funnelId"], [6], ["publishAction"]}]
       18 SETTABLEKS                       R2 R4 K5 ["closeMode"]
       20 SETTABLEKS                       R3 R4 K11 ["funnelId"]
       22 GETUPVAL                         R6 3
       23 CALL                             R6 0 1
       24 JUMPIFNOT                        R6 ; [+2]
       25 LOADB                            R5 1
       26 JUMP                             ; [+1]
       27 LOADNIL                          R5
       28 SETTABLEKS                       R5 R4 K0 ["isFirstPublish"]
       30 GETUPVAL                         R6 3
       31 CALL                             R6 0 1
       32 JUMPIFNOT                        R6 ; [+13]
       33 JUMPIFNOT                        R0 ; [+6]
       34 GETUPVAL                         R5 4
       35 GETTABLEKS                       R5 R5 K14 ["PublishAction"]
       37 GETTABLEKS                       R5 R5 K15 ["PublishAs"]
       39 JUMP                             ; [+7]
       40 GETUPVAL                         R5 4
       41 GETTABLEKS                       R5 R5 K14 ["PublishAction"]
       43 GETTABLEKS                       R5 R5 K16 ["Publish"]
       45 JUMP                             ; [+1]
       46 LOADNIL                          R5
       47 SETTABLEKS                       R5 R4 K12 ["publishAction"]
       49 SETUPVAL                         R4 2
       50 GETUPVAL                         R4 1
       51 GETTABLEKS                       R4 R4 K17 ["reportDialogOpened"]
       53 MOVE                             R5 R3
       54 MOVE                             R6 R0
       55 CALL                             R4 2 0
       56 JUMP                             ; [+8]
       57 GETUPVAL                         R3 2
       58 JUMPIFNOT                        R3 ; [+4]
       59 GETUPVAL                         R3 2
       60 GETTABLEKS                       R3 R3 K10 ["keepOnDialogOpen"]
       62 JUMPIF                           R3 ; [+2]
       63 LOADNIL                          R3
       64 SETUPVAL                         R3 2
       65 GETUPVAL                         R3 5
       66 GETTABLEKS                       R3 R3 K18 ["createElement"]
       68 GETUPVAL                         R4 6
       69 DUPTABLE                         R5 K27 [{"focusGui", "localization", "mouse", "plugin", "store", "theme", "calloutController", "publishStatusPanel"}]
       70 GETUPVAL                         R6 7
       71 SETTABLEKS                       R6 R5 K19 ["focusGui"]
       73 GETUPVAL                         R6 8
       74 SETTABLEKS                       R6 R5 K20 ["localization"]
       76 GETUPVAL                         R6 9
       77 NAMECALL                         R6 R6 K28 ["getMouse"]
       79 CALL                             R6 1 1
       80 SETTABLEKS                       R6 R5 K21 ["mouse"]
       82 GETUPVAL                         R6 9
       83 SETTABLEKS                       R6 R5 K22 ["plugin"]
       85 GETUPVAL                         R6 10
       86 SETTABLEKS                       R6 R5 K23 ["store"]
       88 GETUPVAL                         R6 11
       89 CALL                             R6 0 1
       90 SETTABLEKS                       R6 R5 K24 ["theme"]
       92 GETUPVAL                         R6 12
       93 SETTABLEKS                       R6 R5 K25 ["calloutController"]
       95 GETUPVAL                         R6 13
       96 SETTABLEKS                       R6 R5 K26 ["publishStatusPanel"]
       98 NEWTABLE                         R6 0 1
      100 GETUPVAL                         R7 5
      101 GETTABLEKS                       R7 R7 K18 ["createElement"]
      103 GETUPVAL                         R8 14
      104 DUPTABLE                         R9 K34 [{"OnClose", "OnCreateNewGame", "IsPublish", "CloseMode", "IsSaveOrPublishAs"}]
      105 GETUPVAL                         R10 15
      106 SETTABLEKS                       R10 R9 K29 ["OnClose"]
      108 GETUPVAL                         R11 16
      109 CALL                             R11 0 1
      110 JUMPIFNOT                        R11 ; [+3]
      111 NEWCLOSURE                       R10 P0
      112 CAPTURE                          UPVAL U2
      113 JUMP                             ; [+1]
      114 LOADNIL                          R10
      115 SETTABLEKS                       R10 R9 K30 ["OnCreateNewGame"]
      117 SETTABLEKS                       R1 R9 K31 ["IsPublish"]
      119 SETTABLEKS                       R2 R9 K32 ["CloseMode"]
      121 SETTABLEKS                       R0 R9 K33 ["IsSaveOrPublishAs"]
      123 CALL                             R7 2 -1
      124 SETLIST                          R6 R7 -1 [1]
      126 CALL                             R3 3 1
      127 GETUPVAL                         R4 10
      128 GETUPVAL                         R6 17
      129 GETUPVAL                         R8 18
      130 JUMPIFNOT                        R8 ; [+7]
      131 GETUPVAL                         R7 8
      132 LOADK                            R9 K35 ["General"]
      133 LOADK                            R10 K36 ["UntitledExperience"]
      134 NAMECALL                         R7 R7 K37 ["getText"]
      136 CALL                             R7 3 1
      137 JUMP                             ; [+6]
      138 GETUPVAL                         R7 8
      139 LOADK                            R9 K35 ["General"]
      140 LOADK                            R10 K38 ["UntitledGame"]
      141 NAMECALL                         R7 R7 K37 ["getText"]
      143 CALL                             R7 3 1
      144 MOVE                             R8 R0
      145 CALL                             R6 2 -1
      146 NAMECALL                         R4 R4 K39 ["dispatch"]
      148 CALL                             R4 -1 0
      149 GETUPVAL                         R4 5
      150 GETTABLEKS                       R4 R4 K40 ["mount"]
      152 MOVE                             R5 R3
      153 GETUPVAL                         R6 7
      154 CALL                             R4 2 1
      155 SETUPVAL                         R4 19
      156 GETUPVAL                         R4 7
      157 LOADB                            R5 1
      158 SETTABLEKS                       R5 R4 K41 ["Enabled"]
      160 RETURN                           R0 0

PROTO_7:
        0 JUMPIFNOT                        R1 ; [+23]
        1 GETUPVAL                         R3 0
        2 GETTABLEKS                       R3 R3 K0 ["log"]
        4 CALL                             R3 0 0
        5 GETUPVAL                         R3 1
        6 GETUPVAL                         R5 2
        7 JUMPIFNOT                        R5 ; [+7]
        8 GETUPVAL                         R4 3
        9 LOADK                            R6 K1 ["General"]
       10 LOADK                            R7 K2 ["PublishExperience"]
       11 NAMECALL                         R4 R4 K3 ["getText"]
       13 CALL                             R4 3 1
       14 JUMP                             ; [+6]
       15 GETUPVAL                         R4 3
       16 LOADK                            R6 K1 ["General"]
       17 LOADK                            R7 K4 ["PublishGame"]
       18 NAMECALL                         R4 R4 K3 ["getText"]
       20 CALL                             R4 3 1
       21 SETTABLEKS                       R4 R3 K5 ["Title"]
       23 JUMP                             ; [+18]
       24 GETUPVAL                         R3 1
       25 GETUPVAL                         R5 2
       26 JUMPIFNOT                        R5 ; [+7]
       27 GETUPVAL                         R4 3
       28 LOADK                            R6 K1 ["General"]
       29 LOADK                            R7 K6 ["SaveExperience"]
       30 NAMECALL                         R4 R4 K3 ["getText"]
       32 CALL                             R4 3 1
       33 JUMP                             ; [+6]
       34 GETUPVAL                         R4 3
       35 LOADK                            R6 K1 ["General"]
       36 LOADK                            R7 K7 ["SaveGame"]
       37 NAMECALL                         R4 R4 K3 ["getText"]
       39 CALL                             R4 3 1
       40 SETTABLEKS                       R4 R3 K5 ["Title"]
       42 GETUPVAL                         R3 4
       43 MOVE                             R4 R0
       44 MOVE                             R5 R1
       45 MOVE                             R6 R2
       46 CALL                             R3 3 0
       47 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R2 0
        1 GETUPVAL                         R4 1
        2 LOADB                            R5 0
        3 CALL                             R4 1 -1
        4 NAMECALL                         R2 R2 K0 ["dispatch"]
        6 CALL                             R2 -1 0
        7 GETUPVAL                         R2 2
        8 CALL                             R2 0 1
        9 JUMPIFNOT                        R2 ; [+9]
       10 GETUPVAL                         R2 3
       11 JUMPIFNOT                        R2 ; [+7]
       12 DUPTABLE                         R2 K3 [{"success", "universeId"}]
       13 SETTABLEKS                       R0 R2 K1 ["success"]
       15 SETTABLEKS                       R1 R2 K2 ["universeId"]
       17 SETUPVAL                         R2 4
       18 RETURN                           R0 0
       19 GETUPVAL                         R2 5
       20 MOVE                             R3 R0
       21 MOVE                             R4 R1
       22 CALL                             R2 2 0
       23 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 1
        2 JUMPIFNOT                        R0 ; [+20]
        3 GETUPVAL                         R0 1
        4 JUMPIFNOT                        R0 ; [+14]
        5 GETUPVAL                         R0 1
        6 GETTABLEKS                       R0 R0 K0 ["funnelId"]
        8 JUMPIFNOT                        R0 ; [+10]
        9 GETUPVAL                         R0 2
       10 GETTABLEKS                       R0 R0 K1 ["reportFinished"]
       12 GETUPVAL                         R1 1
       13 GETTABLEKS                       R1 R1 K0 ["funnelId"]
       15 LOADB                            R2 0
       16 LOADNIL                          R3
       17 LOADK                            R4 K2 ["cancelled"]
       18 CALL                             R0 4 0
       19 LOADNIL                          R0
       20 SETUPVAL                         R0 1
       21 LOADNIL                          R0
       22 SETUPVAL                         R0 3
       23 GETUPVAL                         R0 4
       24 NAMECALL                         R0 R0 K3 ["ClearUploadNames"]
       26 CALL                             R0 1 0
       27 GETUPVAL                         R0 5
       28 CALL                             R0 0 0
       29 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["openPublishStatus"]
        3 DUPTABLE                         R1 K5 [{["publishStatusPanel"], ["source"] = "fileMenu", ["entryPoint"]}]
        4 GETUPVAL                         R2 1
        5 SETTABLEKS                       R2 R1 K1 ["publishStatusPanel"]
        7 GETUPVAL                         R3 2
        8 CALL                             R3 0 1
        9 JUMPIFNOT                        R3 ; [+6]
       10 GETUPVAL                         R2 3
       11 GETTABLEKS                       R2 R2 K6 ["EntryPoint"]
       13 GETTABLEKS                       R2 R2 K7 ["ManageAudience"]
       15 JUMP                             ; [+1]
       16 LOADNIL                          R2
       17 SETTABLEKS                       R2 R1 K4 ["entryPoint"]
       19 CALL                             R0 1 0
       20 RETURN                           R0 0

PROTO_11:
        0 LOADNIL                          R0
        1 RETURN                           R0 1

PROTO_12:
        0 DUPTABLE                         R1 K2 [{"hasPublishedVersion", "gameConfig"}]
        1 GETTABLEN                        R2 R0 1
        2 SETTABLEKS                       R2 R1 K0 ["hasPublishedVersion"]
        4 GETTABLEN                        R2 R0 2
        5 SETTABLEKS                       R2 R1 K1 ["gameConfig"]
        7 RETURN                           R1 1

PROTO_13:
        0 DUPTABLE                         R1 K3 [{[1], ["gameConfig"] = }]
        1 SETTABLEKS                       R0 R1 K0 ["hasPublishedVersion"]
        3 RETURN                           R1 1

PROTO_14:
        0 LOADB                            R1 0
        1 SETUPVAL                         R1 0
        2 GETIMPORT                        R1 K1 [game]
        4 GETTABLEKS                       R1 R1 K2 ["PlaceId"]
        6 GETUPVAL                         R2 1
        7 JUMPIFNOTEQ                      R1 R2 ; [+3]
        9 GETUPVAL                         R1 2
       10 JUMPIFNOT                        R1 ; [+3]
       11 LOADNIL                          R1
       12 SETUPVAL                         R1 3
       13 RETURN                           R0 0
       14 GETUPVAL                         R1 4
       15 CALL                             R1 0 1
       16 JUMPIFNOT                        R1 ; [+18]
       17 GETUPVAL                         R1 5
       18 GETTABLEKS                       R1 R1 K3 ["buildPendingPublishStatus"]
       20 DUPTABLE                         R2 K7 [{"hasPublishedVersion", "gameConfig", "isExperimentActive"}]
       21 GETTABLEKS                       R3 R0 K4 ["hasPublishedVersion"]
       23 SETTABLEKS                       R3 R2 K4 ["hasPublishedVersion"]
       25 GETTABLEKS                       R3 R0 K5 ["gameConfig"]
       27 SETTABLEKS                       R3 R2 K5 ["gameConfig"]
       29 GETUPVAL                         R3 6
       30 SETTABLEKS                       R3 R2 K6 ["isExperimentActive"]
       32 CALL                             R1 1 1
       33 SETUPVAL                         R1 2
       34 JUMP                             ; [+9]
       35 GETTABLEKS                       R1 R0 K4 ["hasPublishedVersion"]
       37 JUMPIF                           R1 ; [+6]
       38 DUPTABLE                         R1 K14 [{["closeMode"], ["teamCreateEnabled"] = False, ["useTeamCreateSetting"] = False, ["keepOnDialogOpen"] = True}]
       39 GETIMPORT                        R2 K18 [Enum.StudioCloseMode.None]
       41 SETTABLEKS                       R2 R1 K8 ["closeMode"]
       43 SETUPVAL                         R1 2
       44 GETUPVAL                         R1 3
       45 LOADNIL                          R2
       46 SETUPVAL                         R2 3
       47 JUMPIFNOT                        R1 ; [+6]
       48 GETUPVAL                         R2 7
       49 GETTABLEKS                       R3 R1 K19 ["success"]
       51 GETTABLEKS                       R4 R1 K20 ["universeId"]
       53 CALL                             R2 2 0
       54 RETURN                           R0 0

PROTO_15:
        0 LOADB                            R1 0
        1 SETUPVAL                         R1 0
        2 GETUPVAL                         R1 1
        3 LOADNIL                          R2
        4 SETUPVAL                         R2 1
        5 GETIMPORT                        R2 K1 [warn]
        7 LOADK                            R3 K2 ["Failed to check for published place versions: %*"]
        8 MOVE                             R5 R0
        9 NAMECALL                         R3 R3 K3 ["format"]
       11 CALL                             R3 2 1
       12 CALL                             R2 1 0
       13 GETUPVAL                         R2 2
       14 CALL                             R2 0 1
       15 JUMPIFNOT                        R2 ; [+27]
       16 GETIMPORT                        R2 K5 [game]
       18 GETTABLEKS                       R2 R2 K6 ["PlaceId"]
       20 GETUPVAL                         R3 3
       21 JUMPIFNOTEQ                      R2 R3 ; [+21]
       23 GETUPVAL                         R2 4
       24 JUMPIF                           R2 ; [+18]
       25 GETUPVAL                         R2 5
       26 GETTABLEKS                       R2 R2 K7 ["buildPendingPublishStatus"]
       28 DUPTABLE                         R3 K12 [{["hasPublishedVersion"] = True, ["isExperimentActive"], ["statusFetchFailed"] = True}]
       29 GETUPVAL                         R4 6
       30 SETTABLEKS                       R4 R3 K10 ["isExperimentActive"]
       32 CALL                             R2 1 1
       33 SETUPVAL                         R2 4
       34 GETUPVAL                         R2 4
       35 JUMPIFNOT                        R2 ; [+7]
       36 JUMPIFNOT                        R1 ; [+6]
       37 GETUPVAL                         R2 7
       38 GETTABLEKS                       R3 R1 K13 ["success"]
       40 GETTABLEKS                       R4 R1 K14 ["universeId"]
       42 CALL                             R2 2 0
       43 RETURN                           R0 0

PROTO_16:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["log"]
        3 CALL                             R0 0 0
        4 GETUPVAL                         R0 1
        5 JUMPIF                           R0 ; [+2]
        6 GETUPVAL                         R0 2
        7 JUMPIFNOT                        R0 ; [+1]
        8 RETURN                           R0 0
        9 GETIMPORT                        R0 K2 [game]
       11 GETTABLEKS                       R0 R0 K3 ["PlaceId"]
       13 JUMPIFNOTEQKN                    R0 K4 [0] ; [+2]
       15 RETURN                           R0 0
       16 GETIMPORT                        R1 K2 [game]
       18 GETTABLEKS                       R1 R1 K5 ["GameId"]
       20 GETUPVAL                         R2 3
       21 CALL                             R2 0 1
       22 JUMPIFNOT                        R2 ; [+12]
       23 GETUPVAL                         R3 4
       24 GETTABLEKS                       R3 R3 K6 ["getDontShowAgainVariant"]
       26 GETUPVAL                         R4 5
       27 NAMECALL                         R4 R4 K7 ["GetUserId"]
       29 CALL                             R4 1 -1
       30 CALL                             R3 -1 1
       31 JUMPIFNOTEQKNIL                  R3 ; [+2]
       33 LOADB                            R2 0 +1
       34 LOADB                            R2 1
       35 LOADB                            R3 1
       36 SETUPVAL                         R3 1
       37 JUMPIFNOT                        R2 ; [+23]
       38 GETUPVAL                         R3 6
       39 GETTABLEKS                       R3 R3 K8 ["all"]
       41 NEWTABLE                         R4 0 2
       43 GETUPVAL                         R5 7
       44 MOVE                             R6 R0
       45 CALL                             R5 1 1
       46 GETUPVAL                         R6 8
       47 MOVE                             R7 R1
       48 CALL                             R6 1 1
       49 DUPCLOSURE                       R8 K9 [PROTO_11]
       50 NAMECALL                         R6 R6 K10 ["catch"]
       52 CALL                             R6 2 -1
       53 SETLIST                          R4 R5 -1 [1]
       55 CALL                             R3 1 1
       56 DUPCLOSURE                       R5 K11 [PROTO_12]
       57 NAMECALL                         R3 R3 K12 ["andThen"]
       59 CALL                             R3 2 1
       60 JUMP                             ; [+7]
       61 GETUPVAL                         R3 7
       62 MOVE                             R4 R0
       63 CALL                             R3 1 1
       64 DUPCLOSURE                       R5 K13 [PROTO_13]
       65 NAMECALL                         R3 R3 K12 ["andThen"]
       67 CALL                             R3 2 1
       68 NEWCLOSURE                       R6 P3
       69 CAPTURE                          UPVAL U1
       70 CAPTURE                          VAL R0
       71 CAPTURE                          UPVAL U2
       72 CAPTURE                          UPVAL U9
       73 CAPTURE                          UPVAL U3
       74 CAPTURE                          UPVAL U4
       75 CAPTURE                          VAL R2
       76 CAPTURE                          UPVAL U10
       77 NEWCLOSURE                       R7 P4
       78 CAPTURE                          UPVAL U1
       79 CAPTURE                          UPVAL U9
       80 CAPTURE                          UPVAL U3
       81 CAPTURE                          VAL R0
       82 CAPTURE                          UPVAL U2
       83 CAPTURE                          UPVAL U4
       84 CAPTURE                          VAL R2
       85 CAPTURE                          UPVAL U10
       86 NAMECALL                         R4 R3 K12 ["andThen"]
       88 CALL                             R4 3 0
       89 RETURN                           R0 0

PROTO_17:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETTABLEKS                       R1 R1 K0 ["Name"]
        4 SETTABLEKS                       R1 R0 K0 ["Name"]
        6 GETUPVAL                         R0 2
        7 CALL                             R0 0 0
        8 GETUPVAL                         R1 3
        9 GETTABLEKS                       R1 R1 K2 ["signals"]
       11 GETTABLEKS                       R0 R1 K1 ["StudioPublishService.OnSaveOrPublishPlaceToRoblox"]
       13 NEWCLOSURE                       R2 P0
       14 CAPTURE                          UPVAL U4
       15 CAPTURE                          UPVAL U5
       16 CAPTURE                          UPVAL U6
       17 CAPTURE                          UPVAL U7
       18 CAPTURE                          UPVAL U8
       19 NAMECALL                         R0 R0 K3 ["Connect"]
       21 CALL                             R0 2 0
       22 GETUPVAL                         R1 3
       23 GETTABLEKS                       R1 R1 K2 ["signals"]
       25 GETTABLEKS                       R0 R1 K4 ["StudioPublishService.GamePublishFinished"]
       27 NEWCLOSURE                       R2 P1
       28 CAPTURE                          UPVAL U9
       29 CAPTURE                          UPVAL U10
       30 CAPTURE                          UPVAL U11
       31 CAPTURE                          UPVAL U12
       32 CAPTURE                          UPVAL U13
       33 CAPTURE                          UPVAL U14
       34 NAMECALL                         R0 R0 K3 ["Connect"]
       36 CALL                             R0 2 0
       37 GETUPVAL                         R1 3
       38 GETTABLEKS                       R1 R1 K2 ["signals"]
       40 GETTABLEKS                       R0 R1 K5 ["StudioPublishService.GamePublishCancelled"]
       42 NEWCLOSURE                       R2 P2
       43 CAPTURE                          UPVAL U11
       44 CAPTURE                          UPVAL U15
       45 CAPTURE                          UPVAL U16
       46 CAPTURE                          UPVAL U13
       47 CAPTURE                          UPVAL U17
       48 CAPTURE                          UPVAL U18
       49 NAMECALL                         R0 R0 K3 ["Connect"]
       51 CALL                             R0 2 0
       52 GETUPVAL                         R0 11
       53 CALL                             R0 0 1
       54 JUMPIFNOT                        R0 ; [+45]
       55 GETUPVAL                         R0 3
       56 GETTABLEKS                       R0 R0 K6 ["actionTriggeredSignals"]
       58 JUMPIFNOT                        R0 ; [+4]
       59 GETUPVAL                         R1 3
       60 GETTABLEKS                       R1 R1 K6 ["actionTriggeredSignals"]
       62 GETTABLEN                        R0 R1 1
       63 JUMPIFNOT                        R0 ; [+10]
       64 GETUPVAL                         R1 19
       65 JUMPIFNOT                        R1 ; [+8]
       66 NEWCLOSURE                       R3 P3
       67 CAPTURE                          UPVAL U16
       68 CAPTURE                          UPVAL U19
       69 CAPTURE                          UPVAL U20
       70 CAPTURE                          UPVAL U21
       71 NAMECALL                         R1 R0 K3 ["Connect"]
       73 CALL                             R1 2 0
       74 GETUPVAL                         R1 3
       75 GETTABLEKS                       R1 R1 K6 ["actionTriggeredSignals"]
       77 JUMPIFNOT                        R1 ; [+4]
       78 GETUPVAL                         R2 3
       79 GETTABLEKS                       R2 R2 K6 ["actionTriggeredSignals"]
       81 GETTABLEN                        R1 R2 2
       82 JUMPIFNOT                        R1 ; [+17]
       83 GETUPVAL                         R2 19
       84 JUMPIFNOT                        R2 ; [+15]
       85 NEWCLOSURE                       R4 P4
       86 CAPTURE                          UPVAL U4
       87 CAPTURE                          UPVAL U12
       88 CAPTURE                          UPVAL U15
       89 CAPTURE                          UPVAL U20
       90 CAPTURE                          UPVAL U16
       91 CAPTURE                          UPVAL U22
       92 CAPTURE                          UPVAL U23
       93 CAPTURE                          UPVAL U24
       94 CAPTURE                          UPVAL U25
       95 CAPTURE                          UPVAL U13
       96 CAPTURE                          UPVAL U14
       97 NAMECALL                         R2 R1 K3 ["Connect"]
       99 CALL                             R2 2 0
      100 RETURN                           R0 0

PROTO_18:
        0 JUMPIF                           R0 ; [+1]
        1 RETURN                           R0 0
        2 GETIMPORT                        R2 K1 [script]
        4 GETTABLEKS                       R2 R2 K2 ["Parent"]
        6 GETTABLEKS                       R2 R2 K2 ["Parent"]
        8 GETIMPORT                        R3 K4 [require]
       10 GETTABLEKS                       R4 R2 K5 ["Packages"]
       12 GETTABLEKS                       R4 R4 K6 ["Roact"]
       14 CALL                             R3 1 1
       15 GETIMPORT                        R4 K4 [require]
       17 GETTABLEKS                       R5 R2 K5 ["Packages"]
       19 GETTABLEKS                       R5 R5 K7 ["Rodux"]
       21 CALL                             R4 1 1
       22 GETIMPORT                        R5 K4 [require]
       24 GETTABLEKS                       R6 R2 K5 ["Packages"]
       26 GETTABLEKS                       R6 R6 K8 ["Framework"]
       28 CALL                             R5 1 1
       29 GETTABLEKS                       R6 R5 K9 ["ContextServices"]
       31 GETTABLEKS                       R7 R5 K10 ["Util"]
       33 GETTABLEKS                       R7 R7 K11 ["Promise"]
       35 GETIMPORT                        R8 K4 [require]
       37 GETTABLEKS                       R9 R2 K12 ["Src"]
       39 GETTABLEKS                       R9 R9 K13 ["Components"]
       41 GETTABLEKS                       R9 R9 K14 ["ServiceWrapper"]
       43 CALL                             R8 1 1
       44 GETIMPORT                        R9 K4 [require]
       46 GETTABLEKS                       R10 R2 K12 ["Src"]
       48 GETTABLEKS                       R10 R10 K13 ["Components"]
       50 GETTABLEKS                       R10 R10 K15 ["ScreenSelect"]
       52 CALL                             R9 1 1
       53 GETIMPORT                        R10 K4 [require]
       55 GETTABLEKS                       R11 R2 K12 ["Src"]
       57 GETTABLEKS                       R11 R11 K16 ["Reducers"]
       59 GETTABLEKS                       R11 R11 K17 ["MainReducer"]
       61 CALL                             R10 1 1
       62 GETIMPORT                        R11 K4 [require]
       64 GETTABLEKS                       R12 R2 K12 ["Src"]
       66 GETTABLEKS                       R12 R12 K18 ["Middleware"]
       68 GETTABLEKS                       R12 R12 K19 ["MainMiddleware"]
       70 CALL                             R11 1 1
       71 GETIMPORT                        R12 K4 [require]
       73 GETTABLEKS                       R13 R2 K12 ["Src"]
       75 GETTABLEKS                       R13 R13 K20 ["Actions"]
       77 GETTABLEKS                       R13 R13 K21 ["ResetInfo"]
       79 CALL                             R12 1 1
       80 GETIMPORT                        R13 K4 [require]
       82 GETTABLEKS                       R14 R2 K12 ["Src"]
       84 GETTABLEKS                       R14 R14 K22 ["Resources"]
       86 GETTABLEKS                       R14 R14 K23 ["MakeTheme"]
       88 CALL                             R13 1 1
       89 GETTABLEKS                       R14 R2 K12 ["Src"]
       91 GETTABLEKS                       R14 R14 K22 ["Resources"]
       93 GETTABLEKS                       R14 R14 K24 ["SourceStrings"]
       95 GETTABLEKS                       R15 R2 K12 ["Src"]
       97 GETTABLEKS                       R15 R15 K22 ["Resources"]
       99 GETTABLEKS                       R15 R15 K25 ["LocalizedStrings"]
      101 GETTABLEKS                       R16 R4 K26 ["Store"]
      103 GETTABLEKS                       R16 R16 K27 ["new"]
      105 MOVE                             R17 R10
      106 NEWTABLE                         R18 0 0
      108 MOVE                             R19 R11
      109 CALL                             R16 3 1
      110 GETTABLEKS                       R17 R6 K28 ["Localization"]
      112 GETTABLEKS                       R17 R17 K27 ["new"]
      114 DUPTABLE                         R18 K32 [{"pluginName", "stringResourceTable", "translationResourceTable"}]
      115 GETTABLEKS                       R19 R2 K33 ["Name"]
      117 SETTABLEKS                       R19 R18 K29 ["pluginName"]
      119 SETTABLEKS                       R14 R18 K30 ["stringResourceTable"]
      121 SETTABLEKS                       R15 R18 K31 ["translationResourceTable"]
      123 CALL                             R17 1 1
      124 LOADNIL                          R18
      125 GETUPVAL                         R19 0
      126 CALL                             R19 0 1
      127 JUMPIFNOT                        R19 ; [+19]
      128 GETUPVAL                         R19 1
      129 GETTABLEKS                       R19 R19 K27 ["new"]
      131 DUPTABLE                         R20 K37 [{"plugin", "localization", "store"}]
      132 SETTABLEKS                       R0 R20 K34 ["plugin"]
      134 SETTABLEKS                       R17 R20 K35 ["localization"]
      136 SETTABLEKS                       R16 R20 K36 ["store"]
      138 CALL                             R19 1 1
      139 MOVE                             R18 R19
      140 GETTABLEKS                       R19 R0 K38 ["Unloading"]
      142 NEWCLOSURE                       R21 P0
      143 CAPTURE                          REF R18
      144 NAMECALL                         R19 R19 K39 ["Connect"]
      146 CALL                             R19 2 0
      147 LOADNIL                          R19
      148 LOADNIL                          R20
      149 LOADNIL                          R21
      150 LOADB                            R22 0
      151 LOADNIL                          R23
      152 GETIMPORT                        R24 K4 [require]
      154 GETTABLEKS                       R25 R2 K12 ["Src"]
      156 GETTABLEKS                       R25 R25 K20 ["Actions"]
      158 GETTABLEKS                       R25 R25 K40 ["SetIsPublishing"]
      160 CALL                             R24 1 1
      161 NEWCLOSURE                       R25 P1
      162 CAPTURE                          UPVAL U0
      163 CAPTURE                          REF R21
      164 CAPTURE                          VAL R16
      165 CAPTURE                          UPVAL U2
      166 CAPTURE                          REF R19
      167 CAPTURE                          VAL R3
      168 CAPTURE                          UPVAL U3
      169 CAPTURE                          REF R20
      170 NEWCLOSURE                       R26 P2
      171 CAPTURE                          UPVAL U0
      172 CAPTURE                          REF R21
      173 CAPTURE                          UPVAL U2
      174 CAPTURE                          REF R18
      175 CAPTURE                          UPVAL U4
      176 CAPTURE                          VAL R16
      177 CAPTURE                          UPVAL U5
      178 CAPTURE                          VAL R25
      179 CAPTURE                          UPVAL U3
      180 NEWCLOSURE                       R27 P3
      181 CAPTURE                          VAL R2
      182 CAPTURE                          UPVAL U6
      183 CAPTURE                          UPVAL U7
      184 CAPTURE                          UPVAL U8
      185 CAPTURE                          UPVAL U9
      186 CAPTURE                          UPVAL U10
      187 CAPTURE                          UPVAL U11
      188 CAPTURE                          REF R20
      189 CAPTURE                          VAL R0
      190 CAPTURE                          UPVAL U12
      191 CAPTURE                          VAL R17
      192 CAPTURE                          UPVAL U13
      193 CAPTURE                          UPVAL U5
      194 CAPTURE                          VAL R25
      195 GETIMPORT                        R28 K4 [require]
      197 GETTABLEKS                       R29 R2 K12 ["Src"]
      199 GETTABLEKS                       R29 R29 K10 ["Util"]
      201 GETTABLEKS                       R29 R29 K41 ["CalloutController"]
      203 CALL                             R28 1 1
      204 GETTABLEKS                       R29 R28 K27 ["new"]
      206 CALL                             R29 0 1
      207 GETUPVAL                         R30 14
      208 JUMPIF                           R30 ; [+23]
      209 LOADK                            R32 K42 ["TcToggleCallout"]
      210 LOADK                            R33 K43 ["Title"]
      211 NAMECALL                         R30 R17 K44 ["getText"]
      213 CALL                             R30 3 1
      214 LOADK                            R33 K42 ["TcToggleCallout"]
      215 LOADK                            R34 K45 ["Description"]
      216 NAMECALL                         R31 R17 K44 ["getText"]
      218 CALL                             R31 3 1
      219 GETIMPORT                        R32 K47 [game]
      221 LOADK                            R34 K48 ["TeamCreateLink"]
      222 NAMECALL                         R32 R32 K49 ["GetFastString"]
      224 CALL                             R32 2 1
      225 LOADK                            R35 K50 ["PublishPlaceAsTeamCreateToggleCallout"]
      226 MOVE                             R36 R30
      227 MOVE                             R37 R31
      228 MOVE                             R38 R32
      229 NAMECALL                         R33 R29 K51 ["defineCallout"]
      231 CALL                             R33 5 0
      232 NEWCLOSURE                       R30 P4
      233 CAPTURE                          UPVAL U0
      234 CAPTURE                          UPVAL U2
      235 CAPTURE                          REF R21
      236 CAPTURE                          UPVAL U3
      237 CAPTURE                          UPVAL U15
      238 CAPTURE                          VAL R3
      239 CAPTURE                          VAL R8
      240 CAPTURE                          REF R20
      241 CAPTURE                          VAL R17
      242 CAPTURE                          VAL R0
      243 CAPTURE                          VAL R16
      244 CAPTURE                          VAL R13
      245 CAPTURE                          VAL R29
      246 CAPTURE                          REF R18
      247 CAPTURE                          VAL R9
      248 CAPTURE                          VAL R25
      249 CAPTURE                          UPVAL U4
      250 CAPTURE                          VAL R12
      251 CAPTURE                          UPVAL U16
      252 CAPTURE                          REF R19
      253 NEWCLOSURE                       R31 P5
      254 CAPTURE                          VAL R0
      255 CAPTURE                          VAL R2
      256 CAPTURE                          VAL R27
      257 CAPTURE                          VAL R1
      258 CAPTURE                          UPVAL U17
      259 CAPTURE                          REF R20
      260 CAPTURE                          UPVAL U16
      261 CAPTURE                          VAL R17
      262 CAPTURE                          VAL R30
      263 CAPTURE                          VAL R16
      264 CAPTURE                          VAL R24
      265 CAPTURE                          UPVAL U0
      266 CAPTURE                          REF R22
      267 CAPTURE                          REF R23
      268 CAPTURE                          VAL R26
      269 CAPTURE                          REF R21
      270 CAPTURE                          UPVAL U2
      271 CAPTURE                          UPVAL U5
      272 CAPTURE                          VAL R25
      273 CAPTURE                          REF R18
      274 CAPTURE                          UPVAL U3
      275 CAPTURE                          UPVAL U15
      276 CAPTURE                          UPVAL U18
      277 CAPTURE                          VAL R7
      278 CAPTURE                          UPVAL U19
      279 CAPTURE                          UPVAL U20
      280 MOVE                             R32 R31
      281 CALL                             R32 0 0
      282 CLOSEUPVALS                      R18
      283 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETIMPORT                        R1 K4 [require]
        9 GETTABLEKS                       R2 R0 K5 ["Src"]
       11 GETTABLEKS                       R2 R2 K6 ["Flags"]
       13 GETTABLEKS                       R2 R2 K7 ["getFFlagPublishPlaceAsRemoveDescription"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K4 [require]
       18 GETTABLEKS                       R3 R0 K5 ["Src"]
       20 GETTABLEKS                       R3 R3 K6 ["Flags"]
       22 GETTABLEKS                       R3 R3 K8 ["getFFlagPublishPlaceAsRemoveCreator"]
       24 CALL                             R2 1 1
       25 GETIMPORT                        R3 K4 [require]
       27 GETTABLEKS                       R4 R0 K5 ["Src"]
       29 GETTABLEKS                       R4 R4 K6 ["Flags"]
       31 GETTABLEKS                       R4 R4 K9 ["getFFlagPublishPlaceAsRemoveDevices"]
       33 CALL                             R3 1 1
       34 GETIMPORT                        R4 K4 [require]
       36 GETTABLEKS                       R5 R0 K5 ["Src"]
       38 GETTABLEKS                       R5 R5 K6 ["Flags"]
       40 GETTABLEKS                       R5 R5 K10 ["getFFlagPublishPlaceAsCompactLayout"]
       42 CALL                             R4 1 1
       43 GETIMPORT                        R5 K4 [require]
       45 GETTABLEKS                       R6 R0 K5 ["Src"]
       47 GETTABLEKS                       R6 R6 K6 ["Flags"]
       49 GETTABLEKS                       R6 R6 K11 ["getFIntPublishPlaceAsDialogWidth"]
       51 CALL                             R5 1 1
       52 GETIMPORT                        R6 K4 [require]
       54 GETTABLEKS                       R7 R0 K5 ["Src"]
       56 GETTABLEKS                       R7 R7 K6 ["Flags"]
       58 GETTABLEKS                       R7 R7 K12 ["getFIntPublishPlaceAsDialogHeight"]
       60 CALL                             R6 1 1
       61 GETIMPORT                        R7 K14 [game]
       63 LOADK                            R9 K15 ["StudioPublishService"]
       64 NAMECALL                         R7 R7 K16 ["GetService"]
       66 CALL                             R7 2 1
       67 GETIMPORT                        R8 K14 [game]
       69 LOADK                            R10 K17 ["StudioService"]
       70 NAMECALL                         R8 R8 K16 ["GetService"]
       72 CALL                             R8 2 1
       73 GETIMPORT                        R9 K14 [game]
       75 LOADK                            R11 K18 ["DebugBuiltInPluginModalsNotBlocking"]
       76 NAMECALL                         R9 R9 K19 ["GetFastFlag"]
       78 CALL                             R9 2 1
       79 GETIMPORT                        R10 K14 [game]
       81 LOADK                            R12 K20 ["COLLAB9041NewTeamCreateDisabled"]
       82 NAMECALL                         R10 R10 K19 ["GetFastFlag"]
       84 CALL                             R10 2 1
       85 GETIMPORT                        R11 K4 [require]
       87 GETTABLEKS                       R12 R0 K5 ["Src"]
       89 GETTABLEKS                       R12 R12 K6 ["Flags"]
       91 GETTABLEKS                       R12 R12 K21 ["getFFlagPublishPlaceAsGameToExperience"]
       93 CALL                             R11 1 1
       94 CALL                             R11 0 1
       95 GETIMPORT                        R12 K4 [require]
       97 GETTABLEKS                       R13 R0 K5 ["Src"]
       99 GETTABLEKS                       R13 R13 K6 ["Flags"]
      101 GETTABLEKS                       R13 R13 K22 ["getFFlagSTUDIOPLAT42559FixSaveDialogXClose"]
      103 CALL                             R12 1 1
      104 CALL                             R12 0 1
      105 GETIMPORT                        R13 K4 [require]
      107 GETTABLEKS                       R14 R0 K5 ["Src"]
      109 GETTABLEKS                       R14 R14 K6 ["Flags"]
      111 GETTABLEKS                       R14 R14 K23 ["getEngineFeatureStudioUnifiedPublishAction"]
      113 CALL                             R13 1 1
      114 GETIMPORT                        R14 K4 [require]
      116 GETTABLEKS                       R15 R0 K5 ["Src"]
      118 GETTABLEKS                       R15 R15 K6 ["Flags"]
      120 GETTABLEKS                       R15 R15 K24 ["getFFlagSTUDIOPLAT45025PreserveTeamCreateOnPublishAs"]
      122 CALL                             R14 1 1
      123 GETIMPORT                        R15 K4 [require]
      125 GETTABLEKS                       R16 R0 K5 ["Src"]
      127 GETTABLEKS                       R16 R16 K6 ["Flags"]
      129 GETTABLEKS                       R16 R16 K25 ["getFFlagSTUDIOPLAT45880PublishStatusDontShowAgain"]
      131 CALL                             R15 1 1
      132 GETIMPORT                        R16 K4 [require]
      134 GETTABLEKS                       R17 R0 K5 ["Src"]
      136 GETTABLEKS                       R17 R17 K26 ["Util"]
      138 GETTABLEKS                       R17 R17 K27 ["PublishStatusInfo"]
      140 CALL                             R16 1 1
      141 MOVE                             R18 R13
      142 CALL                             R18 0 1
      143 JUMPIFNOT                        R18 ; [+10]
      144 GETIMPORT                        R17 K4 [require]
      146 GETTABLEKS                       R18 R0 K5 ["Src"]
      148 GETTABLEKS                       R18 R18 K26 ["Util"]
      150 GETTABLEKS                       R18 R18 K28 ["PublishStatusPanel"]
      152 CALL                             R17 1 1
      153 JUMP                             ; [+1]
      154 LOADNIL                          R17
      155 GETIMPORT                        R18 K4 [require]
      157 GETTABLEKS                       R19 R0 K5 ["Src"]
      159 GETTABLEKS                       R19 R19 K26 ["Util"]
      161 GETTABLEKS                       R19 R19 K29 ["FirstPublishFlow"]
      163 CALL                             R18 1 1
      164 GETIMPORT                        R19 K4 [require]
      166 GETTABLEKS                       R20 R0 K5 ["Src"]
      168 GETTABLEKS                       R20 R20 K26 ["Util"]
      170 GETTABLEKS                       R20 R20 K30 ["PublishExposure"]
      172 CALL                             R19 1 1
      173 GETIMPORT                        R20 K4 [require]
      175 GETTABLEKS                       R21 R0 K5 ["Src"]
      177 GETTABLEKS                       R21 R21 K31 ["Network"]
      179 GETTABLEKS                       R21 R21 K32 ["Requests"]
      181 GETTABLEKS                       R21 R21 K33 ["ApiFetchGameConfiguration"]
      183 CALL                             R20 1 1
      184 GETIMPORT                        R21 K4 [require]
      186 GETTABLEKS                       R22 R0 K5 ["Src"]
      188 GETTABLEKS                       R22 R22 K31 ["Network"]
      190 GETTABLEKS                       R22 R22 K32 ["Requests"]
      192 GETTABLEKS                       R22 R22 K34 ["ApiFetchPublishedVersionStatus"]
      194 CALL                             R21 1 1
      195 DUPCLOSURE                       R22 K35 [PROTO_18]
      196 CAPTURE                          VAL R13
      197 CAPTURE                          VAL R17
      198 CAPTURE                          VAL R18
      199 CAPTURE                          VAL R15
      200 CAPTURE                          VAL R14
      201 CAPTURE                          VAL R7
      202 CAPTURE                          VAL R4
      203 CAPTURE                          VAL R1
      204 CAPTURE                          VAL R2
      205 CAPTURE                          VAL R3
      206 CAPTURE                          VAL R5
      207 CAPTURE                          VAL R6
      208 CAPTURE                          VAL R9
      209 CAPTURE                          VAL R12
      210 CAPTURE                          VAL R10
      211 CAPTURE                          VAL R16
      212 CAPTURE                          VAL R11
      213 CAPTURE                          VAL R19
      214 CAPTURE                          VAL R8
      215 CAPTURE                          VAL R21
      216 CAPTURE                          VAL R20
      217 RETURN                           R22 1
