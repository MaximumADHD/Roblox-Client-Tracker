PROTO_0:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 1
        2 JUMPIFEQKNIL                     R0 ; [+4]
        4 GETTABLEKS                       R2 R0 K0 ["Enabled"]
        6 NOT                              R1 R2
        7 JUMPIFNOT                        R1 ; [+3]
        8 GETUPVAL                         R2 1
        9 ADDK                             R2 R2 K1 [1]
       10 SETUPVAL                         R2 1
       11 JUMPIFEQKNIL                     R0 ; [+4]
       13 GETUPVAL                         R2 2
       14 JUMPIFNOTEQKNIL                  R2 ; [+52]
       16 GETUPVAL                         R2 3
       17 LOADK                            R4 K2 ["FlagEditorContent"]
       18 DUPTABLE                         R5 K14 [{["Id"] = "FlagEditorContent", ["InitialEnabled"] = True, ["Modal"] = False, ["StaysOnTop"] = True, ["DisableTitleBar"] = False, ["Resizable"] = True, ["Size"], ["MinSize"], ["Title"]}]
       19 GETIMPORT                        R6 K17 [Vector2.new]
       21 LOADN                            R7 800
       22 LOADN                            R8 480
       23 CALL                             R6 2 1
       24 SETTABLEKS                       R6 R5 K11 ["Size"]
       26 GETIMPORT                        R6 K17 [Vector2.new]
       28 LOADN                            R7 800
       29 LOADN                            R8 480
       30 CALL                             R6 2 1
       31 SETTABLEKS                       R6 R5 K12 ["MinSize"]
       33 GETUPVAL                         R6 4
       34 LOADK                            R8 K18 ["Window"]
       35 LOADK                            R9 K13 ["Title"]
       36 NAMECALL                         R6 R6 K19 ["getText"]
       38 CALL                             R6 3 1
       39 SETTABLEKS                       R6 R5 K13 ["Title"]
       41 NAMECALL                         R2 R2 K20 ["CreateQWidgetPluginGui"]
       43 CALL                             R2 3 1
       44 LOADK                            R3 K21 ["Flag Editor"]
       45 SETTABLEKS                       R3 R2 K22 ["Name"]
       47 GETUPVAL                         R3 4
       48 LOADK                            R5 K18 ["Window"]
       49 LOADK                            R6 K13 ["Title"]
       50 NAMECALL                         R3 R3 K19 ["getText"]
       52 CALL                             R3 3 1
       53 SETTABLEKS                       R3 R2 K13 ["Title"]
       55 GETIMPORT                        R3 K26 [Enum.ZIndexBehavior.Sibling]
       57 SETTABLEKS                       R3 R2 K24 ["ZIndexBehavior"]
       59 MOVE                             R0 R2
       60 SETUPVAL                         R2 0
       61 GETUPVAL                         R3 5
       62 GETTABLEKS                       R3 R3 K27 ["createRoot"]
       64 MOVE                             R4 R2
       65 CALL                             R3 1 1
       66 SETUPVAL                         R3 2
       67 GETUPVAL                         R2 2
       68 JUMPIFEQKNIL                     R0 ; [+3]
       70 JUMPIFNOTEQKNIL                  R2 ; [+2]
       72 RETURN                           R0 0
       73 LOADB                            R3 1
       74 SETTABLEKS                       R3 R0 K0 ["Enabled"]
       76 GETUPVAL                         R5 6
       77 GETTABLEKS                       R5 R5 K28 ["createElement"]
       79 GETUPVAL                         R6 7
       80 GETTABLEKS                       R6 R6 K29 ["Provider"]
       82 DUPTABLE                         R7 K31 [{"localization"}]
       83 GETUPVAL                         R8 4
       84 SETTABLEKS                       R8 R7 K30 ["localization"]
       86 DUPTABLE                         R8 K33 [{"App"}]
       87 GETUPVAL                         R9 6
       88 GETTABLEKS                       R9 R9 K28 ["createElement"]
       90 GETUPVAL                         R10 8
       91 DUPTABLE                         R11 K37 [{"plugin", "widget", "reloadToken"}]
       92 GETUPVAL                         R12 3
       93 SETTABLEKS                       R12 R11 K34 ["plugin"]
       95 SETTABLEKS                       R0 R11 K35 ["widget"]
       97 GETUPVAL                         R12 1
       98 SETTABLEKS                       R12 R11 K36 ["reloadToken"]
      100 CALL                             R9 2 1
      101 SETTABLEKS                       R9 R8 K32 ["App"]
      103 CALL                             R5 3 -1
      104 NAMECALL                         R3 R2 K38 ["render"]
      106 CALL                             R3 -1 0
      107 RETURN                           R0 0

PROTO_1:
        0 GETIMPORT                        R1 K1 [warn]
        2 LOADK                            R2 K2 ["Failed to mount Flag Editor:"]
        3 MOVE                             R3 R0
        4 CALL                             R1 2 0
        5 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 1
        2 JUMPIF                           R0 ; [+1]
        3 RETURN                           R0 0
        4 GETUPVAL                         R1 1
        5 DUPCLOSURE                       R2 K0 [PROTO_1]
        6 FASTPCALL                        xpcall 2 ; [+2]
        7 GETIMPORT                        R0 K2 [xpcall]
        9 CALL                             R0 2 0
       10 RETURN                           R0 0

PROTO_3:
        0 GETIMPORT                        R0 K2 [task.defer]
        2 NEWCLOSURE                       R1 P0
        3 CAPTURE                          UPVAL U0
        4 CAPTURE                          UPVAL U1
        5 CALL                             R0 1 0
        6 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 LOADK                            R2 K0 ["Actions"]
        2 NAMECALL                         R0 R0 K1 ["GetPluginComponent"]
        4 CALL                             R0 2 1
        5 GETUPVAL                         R3 2
        6 NAMECALL                         R1 R0 K2 ["BindToActivatedAsync"]
        8 CALL                             R1 2 1
        9 GETUPVAL                         R3 3
       10 NAMECALL                         R1 R1 K3 ["Connect"]
       12 CALL                             R1 2 1
       13 SETUPVAL                         R1 1
       14 GETUPVAL                         R1 4
       15 GETUPVAL                         R2 0
       16 CALL                             R1 1 1
       17 JUMPIFNOT                        R1 ; [+6]
       18 GETIMPORT                        R1 K6 [task.defer]
       20 NEWCLOSURE                       R2 P0
       21 CAPTURE                          UPVAL U5
       22 CAPTURE                          UPVAL U6
       23 CALL                             R1 1 0
       24 RETURN                           R0 0

PROTO_5:
        0 GETIMPORT                        R1 K1 [warn]
        2 LOADK                            R2 K2 ["Failed to mount Flag Editor:"]
        3 MOVE                             R3 R0
        4 CALL                             R1 2 0
        5 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 1
        2 JUMPIF                           R0 ; [+1]
        3 RETURN                           R0 0
        4 GETUPVAL                         R1 1
        5 DUPCLOSURE                       R2 K0 [PROTO_5]
        6 FASTPCALL                        xpcall 2 ; [+2]
        7 GETIMPORT                        R0 K2 [xpcall]
        9 CALL                             R0 2 0
       10 RETURN                           R0 0

PROTO_7:
        0 GETIMPORT                        R0 K2 [task.defer]
        2 NEWCLOSURE                       R1 P0
        3 CAPTURE                          UPVAL U0
        4 CAPTURE                          UPVAL U1
        5 CALL                             R0 1 0
        6 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R0 0
        1 LOADK                            R2 K0 ["Actions"]
        2 NAMECALL                         R0 R0 K1 ["GetPluginComponent"]
        4 CALL                             R0 2 1
        5 GETUPVAL                         R3 2
        6 NAMECALL                         R1 R0 K2 ["BindToActivatedAsync"]
        8 CALL                             R1 2 1
        9 NEWCLOSURE                       R3 P0
       10 CAPTURE                          UPVAL U3
       11 CAPTURE                          UPVAL U4
       12 NAMECALL                         R1 R1 K3 ["Connect"]
       14 CALL                             R1 2 1
       15 SETUPVAL                         R1 1
       16 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["destroy"]
        3 CALL                             R0 1 0
        4 GETUPVAL                         R0 1
        5 JUMPIFNOT                        R0 ; [+4]
        6 GETUPVAL                         R0 1
        7 NAMECALL                         R0 R0 K1 ["Disconnect"]
        9 CALL                             R0 1 0
       10 GETUPVAL                         R0 2
       11 JUMPIFNOT                        R0 ; [+4]
       12 GETUPVAL                         R0 2
       13 NAMECALL                         R0 R0 K2 ["unmount"]
       15 CALL                             R0 1 0
       16 GETUPVAL                         R0 3
       17 JUMPIFNOT                        R0 ; [+4]
       18 GETUPVAL                         R0 3
       19 NAMECALL                         R0 R0 K3 ["Destroy"]
       21 CALL                             R0 1 0
       22 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 LOADNIL                          R2
        3 LOADNIL                          R3
        4 LOADNIL                          R4
        5 LOADN                            R5 0
        6 GETUPVAL                         R6 1
        7 GETTABLEKS                       R6 R6 K0 ["Localization"]
        9 GETTABLEKS                       R6 R6 K1 ["new"]
       11 DUPTABLE                         R7 K6 [{["stringResourceTable"], ["translationResourceTable"], ["pluginName"] = "FlagEditor"}]
       12 GETUPVAL                         R8 2
       13 SETTABLEKS                       R8 R7 K2 ["stringResourceTable"]
       15 GETUPVAL                         R8 3
       16 SETTABLEKS                       R8 R7 K3 ["translationResourceTable"]
       18 CALL                             R6 1 1
       19 NEWCLOSURE                       R7 P0
       20 CAPTURE                          REF R2
       21 CAPTURE                          REF R5
       22 CAPTURE                          REF R3
       23 CAPTURE                          VAL R0
       24 CAPTURE                          VAL R6
       25 CAPTURE                          UPVAL U4
       26 CAPTURE                          UPVAL U5
       27 CAPTURE                          UPVAL U1
       28 CAPTURE                          UPVAL U6
       29 JUMPIFNOT                        R1 ; [+15]
       30 NEWCLOSURE                       R8 P1
       31 CAPTURE                          UPVAL U7
       32 CAPTURE                          VAL R7
       33 GETIMPORT                        R9 K9 [task.spawn]
       35 NEWCLOSURE                       R10 P2
       36 CAPTURE                          VAL R0
       37 CAPTURE                          REF R4
       38 CAPTURE                          UPVAL U8
       39 CAPTURE                          VAL R8
       40 CAPTURE                          UPVAL U9
       41 CAPTURE                          UPVAL U7
       42 CAPTURE                          VAL R7
       43 CALL                             R9 1 0
       44 JUMP                             ; [+9]
       45 GETIMPORT                        R8 K9 [task.spawn]
       47 NEWCLOSURE                       R9 P3
       48 CAPTURE                          VAL R0
       49 CAPTURE                          REF R4
       50 CAPTURE                          UPVAL U8
       51 CAPTURE                          UPVAL U7
       52 CAPTURE                          VAL R7
       53 CALL                             R8 1 0
       54 GETTABLEKS                       R8 R0 K10 ["Unloading"]
       56 NEWCLOSURE                       R10 P4
       57 CAPTURE                          VAL R6
       58 CAPTURE                          REF R4
       59 CAPTURE                          REF R3
       60 CAPTURE                          REF R2
       61 NAMECALL                         R8 R8 K11 ["Once"]
       63 CALL                             R8 2 0
       64 CLOSEUPVALS                      R2
       65 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["FlagEditor"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETTABLEKS                       R1 R0 K4 ["Packages"]
        9 GETIMPORT                        R2 K6 [require]
       11 GETTABLEKS                       R3 R1 K7 ["React"]
       13 CALL                             R2 1 1
       14 GETIMPORT                        R3 K6 [require]
       16 GETTABLEKS                       R4 R1 K8 ["ReactRoblox"]
       18 CALL                             R3 1 1
       19 GETIMPORT                        R4 K6 [require]
       21 GETTABLEKS                       R5 R1 K9 ["StudioFoundation"]
       23 CALL                             R4 1 1
       24 GETTABLEKS                       R4 R4 K10 ["Contexts"]
       26 GETTABLEKS                       R4 R4 K11 ["Localization"]
       28 GETIMPORT                        R5 K6 [require]
       30 GETIMPORT                        R6 K1 [script]
       32 GETTABLEKS                       R6 R6 K12 ["Parent"]
       34 GETTABLEKS                       R6 R6 K13 ["App"]
       36 CALL                             R5 1 1
       37 GETIMPORT                        R6 K6 [require]
       39 GETIMPORT                        R7 K1 [script]
       41 GETTABLEKS                       R7 R7 K12 ["Parent"]
       43 GETTABLEKS                       R7 R7 K14 ["Util"]
       45 GETTABLEKS                       R7 R7 K15 ["canUseFlagEditor"]
       47 CALL                             R6 1 1
       48 GETIMPORT                        R7 K6 [require]
       50 GETIMPORT                        R8 K1 [script]
       52 GETTABLEKS                       R8 R8 K12 ["Parent"]
       54 GETTABLEKS                       R8 R8 K16 ["shouldOpenFromPreinit"]
       56 CALL                             R7 1 1
       57 GETIMPORT                        R8 K6 [require]
       59 GETIMPORT                        R9 K1 [script]
       61 GETTABLEKS                       R9 R9 K12 ["Parent"]
       63 GETTABLEKS                       R9 R9 K17 ["Flags"]
       65 GETTABLEKS                       R9 R9 K18 ["getFFlagFlagEditorStandaloneLazyLoad"]
       67 CALL                             R8 1 1
       68 GETTABLEKS                       R9 R0 K19 ["Src"]
       70 GETTABLEKS                       R9 R9 K20 ["Resources"]
       72 GETTABLEKS                       R9 R9 K11 ["Localization"]
       74 GETTABLEKS                       R10 R9 K21 ["SourceStrings"]
       76 LOADK                            R14 K22 ["LocalizedStrings"]
       77 NAMECALL                         R12 R9 K23 ["FindFirstChild"]
       79 CALL                             R12 2 1
       80 OR                               R11 R12 R10
       81 DUPTABLE                         R12 K32 [{["DataModel"] = "Standalone", ["PluginId"] = "AppConfiguration", ["Category"] = "Actions", ["ItemId"] = "INTERNAL_FlagEditor"}]
       82 DUPCLOSURE                       R13 K33 [PROTO_10]
       83 CAPTURE                          VAL R8
       84 CAPTURE                          VAL R4
       85 CAPTURE                          VAL R10
       86 CAPTURE                          VAL R11
       87 CAPTURE                          VAL R3
       88 CAPTURE                          VAL R2
       89 CAPTURE                          VAL R5
       90 CAPTURE                          VAL R6
       91 CAPTURE                          VAL R12
       92 CAPTURE                          VAL R7
       93 RETURN                           R13 1
