PROTO_0:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOT                        R1 ; [+5]
        2 GETIMPORT                        R1 K1 [print]
        4 LOADK                            R2 K2 ["[SystemMenu] Applying definitions; inside place:"]
        5 MOVE                             R3 R0
        6 CALL                             R1 2 0
        7 JUMPIFNOT                        R0 ; [+2]
        8 GETUPVAL                         R1 1
        9 JUMP                             ; [+1]
       10 GETUPVAL                         R1 2
       11 GETUPVAL                         R2 3
       12 JUMPIFNOT                        R2 ; [+4]
       13 GETUPVAL                         R2 3
       14 MOVE                             R3 R1
       15 CALL                             R2 1 0
       16 RETURN                           R0 0
       17 GETUPVAL                         R2 4
       18 GETUPVAL                         R3 5
       19 MOVE                             R4 R1
       20 CALL                             R2 2 0
       21 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 LOADK                            R2 K0 ["PlaceManager"]
        2 NAMECALL                         R0 R0 K1 ["GetPluginComponent"]
        4 CALL                             R0 2 -1
        5 RETURN                           R0 -1

PROTO_2:
        0 GETIMPORT                        R0 K2 [task.wait]
        2 LOADN                            R1 1
        3 CALL                             R0 1 0
        4 GETUPVAL                         R0 0
        5 CALL                             R0 0 0
        6 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["IsPlaceDocumentOpen"]
        3 CALL                             R0 1 -1
        4 RETURN                           R0 -1

PROTO_4:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+5]
        2 GETIMPORT                        R0 K1 [print]
        4 LOADK                            R1 K2 ["[SystemMenu] Applying definitions; inside place:"]
        5 LOADB                            R2 1
        6 CALL                             R0 2 0
        7 GETUPVAL                         R0 1
        8 GETUPVAL                         R1 2
        9 JUMPIFNOT                        R1 ; [+4]
       10 GETUPVAL                         R1 2
       11 MOVE                             R2 R0
       12 CALL                             R1 1 0
       13 RETURN                           R0 0
       14 GETUPVAL                         R1 3
       15 GETUPVAL                         R2 4
       16 MOVE                             R3 R0
       17 CALL                             R1 2 0
       18 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+5]
        2 GETIMPORT                        R0 K1 [print]
        4 LOADK                            R1 K2 ["[SystemMenu] Applying definitions; inside place:"]
        5 LOADB                            R2 0
        6 CALL                             R0 2 0
        7 GETUPVAL                         R0 1
        8 GETUPVAL                         R1 2
        9 JUMPIFNOT                        R1 ; [+4]
       10 GETUPVAL                         R1 2
       11 MOVE                             R2 R0
       12 CALL                             R1 1 0
       13 RETURN                           R0 0
       14 GETUPVAL                         R1 3
       15 GETUPVAL                         R2 4
       16 MOVE                             R3 R0
       17 CALL                             R1 2 0
       18 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 1
        2 GETUPVAL                         R1 1
        3 JUMPIFNOT                        R1 ; [+5]
        4 GETIMPORT                        R1 K1 [print]
        6 LOADK                            R2 K2 ["[SystemMenu] Applying definitions; inside place:"]
        7 MOVE                             R3 R0
        8 CALL                             R1 2 0
        9 JUMPIFNOT                        R0 ; [+2]
       10 GETUPVAL                         R1 2
       11 JUMP                             ; [+1]
       12 GETUPVAL                         R1 3
       13 GETUPVAL                         R2 4
       14 JUMPIFNOT                        R2 ; [+4]
       15 GETUPVAL                         R2 4
       16 MOVE                             R3 R1
       17 CALL                             R2 1 0
       18 RETURN                           R0 0
       19 GETUPVAL                         R2 5
       20 GETUPVAL                         R3 6
       21 MOVE                             R4 R1
       22 CALL                             R2 2 0
       23 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+4]
        2 GETIMPORT                        R0 K1 [print]
        4 LOADK                            R1 K2 ["[SystemMenu] Initializing menu definitions"]
        5 CALL                             R0 1 0
        6 GETUPVAL                         R0 1
        7 JUMPIFNOT                        R0 ; [+7]
        8 GETUPVAL                         R0 0
        9 JUMPIFNOT                        R0 ; [+4]
       10 GETIMPORT                        R0 K1 [print]
       12 LOADK                            R1 K3 ["[SystemMenu] Initialization skipped: plugin unloaded"]
       13 CALL                             R0 1 0
       14 RETURN                           R0 0
       15 NEWCLOSURE                       R1 P0
       16 CAPTURE                          UPVAL U2
       17 FASTPCALL                        pcall 1 ; [+2]
       18 GETIMPORT                        R0 K5 [pcall]
       20 CALL                             R0 1 2
       21 JUMPIF                           R0 ; [+13]
       22 GETUPVAL                         R2 0
       23 JUMPIFNOT                        R2 ; [+5]
       24 GETIMPORT                        R2 K1 [print]
       26 LOADK                            R3 K6 ["[SystemMenu] PlaceManager unavailable; retrying in one second:"]
       27 MOVE                             R4 R1
       28 CALL                             R2 2 0
       29 GETIMPORT                        R2 K9 [task.defer]
       31 NEWCLOSURE                       R3 P1
       32 CAPTURE                          UPVAL U3
       33 CALL                             R2 1 0
       34 RETURN                           R0 0
       35 GETUPVAL                         R2 0
       36 JUMPIFNOT                        R2 ; [+4]
       37 GETIMPORT                        R2 K1 [print]
       39 LOADK                            R3 K10 ["[SystemMenu] PlaceManager acquired"]
       40 CALL                             R2 1 0
       41 GETUPVAL                         R2 4
       42 JUMPIF                           R2 ; [+2]
       43 NEWCLOSURE                       R2 P2
       44 CAPTURE                          VAL R1
       45 MOVE                             R3 R2
       46 CALL                             R3 0 1
       47 GETUPVAL                         R4 0
       48 JUMPIFNOT                        R4 ; [+5]
       49 GETIMPORT                        R4 K1 [print]
       51 LOADK                            R5 K11 ["[SystemMenu] Applying definitions; inside place:"]
       52 MOVE                             R6 R3
       53 CALL                             R4 2 0
       54 JUMPIFNOT                        R3 ; [+2]
       55 GETUPVAL                         R4 5
       56 JUMP                             ; [+1]
       57 GETUPVAL                         R4 6
       58 GETUPVAL                         R5 7
       59 JUMPIFNOT                        R5 ; [+4]
       60 GETUPVAL                         R5 7
       61 MOVE                             R6 R4
       62 CALL                             R5 1 0
       63 JUMP                             ; [+4]
       64 GETUPVAL                         R5 8
       65 GETUPVAL                         R6 2
       66 MOVE                             R7 R4
       67 CALL                             R5 2 0
       68 GETTABLEKS                       R3 R1 K12 ["PlaceDocPanelShown"]
       70 NEWCLOSURE                       R5 P3
       71 CAPTURE                          UPVAL U0
       72 CAPTURE                          UPVAL U5
       73 CAPTURE                          UPVAL U7
       74 CAPTURE                          UPVAL U8
       75 CAPTURE                          UPVAL U2
       76 NAMECALL                         R3 R3 K13 ["Connect"]
       78 CALL                             R3 2 1
       79 SETUPVAL                         R3 9
       80 GETTABLEKS                       R3 R1 K14 ["PlaceDocPanelClosed"]
       82 NEWCLOSURE                       R5 P4
       83 CAPTURE                          UPVAL U0
       84 CAPTURE                          UPVAL U6
       85 CAPTURE                          UPVAL U7
       86 CAPTURE                          UPVAL U8
       87 CAPTURE                          UPVAL U2
       88 NAMECALL                         R3 R3 K13 ["Connect"]
       90 CALL                             R3 2 1
       91 SETUPVAL                         R3 10
       92 GETUPVAL                         R3 12
       93 LOADK                            R5 K15 ["StudioLocaleId"]
       94 NAMECALL                         R3 R3 K16 ["GetPropertyChangedSignal"]
       96 CALL                             R3 2 1
       97 NEWCLOSURE                       R5 P5
       98 CAPTURE                          VAL R2
       99 CAPTURE                          UPVAL U0
      100 CAPTURE                          UPVAL U5
      101 CAPTURE                          UPVAL U6
      102 CAPTURE                          UPVAL U7
      103 CAPTURE                          UPVAL U8
      104 CAPTURE                          UPVAL U2
      105 NAMECALL                         R3 R3 K13 ["Connect"]
      107 CALL                             R3 2 1
      108 SETUPVAL                         R3 11
      109 GETUPVAL                         R3 0
      110 JUMPIFNOT                        R3 ; [+4]
      111 GETIMPORT                        R3 K1 [print]
      113 LOADK                            R4 K17 ["[SystemMenu] Definitions initialized and event listeners connected"]
      114 CALL                             R3 1 0
      115 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+4]
        2 GETIMPORT                        R0 K1 [print]
        4 LOADK                            R1 K2 ["[SystemMenu] Disconnecting event listeners"]
        5 CALL                             R0 1 0
        6 LOADB                            R0 1
        7 SETUPVAL                         R0 1
        8 GETUPVAL                         R0 2
        9 JUMPIFNOT                        R0 ; [+4]
       10 GETUPVAL                         R0 2
       11 NAMECALL                         R0 R0 K3 ["Disconnect"]
       13 CALL                             R0 1 0
       14 GETUPVAL                         R0 3
       15 JUMPIFNOT                        R0 ; [+4]
       16 GETUPVAL                         R0 3
       17 NAMECALL                         R0 R0 K3 ["Disconnect"]
       19 CALL                             R0 1 0
       20 GETUPVAL                         R0 4
       21 JUMPIFNOT                        R0 ; [+4]
       22 GETUPVAL                         R0 4
       23 NAMECALL                         R0 R0 K3 ["Disconnect"]
       25 CALL                             R0 1 0
       26 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["getFFlagEnableSystemMenuDebugLogging"]
        3 CALL                             R3 0 1
        4 NEWCLOSURE                       R4 P0
        5 CAPTURE                          VAL R3
        6 CAPTURE                          UPVAL U1
        7 CAPTURE                          UPVAL U2
        8 CAPTURE                          VAL R1
        9 CAPTURE                          UPVAL U3
       10 CAPTURE                          VAL R0
       11 LOADB                            R5 0
       12 LOADNIL                          R6
       13 LOADNIL                          R7
       14 LOADNIL                          R8
       15 NEWCLOSURE                       R9 P1
       16 CAPTURE                          VAL R3
       17 CAPTURE                          REF R5
       18 CAPTURE                          VAL R0
       19 CAPTURE                          VAL R9
       20 CAPTURE                          VAL R2
       21 CAPTURE                          UPVAL U1
       22 CAPTURE                          UPVAL U2
       23 CAPTURE                          VAL R1
       24 CAPTURE                          UPVAL U3
       25 CAPTURE                          REF R6
       26 CAPTURE                          REF R7
       27 CAPTURE                          REF R8
       28 CAPTURE                          UPVAL U4
       29 MOVE                             R10 R9
       30 CALL                             R10 0 0
       31 NEWCLOSURE                       R10 P2
       32 CAPTURE                          VAL R3
       33 CAPTURE                          REF R5
       34 CAPTURE                          REF R6
       35 CAPTURE                          REF R7
       36 CAPTURE                          REF R8
       37 CLOSEUPVALS                      R5
       38 RETURN                           R10 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["SystemMenu"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [game]
        9 LOADK                            R3 K6 ["StudioService"]
       10 NAMECALL                         R1 R1 K7 ["GetService"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K9 [require]
       15 GETTABLEKS                       R3 R0 K10 ["Bin"]
       17 GETTABLEKS                       R3 R3 K11 ["Common"]
       19 GETTABLEKS                       R3 R3 K12 ["defineLuaFlags"]
       21 CALL                             R2 1 1
       22 GETIMPORT                        R3 K9 [require]
       24 GETTABLEKS                       R4 R0 K13 ["Src"]
       26 GETTABLEKS                       R4 R4 K14 ["applySystemMenuDefinitions"]
       28 CALL                             R3 1 1
       29 GETIMPORT                        R4 K9 [require]
       31 GETTABLEKS                       R5 R0 K13 ["Src"]
       33 GETTABLEKS                       R5 R5 K15 ["Types"]
       35 CALL                             R4 1 1
       36 GETTABLEKS                       R5 R0 K13 ["Src"]
       38 GETTABLEKS                       R5 R5 K16 ["Resources"]
       40 GETTABLEKS                       R5 R5 K17 ["ControlDefinitions"]
       42 GETTABLEKS                       R5 R5 K18 ["SystemMenuControls"]
       44 GETTABLEKS                       R6 R5 K19 ["StartPage"]
       46 GETIMPORT                        R7 K9 [require]
       48 GETTABLEKS                       R8 R5 K20 ["AppMenu"]
       50 CALL                             R7 1 1
       51 GETIMPORT                        R8 K9 [require]
       53 GETTABLEKS                       R9 R5 K21 ["FileMenu"]
       55 CALL                             R8 1 1
       56 GETIMPORT                        R9 K9 [require]
       58 GETTABLEKS                       R10 R5 K22 ["EditMenu"]
       60 CALL                             R9 1 1
       61 GETIMPORT                        R10 K9 [require]
       63 GETTABLEKS                       R11 R5 K23 ["ViewMenu"]
       65 CALL                             R10 1 1
       66 GETIMPORT                        R11 K9 [require]
       68 GETTABLEKS                       R12 R5 K24 ["PluginsMenu"]
       70 CALL                             R11 1 1
       71 GETIMPORT                        R12 K9 [require]
       73 GETTABLEKS                       R13 R5 K25 ["TestMenu"]
       75 CALL                             R12 1 1
       76 GETIMPORT                        R13 K9 [require]
       78 GETTABLEKS                       R14 R5 K26 ["WindowMenu"]
       80 CALL                             R13 1 1
       81 GETIMPORT                        R14 K9 [require]
       83 GETTABLEKS                       R15 R5 K27 ["HelpMenu"]
       85 CALL                             R14 1 1
       86 GETIMPORT                        R15 K9 [require]
       88 GETTABLEKS                       R16 R6 K21 ["FileMenu"]
       90 CALL                             R15 1 1
       91 GETIMPORT                        R16 K9 [require]
       93 GETTABLEKS                       R17 R6 K24 ["PluginsMenu"]
       95 CALL                             R16 1 1
       96 GETIMPORT                        R17 K9 [require]
       98 GETTABLEKS                       R18 R6 K27 ["HelpMenu"]
      100 CALL                             R17 1 1
      101 NEWTABLE                         R18 0 8
      103 DUPTABLE                         R19 K32 [{["Id"] = "AppMenu", ["TitleKey"] = "Studio.SystemMenu.Title.AppMenu", ["Items"]}]
      104 SETTABLEKS                       R7 R19 K31 ["Items"]
      106 DUPTABLE                         R20 K35 [{["Id"] = "File", ["TitleKey"] = "Studio.Common.Action.File", ["Items"]}]
      107 SETTABLEKS                       R8 R20 K31 ["Items"]
      109 DUPTABLE                         R21 K38 [{["Id"] = "Edit", ["TitleKey"] = "Studio.SystemMenu.Title.Edit", ["Items"]}]
      110 SETTABLEKS                       R9 R21 K31 ["Items"]
      112 DUPTABLE                         R22 K41 [{["Id"] = "View", ["TitleKey"] = "Studio.SystemMenu.Title.View", ["Items"]}]
      113 SETTABLEKS                       R10 R22 K31 ["Items"]
      115 DUPTABLE                         R23 K44 [{["Id"] = "Plugins", ["TitleKey"] = "Studio.SystemMenu.Title.Plugins", ["Items"]}]
      116 SETTABLEKS                       R11 R23 K31 ["Items"]
      118 DUPTABLE                         R24 K47 [{["Id"] = "Test", ["TitleKey"] = "Studio.SystemMenu.Title.Test", ["Items"]}]
      119 SETTABLEKS                       R12 R24 K31 ["Items"]
      121 DUPTABLE                         R25 K50 [{["Id"] = "Window", ["TitleKey"] = "Studio.SystemMenu.Title.Window", ["Items"]}]
      122 SETTABLEKS                       R13 R25 K31 ["Items"]
      124 DUPTABLE                         R26 K53 [{["Id"] = "Help", ["TitleKey"] = "Studio.Common.Action.Help", ["Items"]}]
      125 SETTABLEKS                       R14 R26 K31 ["Items"]
      127 SETLIST                          R18 R19 8 [1]
      129 NEWTABLE                         R19 0 4
      131 DUPTABLE                         R20 K32 [{["Id"] = "AppMenu", ["TitleKey"] = "Studio.SystemMenu.Title.AppMenu", ["Items"]}]
      132 SETTABLEKS                       R7 R20 K31 ["Items"]
      134 DUPTABLE                         R21 K35 [{["Id"] = "File", ["TitleKey"] = "Studio.Common.Action.File", ["Items"]}]
      135 SETTABLEKS                       R15 R21 K31 ["Items"]
      137 DUPTABLE                         R22 K44 [{["Id"] = "Plugins", ["TitleKey"] = "Studio.SystemMenu.Title.Plugins", ["Items"]}]
      138 SETTABLEKS                       R16 R22 K31 ["Items"]
      140 DUPTABLE                         R23 K53 [{["Id"] = "Help", ["TitleKey"] = "Studio.Common.Action.Help", ["Items"]}]
      141 SETTABLEKS                       R17 R23 K31 ["Items"]
      143 SETLIST                          R19 R20 4 [1]
      145 DUPCLOSURE                       R20 K54 [PROTO_9]
      146 CAPTURE                          VAL R2
      147 CAPTURE                          VAL R18
      148 CAPTURE                          VAL R19
      149 CAPTURE                          VAL R3
      150 CAPTURE                          VAL R1
      151 RETURN                           R20 1
