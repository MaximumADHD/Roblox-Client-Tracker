PROTO_0:
        0 GETTABLEKS                       R1 R0 K0 ["Name"]
        2 JUMPIFNOT                        R1 ; [+11]
        3 GETIMPORT                        R1 K3 [string.find]
        5 GETIMPORT                        R2 K5 [string.lower]
        7 GETTABLEKS                       R3 R0 K0 ["Name"]
        9 CALL                             R2 1 1
       10 GETUPVAL                         R3 0
       11 LOADN                            R4 1
       12 LOADB                            R5 1
       13 CALL                             R1 4 1
       14 JUMPIFNOT                        R1 ; [+1]
       15 RETURN                           R0 1
       16 GETTABLEKS                       R2 R0 K6 ["Children"]
       18 JUMPIFNOT                        R2 ; [+5]
       19 GETTABLEKS                       R3 R0 K6 ["Children"]
       21 LENGTH                           R2 R3
       22 JUMPIFNOTEQKN                    R2 K7 [0] ; [+3]
       24 LOADNIL                          R2
       25 RETURN                           R2 1
       26 NEWTABLE                         R2 0 0
       28 LOADN                            R3 0
       29 GETTABLEKS                       R4 R0 K6 ["Children"]
       31 LOADNIL                          R5
       32 LOADNIL                          R6
       33 FORGPREP                         R4
       34 GETUPVAL                         R9 1
       35 MOVE                             R10 R8
       36 CALL                             R9 1 1
       37 JUMPIFNOT                        R9 ; [+11]
       38 FASTCALL2                        TABLE_INSERT R2 R9 ; [+5]
       40 MOVE                             R11 R2
       41 MOVE                             R12 R9
       42 GETIMPORT                        R10 K10 [table.insert]
       44 CALL                             R10 2 0
       45 GETTABLEKS                       R11 R9 K11 ["Size"]
       47 ORK                              R10 R11 K7 [0]
       48 ADD                              R3 R3 R10
       49 FORGLOOP                         R4 2 ; [-16]
       51 LENGTH                           R4 R2
       52 JUMPIFNOTEQKN                    R4 K7 [0] ; [+3]
       54 LOADNIL                          R4
       55 RETURN                           R4 1
       56 GETIMPORT                        R4 K13 [table.clone]
       58 MOVE                             R5 R0
       59 CALL                             R4 1 1
       60 SETTABLEKS                       R2 R4 K6 ["Children"]
       62 SETTABLEKS                       R3 R4 K11 ["Size"]
       64 RETURN                           R4 1

PROTO_1:
        0 JUMPIFNOT                        R0 ; [+3]
        1 JUMPIFNOT                        R1 ; [+2]
        2 JUMPIFNOTEQKS                    R1 K0 [""] ; [+2]
        4 RETURN                           R0 1
        5 GETIMPORT                        R2 K3 [string.lower]
        7 MOVE                             R3 R1
        8 CALL                             R2 1 1
        9 NEWCLOSURE                       R3 P0
       10 CAPTURE                          VAL R2
       11 CAPTURE                          VAL R3
       12 MOVE                             R4 R3
       13 MOVE                             R5 R0
       14 CALL                             R4 1 1
       15 RETURN                           R4 1

PROTO_2:
        0 GETUPVAL                         R1 0
        1 DUPTABLE                         R3 K1 [{"windowWidth"}]
        2 GETTABLEKS                       R4 R0 K2 ["AbsoluteSize"]
        4 GETTABLEKS                       R4 R4 K3 ["X"]
        6 SETTABLEKS                       R4 R3 K0 ["windowWidth"]
        8 NAMECALL                         R1 R1 K4 ["setState"]
       10 CALL                             R1 2 0
       11 RETURN                           R0 0

PROTO_3:
        0 DUPTABLE                         R1 K1 [{"enabled"}]
        1 GETTABLEKS                       R3 R0 K0 ["enabled"]
        3 NOT                              R2 R3
        4 SETTABLEKS                       R2 R1 K0 ["enabled"]
        6 RETURN                           R1 1

PROTO_4:
        0 GETUPVAL                         R0 0
        1 DUPCLOSURE                       R2 K0 [PROTO_3]
        2 NAMECALL                         R0 R0 K1 ["setState"]
        4 CALL                             R0 2 0
        5 GETUPVAL                         R0 0
        6 GETUPVAL                         R2 1
        7 NAMECALL                         R0 R0 K2 ["hookHeartbeat"]
        9 CALL                             R0 2 0
       10 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R1 0
        1 DUPTABLE                         R3 K1 [{"enabled"}]
        2 GETTABLEKS                       R4 R0 K2 ["Checked"]
        4 SETTABLEKS                       R4 R3 K0 ["enabled"]
        6 NAMECALL                         R1 R1 K3 ["setState"]
        8 CALL                             R1 2 0
        9 GETUPVAL                         R1 0
       10 GETUPVAL                         R3 1
       11 NAMECALL                         R1 R1 K4 ["hookHeartbeat"]
       13 CALL                             R1 2 0
       14 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETUPVAL                         R3 2
        3 NAMECALL                         R1 R1 K0 ["BindToChangedAsync"]
        5 CALL                             R1 2 1
        6 NEWCLOSURE                       R3 P0
        7 CAPTURE                          UPVAL U0
        8 CAPTURE                          UPVAL U3
        9 NAMECALL                         R1 R1 K1 ["Connect"]
       11 CALL                             R1 2 1
       12 SETTABLEKS                       R1 R0 K2 ["syncStateWithActionConnection"]
       14 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 0
        2 GETTABLEKS                       R2 R2 K0 ["isPaused"]
        4 NOT                              R1 R2
        5 SETTABLEKS                       R1 R0 K0 ["isPaused"]
        7 GETUPVAL                         R0 0
        8 DUPTABLE                         R2 K2 [{"paused"}]
        9 GETUPVAL                         R3 0
       10 GETTABLEKS                       R3 R3 K0 ["isPaused"]
       12 SETTABLEKS                       R3 R2 K1 ["paused"]
       14 NAMECALL                         R0 R0 K3 ["setState"]
       16 CALL                             R0 2 0
       17 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NAMECALL                         R0 R0 K0 ["ActivateAsync"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+1]
        2 RETURN                           R0 0
        3 GETUPVAL                         R0 1
        4 GETTABLEKS                       R0 R0 K0 ["state"]
        6 GETTABLEKS                       R0 R0 K1 ["enabled"]
        8 JUMPIFNOT                        R0 ; [+6]
        9 GETIMPORT                        R0 K4 [task.spawn]
       11 NEWCLOSURE                       R1 P0
       12 CAPTURE                          UPVAL U2
       13 CAPTURE                          UPVAL U3
       14 CALL                             R0 1 0
       15 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NAMECALL                         R0 R0 K0 ["ActivateAsync"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_11:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["state"]
        3 GETTABLEKS                       R1 R1 K1 ["enabled"]
        5 JUMPIFEQ                         R0 R1 ; [+7]
        7 GETIMPORT                        R1 K4 [task.spawn]
        9 NEWCLOSURE                       R2 P0
       10 CAPTURE                          UPVAL U1
       11 CAPTURE                          UPVAL U2
       12 CALL                             R1 1 0
       13 RETURN                           R0 0

PROTO_12:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NAMECALL                         R0 R0 K0 ["ActivateAsync"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_13:
        0 GETTABLEKS                       R1 R0 K0 ["Enabled"]
        2 GETUPVAL                         R2 0
        3 GETTABLEKS                       R2 R2 K1 ["state"]
        5 GETTABLEKS                       R2 R2 K2 ["enabled"]
        7 JUMPIFEQ                         R1 R2 ; [+7]
        9 GETIMPORT                        R1 K5 [task.spawn]
       11 NEWCLOSURE                       R2 P0
       12 CAPTURE                          UPVAL U1
       13 CAPTURE                          UPVAL U2
       14 CALL                             R1 1 0
       15 RETURN                           R0 0

PROTO_14:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["props"]
        3 GETTABLEKS                       R1 R1 K1 ["PluginLoaderContext"]
        5 GETTABLEKS                       R1 R1 K2 ["actionTriggeredSignals"]
        7 GETTABLEN                        R0 R1 1
        8 GETUPVAL                         R1 0
        9 GETUPVAL                         R4 0
       10 GETTABLEKS                       R4 R4 K3 ["toggleEnabled"]
       12 NAMECALL                         R2 R0 K4 ["Connect"]
       14 CALL                             R2 2 1
       15 SETTABLEKS                       R2 R1 K5 ["actionActivatedConnection"]
       17 RETURN                           R0 0

PROTO_15:
        0 NEWTABLE                         R0 0 0
        2 RETURN                           R0 1

PROTO_16:
        0 JUMPIFNOT                        R0 ; [+5]
        1 GETTABLEKS                       R1 R0 K0 ["source"]
        3 JUMPIFNOTEQKS                    R1 K1 ["reapply"] ; [+2]
        5 RETURN                           R0 0
        6 MOVE                             R1 R0
        7 JUMPIFNOT                        R1 ; [+2]
        8 GETTABLEKS                       R1 R0 K2 ["idsHash"]
       10 MOVE                             R2 R1
       11 JUMPIFNOT                        R2 ; [+4]
       12 GETIMPORT                        R2 K4 [next]
       14 MOVE                             R3 R1
       15 CALL                             R2 1 1
       16 GETUPVAL                         R3 0
       17 DUPTABLE                         R5 K6 [{"selectedIdsHash"}]
       18 JUMPIFNOT                        R2 ; [+2]
       19 MOVE                             R6 R1
       20 JUMP                             ; [+3]
       21 GETUPVAL                         R6 1
       22 GETTABLEKS                       R6 R6 K7 ["None"]
       24 SETTABLEKS                       R6 R5 K5 ["selectedIdsHash"]
       26 NAMECALL                         R3 R3 K8 ["setState"]
       28 CALL                             R3 2 0
       29 RETURN                           R0 0

PROTO_17:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+3]
        2 GETUPVAL                         R0 0
        3 GETTABLEKS                       R0 R0 K0 ["Id"]
        5 JUMPIF                           R0 ; [+1]
        6 RETURN                           R0 0
        7 GETUPVAL                         R1 1
        8 JUMPIFNOT                        R1 ; [+10]
        9 GETUPVAL                         R1 1
       10 GETTABLEKS                       R1 R1 K1 ["onRightClick"]
       12 JUMPIFNOT                        R1 ; [+6]
       13 GETUPVAL                         R1 1
       14 GETTABLEKS                       R1 R1 K1 ["onRightClick"]
       16 MOVE                             R2 R0
       17 CALL                             R1 1 0
       18 RETURN                           R0 0
       19 GETUPVAL                         R1 2
       20 JUMPIF                           R1 ; [+23]
       21 GETUPVAL                         R1 1
       22 JUMPIFNOT                        R1 ; [+9]
       23 GETUPVAL                         R1 1
       24 GETTABLEKS                       R1 R1 K2 ["getNodeById"]
       26 JUMPIFNOT                        R1 ; [+5]
       27 GETUPVAL                         R1 1
       28 GETTABLEKS                       R1 R1 K2 ["getNodeById"]
       30 MOVE                             R2 R0
       31 CALL                             R1 1 1
       32 JUMPIFNOT                        R1 ; [+3]
       33 GETTABLEKS                       R2 R1 K3 ["path"]
       35 JUMPIF                           R2 ; [+1]
       36 RETURN                           R0 0
       37 GETUPVAL                         R2 3
       38 LOADK                            R4 K4 ["SelectInstanceByPath"]
       39 GETTABLEKS                       R5 R1 K3 ["path"]
       41 NAMECALL                         R2 R2 K5 ["CallAssetPluginAsync"]
       43 CALL                             R2 3 0
       44 RETURN                           R0 0

PROTO_18:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["state"]
        3 GETTABLEKS                       R1 R1 K1 ["selectedCategory"]
        5 JUMPIFNOT                        R1 ; [+7]
        6 GETUPVAL                         R1 0
        7 GETTABLEKS                       R1 R1 K0 ["state"]
        9 GETTABLEKS                       R1 R1 K1 ["selectedCategory"]
       11 GETTABLEKS                       R1 R1 K2 ["module"]
       13 JUMPIFNOT                        R1 ; [+4]
       14 GETTABLEKS                       R2 R1 K3 ["syncWithExplorer"]
       16 JUMPIFNOT                        R2 ; [+1]
       17 RETURN                           R0 0
       18 GETUPVAL                         R2 1
       19 JUMPIFNOT                        R2 ; [+5]
       20 JUMPIFNOT                        R1 ; [+3]
       21 GETTABLEKS                       R2 R1 K4 ["onRightClick"]
       23 JUMPIF                           R2 ; [+1]
       24 RETURN                           R0 0
       25 NEWTABLE                         R2 0 0
       27 NEWTABLE                         R3 0 0
       29 DUPTABLE                         R4 K7 [{"Text", "OnItemClicked"}]
       30 GETUPVAL                         R5 0
       31 GETTABLEKS                       R5 R5 K8 ["localization"]
       33 LOADK                            R7 K9 ["ContextMenu"]
       34 LOADK                            R8 K10 ["SelectInstances"]
       35 NAMECALL                         R5 R5 K11 ["getText"]
       37 CALL                             R5 3 1
       38 SETTABLEKS                       R5 R4 K5 ["Text"]
       40 NEWCLOSURE                       R5 P0
       41 CAPTURE                          VAL R0
       42 CAPTURE                          VAL R1
       43 CAPTURE                          UPVAL U1
       44 CAPTURE                          UPVAL U2
       45 SETTABLEKS                       R5 R4 K6 ["OnItemClicked"]
       47 SETTABLEKS                       R4 R2 K12 ["SelectInstance"]
       49 FASTCALL2K                       TABLE_INSERT R3 K12 ; [+5]
       51 MOVE                             R5 R3
       52 LOADK                            R6 K12 ["SelectInstance"]
       53 GETIMPORT                        R4 K15 [table.insert]
       55 CALL                             R4 2 0
       56 GETUPVAL                         R4 0
       57 GETTABLEKS                       R4 R4 K16 ["props"]
       59 GETTABLEKS                       R4 R4 K17 ["Plugin"]
       61 GETUPVAL                         R5 3
       62 GETTABLEKS                       R5 R5 K18 ["UI"]
       64 GETTABLEKS                       R5 R5 K19 ["showContextMenu"]
       66 MOVE                             R6 R4
       67 MOVE                             R7 R2
       68 MOVE                             R8 R3
       69 CALL                             R5 3 0
       70 RETURN                           R0 0

PROTO_19:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["selectionManager"]
        3 MOVE                             R3 R0
        4 NAMECALL                         R1 R1 K1 ["selectFromList"]
        6 CALL                             R1 2 0
        7 RETURN                           R0 0

PROTO_20:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["selectionManager"]
        3 MOVE                             R3 R0
        4 NAMECALL                         R1 R1 K1 ["forceSelectFromList"]
        6 CALL                             R1 2 0
        7 RETURN                           R0 0

PROTO_21:
        0 GETUPVAL                         R1 0
        1 DUPTABLE                         R3 K1 [{"windowHeight"}]
        2 GETTABLEKS                       R4 R0 K2 ["AbsoluteSize"]
        4 GETTABLEKS                       R4 R4 K3 ["Y"]
        6 SETTABLEKS                       R4 R3 K0 ["windowHeight"]
        8 NAMECALL                         R1 R1 K4 ["setState"]
       10 CALL                             R1 2 0
       11 RETURN                           R0 0

PROTO_22:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["setScrollHeight"]
        3 GETTABLEKS                       R2 R0 K1 ["CanvasPosition"]
        5 GETTABLEKS                       R2 R2 K2 ["Y"]
        7 CALL                             R1 1 0
        8 RETURN                           R0 0

PROTO_23:
        0 LOADB                            R2 0
        1 SETTABLEKS                       R2 R0 K0 ["isPaused"]
        3 LOADB                            R2 0
        4 SETTABLEKS                       R2 R0 K1 ["forceUpdateOnce"]
        6 DUPTABLE                         R2 K19 [{["selectedIdsHash"] = , ["enabled"] = False, ["windowHeight"] = 0, ["windowWidth"] = 0, ["paused"] = False, ["searchTerm"] = "", ["filterMenuOpen"] = False, ["filterState"] = , ["warningIndex"] = 1, ["selectedCategory"] = , ["availableDataModels"], ["targetDataModel"] = }]
        7 NEWTABLE                         R3 0 0
        9 SETTABLEKS                       R3 R2 K17 ["availableDataModels"]
       11 SETTABLEKS                       R2 R0 K20 ["state"]
       13 NEWCLOSURE                       R2 P0
       14 CAPTURE                          VAL R0
       15 SETTABLEKS                       R2 R0 K21 ["onHeaderSizeChange"]
       17 NEWCLOSURE                       R2 P1
       18 CAPTURE                          VAL R0
       19 CAPTURE                          VAL R1
       20 SETTABLEKS                       R2 R0 K22 ["toggleEnabled"]
       22 GETTABLEKS                       R2 R1 K23 ["Plugin"]
       24 LOADK                            R4 K24 ["Actions"]
       25 NAMECALL                         R2 R2 K25 ["GetPluginComponent"]
       27 CALL                             R2 2 1
       28 GETIMPORT                        R3 K28 [task.spawn]
       30 NEWCLOSURE                       R4 P2
       31 CAPTURE                          VAL R0
       32 CAPTURE                          VAL R2
       33 CAPTURE                          UPVAL U0
       34 CAPTURE                          VAL R1
       35 CALL                             R3 1 0
       36 NEWCLOSURE                       R3 P3
       37 CAPTURE                          VAL R0
       38 SETTABLEKS                       R3 R0 K29 ["togglePause"]
       40 NEWCLOSURE                       R3 P4
       41 CAPTURE                          UPVAL U1
       42 CAPTURE                          VAL R0
       43 CAPTURE                          VAL R2
       44 CAPTURE                          UPVAL U0
       45 SETTABLEKS                       R3 R0 K30 ["onClose"]
       47 NEWCLOSURE                       R3 P5
       48 CAPTURE                          VAL R0
       49 CAPTURE                          VAL R2
       50 CAPTURE                          UPVAL U0
       51 SETTABLEKS                       R3 R0 K31 ["onRestore"]
       53 NEWCLOSURE                       R3 P6
       54 CAPTURE                          VAL R0
       55 CAPTURE                          VAL R2
       56 CAPTURE                          UPVAL U0
       57 SETTABLEKS                       R3 R0 K32 ["onWidgetEnabledChanged"]
       59 NEWCLOSURE                       R3 P7
       60 CAPTURE                          VAL R0
       61 SETTABLEKS                       R3 R0 K33 ["onDockWidgetCreated"]
       63 GETUPVAL                         R3 2
       64 GETTABLEKS                       R3 R3 K34 ["Localization"]
       66 GETTABLEKS                       R3 R3 K35 ["new"]
       68 DUPTABLE                         R4 K40 [{["stringResourceTable"], ["translationResourceTable"], ["pluginName"] = "SceneAnalysis"}]
       69 GETUPVAL                         R5 3
       70 SETTABLEKS                       R5 R4 K36 ["stringResourceTable"]
       72 GETUPVAL                         R5 4
       73 SETTABLEKS                       R5 R4 K37 ["translationResourceTable"]
       75 CALL                             R3 1 1
       76 SETTABLEKS                       R3 R0 K41 ["localization"]
       78 GETUPVAL                         R3 2
       79 GETTABLEKS                       R3 R3 K42 ["Analytics"]
       81 GETTABLEKS                       R3 R3 K35 ["new"]
       83 DUPCLOSURE                       R4 K43 [PROTO_15]
       84 NEWTABLE                         R5 0 0
       86 CALL                             R3 2 1
       87 SETTABLEKS                       R3 R0 K44 ["analytics"]
       89 GETUPVAL                         R3 5
       90 GETTABLEKS                       R3 R3 K45 ["createRef"]
       92 CALL                             R3 0 1
       93 SETTABLEKS                       R3 R0 K46 ["treemapRef"]
       95 LOADN                            R3 0
       96 SETTABLEKS                       R3 R0 K47 ["timeOfNextAutomaticUpdate"]
       98 LOADN                            R3 1
       99 SETTABLEKS                       R3 R0 K48 ["delayBetweenAutomaticUpdates"]
      101 MOVE                             R5 R1
      102 NAMECALL                         R3 R0 K49 ["hookHeartbeat"]
      104 CALL                             R3 2 0
      105 GETUPVAL                         R3 6
      106 GETTABLEKS                       R3 R3 K50 ["create"]
      108 LOADN                            R4 0
      109 CALL                             R3 1 2
      110 SETTABLEKS                       R3 R0 K51 ["scrollHeightObservable"]
      112 SETTABLEKS                       R4 R0 K52 ["setScrollHeight"]
      114 GETUPVAL                         R3 5
      115 GETTABLEKS                       R3 R3 K45 ["createRef"]
      117 CALL                             R3 0 1
      118 SETTABLEKS                       R3 R0 K53 ["scrollRef"]
      120 GETUPVAL                         R3 5
      121 GETTABLEKS                       R3 R3 K45 ["createRef"]
      123 CALL                             R3 0 1
      124 SETTABLEKS                       R3 R0 K54 ["virtualizedListRef"]
      126 GETUPVAL                         R3 7
      127 GETTABLEKS                       R3 R3 K35 ["new"]
      129 DUPTABLE                         R4 K57 [{"treemapRef", "listRef", "plugin"}]
      130 GETTABLEKS                       R5 R0 K46 ["treemapRef"]
      132 SETTABLEKS                       R5 R4 K46 ["treemapRef"]
      134 GETTABLEKS                       R5 R0 K54 ["virtualizedListRef"]
      136 SETTABLEKS                       R5 R4 K55 ["listRef"]
      138 GETTABLEKS                       R5 R1 K23 ["Plugin"]
      140 SETTABLEKS                       R5 R4 K56 ["plugin"]
      142 CALL                             R3 1 1
      143 SETTABLEKS                       R3 R0 K58 ["selectionManager"]
      145 GETTABLEKS                       R3 R0 K58 ["selectionManager"]
      147 LOADB                            R5 1
      148 NAMECALL                         R3 R3 K59 ["setDeselectOnReselect"]
      150 CALL                             R3 2 0
      151 GETTABLEKS                       R3 R0 K58 ["selectionManager"]
      153 NAMECALL                         R3 R3 K60 ["getSelectionObservable"]
      155 CALL                             R3 1 1
      156 GETTABLEKS                       R3 R3 K61 ["changedSignal"]
      158 NEWCLOSURE                       R5 P9
      159 CAPTURE                          VAL R0
      160 CAPTURE                          UPVAL U8
      161 NAMECALL                         R3 R3 K62 ["Connect"]
      163 CALL                             R3 2 0
      164 NEWCLOSURE                       R3 P10
      165 CAPTURE                          VAL R0
      166 CAPTURE                          UPVAL U1
      167 CAPTURE                          UPVAL U9
      168 CAPTURE                          UPVAL U10
      169 SETTABLEKS                       R3 R0 K63 ["onNodeRightClicked"]
      171 GETUPVAL                         R3 11
      172 GETTABLEKS                       R3 R3 K35 ["new"]
      174 GETTABLEKS                       R4 R0 K58 ["selectionManager"]
      176 GETTABLEKS                       R5 R0 K63 ["onNodeRightClicked"]
      178 CALL                             R3 2 1
      179 SETTABLEKS                       R3 R0 K64 ["treemapContext"]
      181 NEWCLOSURE                       R3 P11
      182 CAPTURE                          VAL R0
      183 SETTABLEKS                       R3 R0 K65 ["onNodeClicked"]
      185 NEWCLOSURE                       R3 P12
      186 CAPTURE                          VAL R0
      187 SETTABLEKS                       R3 R0 K66 ["onListNodeRightClicked"]
      189 NEWCLOSURE                       R3 P13
      190 CAPTURE                          VAL R0
      191 SETTABLEKS                       R3 R0 K67 ["onAbsoluteSizeChange"]
      193 NEWCLOSURE                       R3 P14
      194 CAPTURE                          VAL R0
      195 SETTABLEKS                       R3 R0 K68 ["onCanvasPositionChange"]
      197 GETUPVAL                         R3 12
      198 GETTABLEKS                       R3 R3 K35 ["new"]
      200 CALL                             R3 0 1
      201 SETTABLEKS                       R3 R0 K69 ["DEPRECATED_stylizer"]
      203 GETUPVAL                         R3 13
      204 GETTABLEKS                       R3 R3 K70 ["Util"]
      206 GETTABLEKS                       R3 R3 K71 ["createFoundationDesignBinding"]
      208 CALL                             R3 0 2
      209 SETTABLEKS                       R4 R0 K72 ["onFoundationStyleSheetChange"]
      211 GETUPVAL                         R5 14
      212 GETTABLEKS                       R6 R1 K23 ["Plugin"]
      214 LOADNIL                          R7
      215 LOADNIL                          R8
      216 NEWTABLE                         R9 0 1
      218 MOVE                             R10 R3
      219 SETLIST                          R9 R10 1 [1]
      221 CALL                             R5 4 1
      222 SETTABLEKS                       R5 R0 K73 ["design"]
      224 NEWTABLE                         R5 0 6
      226 DUPTABLE                         R6 K81 [{["id"] = "Unparented", ["text"], ["module"], ["valueFormat"] = "instanceCount", ["colorRamp"]}]
      227 GETTABLEKS                       R7 R0 K41 ["localization"]
      229 LOADK                            R9 K82 ["Categories"]
      230 LOADK                            R10 K83 ["UnparentedInstances"]
      231 NAMECALL                         R7 R7 K84 ["getText"]
      233 CALL                             R7 3 1
      234 SETTABLEKS                       R7 R6 K76 ["text"]
      236 GETUPVAL                         R7 15
      237 SETTABLEKS                       R7 R6 K77 ["module"]
      239 GETUPVAL                         R7 16
      240 GETTABLEKS                       R7 R7 K85 ["Default"]
      242 SETTABLEKS                       R7 R6 K80 ["colorRamp"]
      244 DUPTABLE                         R7 K88 [{["id"] = "Script", ["text"], ["module"], ["valueFormat"] = "memory", ["colorRamp"]}]
      245 GETTABLEKS                       R8 R0 K41 ["localization"]
      247 LOADK                            R10 K82 ["Categories"]
      248 LOADK                            R11 K89 ["ScriptMemoryUsage"]
      249 NAMECALL                         R8 R8 K84 ["getText"]
      251 CALL                             R8 3 1
      252 SETTABLEKS                       R8 R7 K76 ["text"]
      254 GETUPVAL                         R8 17
      255 SETTABLEKS                       R8 R7 K77 ["module"]
      257 GETUPVAL                         R8 16
      258 GETTABLEKS                       R8 R8 K90 ["IceBlue"]
      260 SETTABLEKS                       R8 R7 K80 ["colorRamp"]
      262 DUPTABLE                         R8 K93 [{["id"] = "Triangles", ["text"], ["module"], ["valueFormat"] = "count", ["colorRamp"]}]
      263 GETTABLEKS                       R9 R0 K41 ["localization"]
      265 LOADK                            R11 K82 ["Categories"]
      266 LOADK                            R12 K94 ["SceneTriangles"]
      267 NAMECALL                         R9 R9 K84 ["getText"]
      269 CALL                             R9 3 1
      270 SETTABLEKS                       R9 R8 K76 ["text"]
      272 GETUPVAL                         R9 18
      273 SETTABLEKS                       R9 R8 K77 ["module"]
      275 GETUPVAL                         R9 16
      276 GETTABLEKS                       R9 R9 K95 ["Forest"]
      278 SETTABLEKS                       R9 R8 K80 ["colorRamp"]
      280 DUPTABLE                         R9 K97 [{["id"] = "InstanceComposition", ["text"], ["module"], ["valueFormat"] = "instanceCount", ["colorRamp"]}]
      281 GETTABLEKS                       R10 R0 K41 ["localization"]
      283 LOADK                            R12 K82 ["Categories"]
      284 LOADK                            R13 K96 ["InstanceComposition"]
      285 NAMECALL                         R10 R10 K84 ["getText"]
      287 CALL                             R10 3 1
      288 SETTABLEKS                       R10 R9 K76 ["text"]
      290 GETUPVAL                         R10 19
      291 SETTABLEKS                       R10 R9 K77 ["module"]
      293 GETUPVAL                         R10 16
      294 GETTABLEKS                       R10 R10 K85 ["Default"]
      296 SETTABLEKS                       R10 R9 K80 ["colorRamp"]
      298 DUPTABLE                         R10 K99 [{["id"] = "Audio", ["text"], ["module"], ["valueFormat"] = "memory", ["colorRamp"]}]
      299 GETTABLEKS                       R11 R0 K41 ["localization"]
      301 LOADK                            R13 K82 ["Categories"]
      302 LOADK                            R14 K100 ["AudioMemory"]
      303 NAMECALL                         R11 R11 K84 ["getText"]
      305 CALL                             R11 3 1
      306 SETTABLEKS                       R11 R10 K76 ["text"]
      308 GETUPVAL                         R11 20
      309 SETTABLEKS                       R11 R10 K77 ["module"]
      311 GETUPVAL                         R11 16
      312 GETTABLEKS                       R11 R11 K90 ["IceBlue"]
      314 SETTABLEKS                       R11 R10 K80 ["colorRamp"]
      316 DUPTABLE                         R11 K102 [{["id"] = "Animation", ["text"], ["module"], ["valueFormat"] = "memory", ["colorRamp"]}]
      317 GETTABLEKS                       R12 R0 K41 ["localization"]
      319 LOADK                            R14 K82 ["Categories"]
      320 LOADK                            R15 K103 ["AnimationMemory"]
      321 NAMECALL                         R12 R12 K84 ["getText"]
      323 CALL                             R12 3 1
      324 SETTABLEKS                       R12 R11 K76 ["text"]
      326 GETUPVAL                         R12 21
      327 SETTABLEKS                       R12 R11 K77 ["module"]
      329 GETUPVAL                         R12 16
      330 GETTABLEKS                       R12 R12 K90 ["IceBlue"]
      332 SETTABLEKS                       R12 R11 K80 ["colorRamp"]
      334 SETLIST                          R5 R6 6 [1]
      336 SETTABLEKS                       R5 R0 K104 ["categories"]
      338 GETUPVAL                         R5 22
      339 JUMPIFNOT                        R5 ; [+25]
      340 GETTABLEKS                       R6 R0 K104 ["categories"]
      342 DUPTABLE                         R7 K106 [{["id"] = "CollisionGeometry", ["text"], ["module"], ["valueFormat"] = "memory", ["colorRamp"]}]
      343 GETTABLEKS                       R8 R0 K41 ["localization"]
      345 LOADK                            R10 K82 ["Categories"]
      346 LOADK                            R11 K107 ["CollisionGeometryMemory"]
      347 NAMECALL                         R8 R8 K84 ["getText"]
      349 CALL                             R8 3 1
      350 SETTABLEKS                       R8 R7 K76 ["text"]
      352 GETUPVAL                         R8 23
      353 SETTABLEKS                       R8 R7 K77 ["module"]
      355 GETUPVAL                         R8 16
      356 GETTABLEKS                       R8 R8 K90 ["IceBlue"]
      358 SETTABLEKS                       R8 R7 K80 ["colorRamp"]
      360 FASTCALL2                        TABLE_INSERT R6 R7 ; [+3]
      362 GETIMPORT                        R5 K110 [table.insert]
      364 CALL                             R5 2 0
      365 GETUPVAL                         R5 24
      366 JUMPIFNOT                        R5 ; [+25]
      367 GETTABLEKS                       R6 R0 K104 ["categories"]
      369 LOADN                            R7 4
      370 DUPTABLE                         R8 K112 [{["id"] = "SceneGeometry", ["text"], ["module"], ["valueFormat"] = "count", ["colorRamp"]}]
      371 GETTABLEKS                       R9 R0 K41 ["localization"]
      373 LOADK                            R11 K82 ["Categories"]
      374 LOADK                            R12 K111 ["SceneGeometry"]
      375 NAMECALL                         R9 R9 K84 ["getText"]
      377 CALL                             R9 3 1
      378 SETTABLEKS                       R9 R8 K76 ["text"]
      380 GETUPVAL                         R9 25
      381 SETTABLEKS                       R9 R8 K77 ["module"]
      383 GETUPVAL                         R9 16
      384 GETTABLEKS                       R9 R9 K85 ["Default"]
      386 SETTABLEKS                       R9 R8 K80 ["colorRamp"]
      388 FASTCALL                         TABLE_INSERT ; [+2]
      389 GETIMPORT                        R5 K110 [table.insert]
      391 CALL                             R5 3 0
      392 GETTABLEKS                       R6 R0 K104 ["categories"]
      394 GETTABLEN                        R5 R6 4
      395 GETTABLEKS                       R6 R0 K104 ["categories"]
      397 LOADNIL                          R7
      398 LOADNIL                          R8
      399 FORGPREP                         R6
      400 GETTABLEKS                       R11 R10 K74 ["id"]
      402 JUMPIFNOTEQKS                    R11 K96 ["InstanceComposition"] ; [+3]
      404 MOVE                             R5 R10
      405 JUMP                             ; [+2]
      406 FORGLOOP                         R6 2 ; [-7]
      408 DUPTABLE                         R8 K113 [{"selectedCategory"}]
      409 SETTABLEKS                       R5 R8 K16 ["selectedCategory"]
      411 NAMECALL                         R6 R0 K114 ["setState"]
      413 CALL                             R6 2 0
      414 GETTABLEKS                       R6 R0 K58 ["selectionManager"]
      416 GETTABLEKS                       R8 R5 K77 ["module"]
      418 NAMECALL                         R6 R6 K115 ["setQuery"]
      420 CALL                             R6 2 0
      421 GETUPVAL                         R6 26
      422 JUMPIFNOT                        R6 ; [+4]
      423 MOVE                             R8 R1
      424 NAMECALL                         R6 R0 K116 ["setupDataModelPicker"]
      426 CALL                             R6 2 0
      427 RETURN                           R0 0

PROTO_24:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["mdiInstance"]
        3 JUMPIFNOT                        R0 ; [+5]
        4 GETUPVAL                         R0 0
        5 GETTABLEKS                       R0 R0 K0 ["mdiInstance"]
        7 GETTABLEKS                       R0 R0 K1 ["FocusedDataModelSession"]
        9 JUMPIFNOT                        R0 ; [+7]
       10 GETUPVAL                         R1 1
       11 GETTABLEKS                       R1 R1 K2 ["toName"]
       13 GETTABLEKS                       R2 R0 K3 ["CurrentDataModelType"]
       15 CALL                             R1 1 -1
       16 RETURN                           R1 -1
       17 LOADNIL                          R1
       18 RETURN                           R1 1

PROTO_25:
        0 NEWCLOSURE                       R2 P0
        1 CAPTURE                          VAL R0
        2 CAPTURE                          UPVAL U0
        3 FASTPCALL                        pcall 1 ; [+2]
        4 GETIMPORT                        R1 K1 [pcall]
        6 CALL                             R1 1 2
        7 JUMPIFNOT                        R1 ; [+2]
        8 MOVE                             R3 R2
        9 JUMPIF                           R3 ; [+1]
       10 LOADK                            R3 K2 ["Edit"]
       11 RETURN                           R3 1

PROTO_26:
        0 GETTABLEKS                       R2 R0 K0 ["localization"]
        2 JUMPIFNOTEQKS                    R1 K1 ["Edit"] ; [+7]
        4 LOADK                            R5 K2 ["DataModel"]
        5 LOADK                            R6 K1 ["Edit"]
        6 NAMECALL                         R3 R2 K3 ["getText"]
        8 CALL                             R3 3 -1
        9 RETURN                           R3 -1
       10 JUMPIFNOTEQKS                    R1 K4 ["PlayServer"] ; [+7]
       12 LOADK                            R5 K2 ["DataModel"]
       13 LOADK                            R6 K5 ["Server"]
       14 NAMECALL                         R3 R2 K3 ["getText"]
       16 CALL                             R3 3 -1
       17 RETURN                           R3 -1
       18 JUMPIFNOTEQKS                    R1 K6 ["PlayClient"] ; [+8]
       20 LOADK                            R5 K2 ["DataModel"]
       21 LOADK                            R6 K7 ["ClientNumbered"]
       22 DUPTABLE                         R7 K10 [{["number"] = "1"}]
       23 NAMECALL                         R3 R2 K3 ["getText"]
       25 CALL                             R3 4 -1
       26 RETURN                           R3 -1
       27 MOVE                             R3 R1
       28 JUMPIFNOT                        R3 ; [+5]
       29 GETIMPORT                        R3 K13 [string.match]
       31 MOVE                             R4 R1
       32 LOADK                            R5 K14 ["^PlayClient_(%d+)$"]
       33 CALL                             R3 2 1
       34 JUMPIFNOT                        R3 ; [+9]
       35 LOADK                            R6 K2 ["DataModel"]
       36 LOADK                            R7 K7 ["ClientNumbered"]
       37 DUPTABLE                         R8 K15 [{"number"}]
       38 SETTABLEKS                       R3 R8 K8 ["number"]
       40 NAMECALL                         R4 R2 K3 ["getText"]
       42 CALL                             R4 4 -1
       43 RETURN                           R4 -1
       44 GETUPVAL                         R4 0
       45 GETTABLEKS                       R4 R4 K16 ["toLabel"]
       47 MOVE                             R5 R1
       48 CALL                             R4 1 -1
       49 RETURN                           R4 -1

PROTO_27:
        0 NEWTABLE                         R2 0 0
        2 MOVE                             R3 R1
        3 LOADNIL                          R4
        4 LOADNIL                          R5
        5 FORGPREP                         R3
        6 DUPTABLE                         R10 K2 [{"id", "text"}]
        7 SETTABLEKS                       R7 R10 K0 ["id"]
        9 MOVE                             R13 R7
       10 NAMECALL                         R11 R0 K3 ["dataModelLabel"]
       12 CALL                             R11 2 1
       13 SETTABLEKS                       R11 R10 K1 ["text"]
       15 FASTCALL2                        TABLE_INSERT R2 R10 ; [+4]
       17 MOVE                             R9 R2
       18 GETIMPORT                        R8 K6 [table.insert]
       20 CALL                             R8 2 0
       21 FORGLOOP                         R3 2 ; [-16]
       23 RETURN                           R2 1

PROTO_28:
        0 GETUPVAL                         R2 0
        1 MOVE                             R4 R1
        2 NAMECALL                         R2 R2 K0 ["setTargetDataModel"]
        4 CALL                             R2 2 0
        5 GETTABLEKS                       R2 R0 K1 ["state"]
        7 GETTABLEKS                       R2 R2 K2 ["selectedCategory"]
        9 JUMPIFNOT                        R2 ; [+6]
       10 GETTABLEKS                       R2 R0 K1 ["state"]
       12 GETTABLEKS                       R2 R2 K2 ["selectedCategory"]
       14 GETTABLEKS                       R2 R2 K3 ["module"]
       16 JUMPIFNOT                        R2 ; [+12]
       17 GETTABLEKS                       R3 R2 K4 ["reset"]
       19 JUMPIFNOT                        R3 ; [+3]
       20 GETTABLEKS                       R3 R2 K4 ["reset"]
       22 CALL                             R3 0 0
       23 GETTABLEKS                       R3 R2 K5 ["clearBaselines"]
       25 JUMPIFNOT                        R3 ; [+3]
       26 GETTABLEKS                       R3 R2 K5 ["clearBaselines"]
       28 CALL                             R3 0 0
       29 GETTABLEKS                       R3 R0 K6 ["selectionManager"]
       31 NAMECALL                         R3 R3 K7 ["clear"]
       33 CALL                             R3 1 0
       34 LOADN                            R3 0
       35 SETTABLEKS                       R3 R0 K8 ["timeOfNextAutomaticUpdate"]
       37 LOADB                            R3 1
       38 SETTABLEKS                       R3 R0 K9 ["forceUpdateOnce"]
       40 DUPTABLE                         R5 K11 [{"targetDataModel"}]
       41 SETTABLEKS                       R1 R5 K10 ["targetDataModel"]
       43 NAMECALL                         R3 R0 K12 ["setState"]
       45 CALL                             R3 2 0
       46 RETURN                           R0 0

PROTO_29:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["Plugin"]
        3 GETTABLEKS                       R0 R0 K1 ["MultipleDocumentInterfaceInstance"]
        5 RETURN                           R0 1

PROTO_30:
        0 GETUPVAL                         R1 0
        1 DUPTABLE                         R3 K1 [{"availableDataModels"}]
        2 GETUPVAL                         R4 0
        3 MOVE                             R6 R0
        4 NAMECALL                         R4 R4 K2 ["buildDataModelItems"]
        6 CALL                             R4 2 1
        7 SETTABLEKS                       R4 R3 K0 ["availableDataModels"]
        9 NAMECALL                         R1 R1 K3 ["setState"]
       11 CALL                             R1 2 0
       12 GETUPVAL                         R1 0
       13 MOVE                             R3 R0
       14 NAMECALL                         R1 R1 K4 ["recoverIfTargetGone"]
       16 CALL                             R1 2 0
       17 RETURN                           R0 0

PROTO_31:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["rebindFocusFollowing"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_32:
        0 LOADB                            R2 0
        1 SETTABLEKS                       R2 R0 K0 ["userPickedDataModel"]
        3 GETTABLEKS                       R2 R1 K1 ["Plugin"]
        5 SETTABLEKS                       R2 R0 K2 ["pluginRef"]
        7 NEWCLOSURE                       R3 P0
        8 CAPTURE                          VAL R1
        9 FASTPCALL                        pcall 1 ; [+2]
       10 GETIMPORT                        R2 K4 [pcall]
       12 CALL                             R2 1 2
       13 JUMPIFNOT                        R2 ; [+2]
       14 MOVE                             R4 R3
       15 JUMP                             ; [+1]
       16 LOADNIL                          R4
       17 SETTABLEKS                       R4 R0 K5 ["mdiInstance"]
       19 NAMECALL                         R4 R0 K6 ["resolveCurrentDataModelName"]
       21 CALL                             R4 1 1
       22 GETUPVAL                         R5 0
       23 MOVE                             R7 R4
       24 NAMECALL                         R5 R5 K7 ["setTargetDataModel"]
       26 CALL                             R5 2 0
       27 DUPTABLE                         R7 K9 [{"targetDataModel"}]
       28 SETTABLEKS                       R4 R7 K8 ["targetDataModel"]
       30 NAMECALL                         R5 R0 K10 ["setState"]
       32 CALL                             R5 2 0
       33 GETUPVAL                         R5 0
       34 NEWCLOSURE                       R7 P1
       35 CAPTURE                          VAL R0
       36 NAMECALL                         R5 R5 K11 ["onAvailableDataModelsChanged"]
       38 CALL                             R5 2 1
       39 SETTABLEKS                       R5 R0 K12 ["availableDataModelsUnsubscribe"]
       41 DUPTABLE                         R7 K14 [{"availableDataModels"}]
       42 GETUPVAL                         R10 0
       43 NAMECALL                         R10 R10 K15 ["getAvailableDataModels"]
       45 CALL                             R10 1 -1
       46 NAMECALL                         R8 R0 K16 ["buildDataModelItems"]
       48 CALL                             R8 -1 1
       49 SETTABLEKS                       R8 R7 K13 ["availableDataModels"]
       51 NAMECALL                         R5 R0 K10 ["setState"]
       53 CALL                             R5 2 0
       54 GETUPVAL                         R5 0
       55 NAMECALL                         R5 R5 K17 ["refreshDataModels"]
       57 CALL                             R5 1 0
       58 NAMECALL                         R5 R0 K18 ["rebindFocusFollowing"]
       60 CALL                             R5 1 0
       61 GETTABLEKS                       R5 R0 K2 ["pluginRef"]
       63 LOADK                            R7 K19 ["MultipleDocumentInterfaceInstance"]
       64 NAMECALL                         R5 R5 K20 ["GetPropertyChangedSignal"]
       66 CALL                             R5 2 1
       67 NEWCLOSURE                       R7 P2
       68 CAPTURE                          VAL R0
       69 NAMECALL                         R5 R5 K21 ["Connect"]
       71 CALL                             R5 2 1
       72 SETTABLEKS                       R5 R0 K22 ["mdiPropertyConnection"]
       74 RETURN                           R0 0

PROTO_33:
        0 GETTABLEKS                       R2 R0 K0 ["state"]
        2 GETTABLEKS                       R2 R2 K1 ["targetDataModel"]
        4 JUMPIF                           R2 ; [+1]
        5 RETURN                           R0 0
        6 MOVE                             R3 R1
        7 LOADNIL                          R4
        8 LOADNIL                          R5
        9 FORGPREP                         R3
       10 JUMPIFNOTEQ                      R7 R2 ; [+2]
       12 RETURN                           R0 0
       13 FORGLOOP                         R3 2 ; [-4]
       15 LOADB                            R3 0
       16 SETTABLEKS                       R3 R0 K2 ["userPickedDataModel"]
       18 NAMECALL                         R5 R0 K3 ["resolveCurrentDataModelName"]
       20 CALL                             R5 1 -1
       21 NAMECALL                         R3 R0 K4 ["switchTargetDataModel"]
       23 CALL                             R3 -1 0
       24 RETURN                           R0 0

PROTO_34:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["MultipleDocumentInterfaceInstance"]
        3 RETURN                           R0 1

PROTO_35:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["rebindFocusedSession"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_36:
        0 GETTABLEKS                       R1 R0 K0 ["dataModelSessionStartedConnection"]
        2 JUMPIFNOT                        R1 ; [+8]
        3 GETTABLEKS                       R1 R0 K0 ["dataModelSessionStartedConnection"]
        5 NAMECALL                         R1 R1 K1 ["Disconnect"]
        7 CALL                             R1 1 0
        8 LOADNIL                          R1
        9 SETTABLEKS                       R1 R0 K0 ["dataModelSessionStartedConnection"]
       11 GETTABLEKS                       R1 R0 K2 ["pluginRef"]
       13 NEWCLOSURE                       R3 P0
       14 CAPTURE                          VAL R1
       15 FASTPCALL                        pcall 1 ; [+2]
       16 GETIMPORT                        R2 K4 [pcall]
       18 CALL                             R2 1 2
       19 JUMPIFNOT                        R2 ; [+2]
       20 MOVE                             R4 R3
       21 JUMP                             ; [+1]
       22 LOADNIL                          R4
       23 SETTABLEKS                       R4 R0 K5 ["mdiInstance"]
       25 GETTABLEKS                       R4 R0 K5 ["mdiInstance"]
       27 JUMPIF                           R4 ; [+1]
       28 RETURN                           R0 0
       29 GETTABLEKS                       R4 R0 K5 ["mdiInstance"]
       31 GETTABLEKS                       R4 R4 K6 ["DataModelSessionStarted"]
       33 NEWCLOSURE                       R6 P1
       34 CAPTURE                          VAL R0
       35 NAMECALL                         R4 R4 K7 ["Connect"]
       37 CALL                             R4 2 1
       38 SETTABLEKS                       R4 R0 K0 ["dataModelSessionStartedConnection"]
       40 NAMECALL                         R4 R0 K8 ["rebindFocusedSession"]
       42 CALL                             R4 1 0
       43 RETURN                           R0 0

PROTO_37:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["userPickedDataModel"]
        3 JUMPIFNOT                        R0 ; [+1]
        4 RETURN                           R0 0
        5 GETUPVAL                         R0 0
        6 GETUPVAL                         R2 0
        7 NAMECALL                         R2 R2 K1 ["resolveCurrentDataModelName"]
        9 CALL                             R2 1 -1
       10 NAMECALL                         R0 R0 K2 ["switchTargetDataModel"]
       12 CALL                             R0 -1 0
       13 RETURN                           R0 0

PROTO_38:
        0 GETTABLEKS                       R1 R0 K0 ["currentDataModelChangedConnection"]
        2 JUMPIFNOT                        R1 ; [+8]
        3 GETTABLEKS                       R1 R0 K0 ["currentDataModelChangedConnection"]
        5 NAMECALL                         R1 R1 K1 ["Disconnect"]
        7 CALL                             R1 1 0
        8 LOADNIL                          R1
        9 SETTABLEKS                       R1 R0 K0 ["currentDataModelChangedConnection"]
       11 GETTABLEKS                       R1 R0 K2 ["mdiInstance"]
       13 JUMPIFNOT                        R1 ; [+4]
       14 GETTABLEKS                       R1 R0 K2 ["mdiInstance"]
       16 GETTABLEKS                       R1 R1 K3 ["FocusedDataModelSession"]
       18 JUMPIF                           R1 ; [+1]
       19 RETURN                           R0 0
       20 GETTABLEKS                       R2 R0 K4 ["userPickedDataModel"]
       22 JUMPIF                           R2 ; [+13]
       23 NAMECALL                         R2 R0 K5 ["resolveCurrentDataModelName"]
       25 CALL                             R2 1 1
       26 GETTABLEKS                       R3 R0 K6 ["state"]
       28 GETTABLEKS                       R3 R3 K7 ["targetDataModel"]
       30 JUMPIFEQ                         R2 R3 ; [+5]
       32 MOVE                             R5 R2
       33 NAMECALL                         R3 R0 K8 ["switchTargetDataModel"]
       35 CALL                             R3 2 0
       36 GETTABLEKS                       R2 R1 K9 ["CurrentDataModelTypeChanged"]
       38 NEWCLOSURE                       R4 P0
       39 CAPTURE                          VAL R0
       40 NAMECALL                         R2 R2 K10 ["Connect"]
       42 CALL                             R2 2 1
       43 SETTABLEKS                       R2 R0 K0 ["currentDataModelChangedConnection"]
       45 RETURN                           R0 0

PROTO_39:
        0 GETTABLEKS                       R1 R0 K0 ["heartbeatConnection"]
        2 JUMPIFNOT                        R1 ; [+5]
        3 GETTABLEKS                       R1 R0 K0 ["heartbeatConnection"]
        5 NAMECALL                         R1 R1 K1 ["Disconnect"]
        7 CALL                             R1 1 0
        8 RETURN                           R0 0

PROTO_40:
        0 DUPTABLE                         R1 K1 [{"warningIndex"}]
        1 GETTABLEKS                       R4 R0 K0 ["warningIndex"]
        3 ORK                              R3 R4 K2 [1]
        4 ADDK                             R2 R3 K2 [1]
        5 SETTABLEKS                       R2 R1 K0 ["warningIndex"]
        7 RETURN                           R1 1

PROTO_41:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["module"]
        3 GETUPVAL                         R2 1
        4 NAMECALL                         R0 R0 K1 ["RunQueryAsync"]
        6 CALL                             R0 2 -1
        7 RETURN                           R0 -1

PROTO_42:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["module"]
        3 GETUPVAL                         R2 1
        4 NAMECALL                         R0 R0 K1 ["RunQueryAsync"]
        6 CALL                             R0 2 -1
        7 RETURN                           R0 -1

PROTO_43:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+85]
        2 NEWCLOSURE                       R1 P0
        3 CAPTURE                          UPVAL U1
        4 CAPTURE                          UPVAL U2
        5 FASTPCALL                        pcall 1 ; [+2]
        6 GETIMPORT                        R0 K1 [pcall]
        8 CALL                             R0 1 2
        9 GETUPVAL                         R2 3
       10 LOADB                            R3 0
       11 SETTABLEKS                       R3 R2 K2 ["queryInFlight"]
       13 GETUPVAL                         R2 3
       14 GETTABLEKS                       R2 R2 K3 ["treemapRef"]
       16 JUMPIFNOTEQKNIL                  R2 ; [+2]
       18 RETURN                           R0 0
       19 GETUPVAL                         R2 3
       20 GETTABLEKS                       R2 R2 K3 ["treemapRef"]
       22 NAMECALL                         R2 R2 K4 ["getValue"]
       24 CALL                             R2 1 1
       25 JUMPIFNOTEQKNIL                  R2 ; [+2]
       27 RETURN                           R0 0
       28 GETUPVAL                         R3 3
       29 GETTABLEKS                       R3 R3 K5 ["state"]
       31 GETTABLEKS                       R3 R3 K6 ["selectedCategory"]
       33 GETUPVAL                         R4 1
       34 JUMPIFEQ                         R3 R4 ; [+2]
       36 RETURN                           R0 0
       37 JUMPIF                           R0 ; [+1]
       38 RETURN                           R0 0
       39 JUMPIF                           R1 ; [+1]
       40 RETURN                           R0 0
       41 GETUPVAL                         R3 2
       42 JUMPIFNOT                        R3 ; [+29]
       43 GETUPVAL                         R3 2
       44 JUMPIFEQKS                       R3 K7 [""] ; [+27]
       46 MOVE                             R3 R1
       47 GETUPVAL                         R4 2
       48 JUMPIFNOT                        R3 ; [+3]
       49 JUMPIFNOT                        R4 ; [+2]
       50 JUMPIFNOTEQKS                    R4 K7 [""] ; [+3]
       52 MOVE                             R1 R3
       53 JUMP                             ; [+11]
       54 GETIMPORT                        R5 K10 [string.lower]
       56 MOVE                             R6 R4
       57 CALL                             R5 1 1
       58 NEWCLOSURE                       R6 P1
       59 CAPTURE                          VAL R5
       60 CAPTURE                          VAL R6
       61 MOVE                             R7 R6
       62 MOVE                             R8 R3
       63 CALL                             R7 1 1
       64 MOVE                             R1 R7
       65 JUMPIF                           R1 ; [+6]
       66 DUPTABLE                         R3 K17 [{["Id"] = 0, ["Name"] = "Root", ["Size"] = 0, ["Children"]}]
       67 NEWTABLE                         R4 0 0
       69 SETTABLEKS                       R4 R3 K16 ["Children"]
       71 MOVE                             R1 R3
       72 GETUPVAL                         R3 3
       73 GETTABLEKS                       R3 R3 K18 ["selectionManager"]
       75 MOVE                             R5 R1
       76 NAMECALL                         R3 R3 K19 ["refreshMetaIds"]
       78 CALL                             R3 2 0
       79 MOVE                             R5 R1
       80 GETUPVAL                         R6 1
       81 GETTABLEKS                       R6 R6 K20 ["sizeKey"]
       83 NAMECALL                         R3 R2 K21 ["submitTreemapNodes"]
       85 CALL                             R3 3 0
       86 RETURN                           R0 0
       87 GETUPVAL                         R0 3
       88 GETTABLEKS                       R0 R0 K3 ["treemapRef"]
       90 JUMPIFNOTEQKNIL                  R0 ; [+2]
       92 RETURN                           R0 0
       93 GETUPVAL                         R0 3
       94 GETTABLEKS                       R0 R0 K3 ["treemapRef"]
       96 NAMECALL                         R0 R0 K4 ["getValue"]
       98 CALL                             R0 1 1
       99 JUMPIFNOTEQKNIL                  R0 ; [+2]
      101 RETURN                           R0 0
      102 GETUPVAL                         R1 3
      103 GETTABLEKS                       R1 R1 K5 ["state"]
      105 GETTABLEKS                       R1 R1 K6 ["selectedCategory"]
      107 GETUPVAL                         R2 1
      108 JUMPIFEQ                         R1 R2 ; [+2]
      110 RETURN                           R0 0
      111 NEWCLOSURE                       R2 P2
      112 CAPTURE                          UPVAL U1
      113 CAPTURE                          UPVAL U2
      114 FASTPCALL                        pcall 1 ; [+2]
      115 GETIMPORT                        R1 K1 [pcall]
      117 CALL                             R1 1 2
      118 JUMPIF                           R1 ; [+1]
      119 RETURN                           R0 0
      120 GETUPVAL                         R3 2
      121 JUMPIFNOT                        R3 ; [+22]
      122 GETUPVAL                         R3 2
      123 JUMPIFEQKS                       R3 K7 [""] ; [+20]
      125 MOVE                             R3 R2
      126 GETUPVAL                         R4 2
      127 JUMPIFNOT                        R3 ; [+3]
      128 JUMPIFNOT                        R4 ; [+2]
      129 JUMPIFNOTEQKS                    R4 K7 [""] ; [+3]
      131 MOVE                             R2 R3
      132 JUMP                             ; [+11]
      133 GETIMPORT                        R5 K10 [string.lower]
      135 MOVE                             R6 R4
      136 CALL                             R5 1 1
      137 NEWCLOSURE                       R6 P1
      138 CAPTURE                          VAL R5
      139 CAPTURE                          VAL R6
      140 MOVE                             R7 R6
      141 MOVE                             R8 R3
      142 CALL                             R7 1 1
      143 MOVE                             R2 R7
      144 JUMPIF                           R2 ; [+6]
      145 DUPTABLE                         R3 K17 [{["Id"] = 0, ["Name"] = "Root", ["Size"] = 0, ["Children"]}]
      146 NEWTABLE                         R4 0 0
      148 SETTABLEKS                       R4 R3 K16 ["Children"]
      150 MOVE                             R2 R3
      151 GETUPVAL                         R3 3
      152 GETTABLEKS                       R3 R3 K18 ["selectionManager"]
      154 MOVE                             R5 R2
      155 NAMECALL                         R3 R3 K19 ["refreshMetaIds"]
      157 CALL                             R3 2 0
      158 MOVE                             R5 R2
      159 GETUPVAL                         R6 1
      160 GETTABLEKS                       R6 R6 K20 ["sizeKey"]
      162 NAMECALL                         R3 R0 K21 ["submitTreemapNodes"]
      164 CALL                             R3 3 0
      165 RETURN                           R0 0

PROTO_44:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["state"]
        3 GETTABLEKS                       R1 R1 K1 ["enabled"]
        5 JUMPIFNOTEQKB                    R1 FALSE ; [+2]
        7 RETURN                           R0 0
        8 GETUPVAL                         R1 0
        9 GETTABLEKS                       R1 R1 K2 ["treemapRef"]
       11 JUMPIFNOT                        R1 ; [+11]
       12 GETUPVAL                         R1 0
       13 GETTABLEKS                       R1 R1 K2 ["treemapRef"]
       15 NAMECALL                         R1 R1 K3 ["getValue"]
       17 CALL                             R1 1 1
       18 JUMPIFNOT                        R1 ; [+4]
       19 MOVE                             R4 R0
       20 NAMECALL                         R2 R1 K4 ["heartbeat"]
       22 CALL                             R2 2 0
       23 GETUPVAL                         R1 0
       24 GETTABLEKS                       R1 R1 K5 ["_nextWarningRotation"]
       26 JUMPIF                           R1 ; [+7]
       27 GETUPVAL                         R1 0
       28 GETIMPORT                        R3 K8 [tick]
       30 CALL                             R3 0 1
       31 ADDK                             R2 R3 K6 [5]
       32 SETTABLEKS                       R2 R1 K5 ["_nextWarningRotation"]
       34 GETIMPORT                        R1 K8 [tick]
       36 CALL                             R1 0 1
       37 GETUPVAL                         R2 0
       38 GETTABLEKS                       R2 R2 K5 ["_nextWarningRotation"]
       40 JUMPIFNOTLT                      R2 R1 ; [+13]
       42 GETUPVAL                         R1 0
       43 GETIMPORT                        R3 K8 [tick]
       45 CALL                             R3 0 1
       46 ADDK                             R2 R3 K6 [5]
       47 SETTABLEKS                       R2 R1 K5 ["_nextWarningRotation"]
       49 GETUPVAL                         R1 0
       50 DUPCLOSURE                       R3 K9 [PROTO_40]
       51 NAMECALL                         R1 R1 K10 ["setState"]
       53 CALL                             R1 2 0
       54 GETUPVAL                         R2 0
       55 GETTABLEKS                       R2 R2 K11 ["isPaused"]
       57 JUMPIF                           R2 ; [+9]
       58 LOADB                            R1 1
       59 GETIMPORT                        R2 K8 [tick]
       61 CALL                             R2 0 1
       62 GETUPVAL                         R3 0
       63 GETTABLEKS                       R3 R3 K12 ["timeOfNextAutomaticUpdate"]
       65 JUMPIFLT                         R3 R2 ; [+4]
       67 GETUPVAL                         R1 0
       68 GETTABLEKS                       R1 R1 K13 ["forceUpdateOnce"]
       70 GETUPVAL                         R3 1
       71 JUMPIFNOT                        R3 ; [+5]
       72 GETUPVAL                         R3 0
       73 GETTABLEKS                       R3 R3 K14 ["queryInFlight"]
       75 NOT                              R2 R3
       76 JUMP                             ; [+1]
       77 LOADB                            R2 1
       78 JUMPIFNOT                        R1 ; [+39]
       79 JUMPIFNOT                        R2 ; [+38]
       80 GETUPVAL                         R3 0
       81 LOADB                            R4 0
       82 SETTABLEKS                       R4 R3 K13 ["forceUpdateOnce"]
       84 GETUPVAL                         R3 0
       85 GETIMPORT                        R5 K8 [tick]
       87 CALL                             R5 0 1
       88 GETUPVAL                         R6 0
       89 GETTABLEKS                       R6 R6 K15 ["delayBetweenAutomaticUpdates"]
       91 ADD                              R4 R5 R6
       92 SETTABLEKS                       R4 R3 K12 ["timeOfNextAutomaticUpdate"]
       94 GETUPVAL                         R3 1
       95 JUMPIFNOT                        R3 ; [+4]
       96 GETUPVAL                         R3 0
       97 LOADB                            R4 1
       98 SETTABLEKS                       R4 R3 K14 ["queryInFlight"]
      100 GETUPVAL                         R3 0
      101 GETTABLEKS                       R3 R3 K0 ["state"]
      103 GETTABLEKS                       R3 R3 K16 ["selectedCategory"]
      105 GETUPVAL                         R4 0
      106 GETTABLEKS                       R4 R4 K0 ["state"]
      108 GETTABLEKS                       R4 R4 K17 ["searchTerm"]
      110 GETIMPORT                        R5 K20 [task.spawn]
      112 NEWCLOSURE                       R6 P1
      113 CAPTURE                          UPVAL U1
      114 CAPTURE                          VAL R3
      115 CAPTURE                          VAL R4
      116 CAPTURE                          UPVAL U0
      117 CALL                             R5 1 0
      118 RETURN                           R0 0

PROTO_45:
        0 NAMECALL                         R2 R0 K0 ["unhookHeartbeat"]
        2 CALL                             R2 1 0
        3 GETIMPORT                        R2 K2 [game]
        5 LOADK                            R4 K3 ["RunService"]
        6 NAMECALL                         R2 R2 K4 ["GetService"]
        8 CALL                             R2 2 1
        9 GETTABLEKS                       R2 R2 K5 ["Heartbeat"]
       11 NEWCLOSURE                       R4 P0
       12 CAPTURE                          VAL R0
       13 CAPTURE                          UPVAL U0
       14 NAMECALL                         R2 R2 K6 ["Connect"]
       16 CALL                             R2 2 1
       17 SETTABLEKS                       R2 R0 K7 ["heartbeatConnection"]
       19 RETURN                           R0 0

PROTO_46:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOT                        R1 ; [+3]
        2 NAMECALL                         R1 R0 K0 ["unhookHeartbeat"]
        4 CALL                             R1 1 0
        5 GETTABLEKS                       R1 R0 K1 ["actionActivatedConnection"]
        7 JUMPIFNOT                        R1 ; [+5]
        8 GETTABLEKS                       R1 R0 K1 ["actionActivatedConnection"]
       10 NAMECALL                         R1 R1 K2 ["Disconnect"]
       12 CALL                             R1 1 0
       13 GETTABLEKS                       R1 R0 K3 ["syncStateWithActionConnection"]
       15 JUMPIFNOT                        R1 ; [+5]
       16 GETTABLEKS                       R1 R0 K3 ["syncStateWithActionConnection"]
       18 NAMECALL                         R1 R1 K2 ["Disconnect"]
       20 CALL                             R1 1 0
       21 GETTABLEKS                       R1 R0 K4 ["currentDataModelChangedConnection"]
       23 JUMPIFNOT                        R1 ; [+5]
       24 GETTABLEKS                       R1 R0 K4 ["currentDataModelChangedConnection"]
       26 NAMECALL                         R1 R1 K2 ["Disconnect"]
       28 CALL                             R1 1 0
       29 GETTABLEKS                       R1 R0 K5 ["dataModelSessionStartedConnection"]
       31 JUMPIFNOT                        R1 ; [+5]
       32 GETTABLEKS                       R1 R0 K5 ["dataModelSessionStartedConnection"]
       34 NAMECALL                         R1 R1 K2 ["Disconnect"]
       36 CALL                             R1 1 0
       37 GETTABLEKS                       R1 R0 K6 ["mdiPropertyConnection"]
       39 JUMPIFNOT                        R1 ; [+5]
       40 GETTABLEKS                       R1 R0 K6 ["mdiPropertyConnection"]
       42 NAMECALL                         R1 R1 K2 ["Disconnect"]
       44 CALL                             R1 1 0
       45 GETTABLEKS                       R1 R0 K7 ["availableDataModelsUnsubscribe"]
       47 JUMPIFNOT                        R1 ; [+3]
       48 GETTABLEKS                       R1 R0 K7 ["availableDataModelsUnsubscribe"]
       50 CALL                             R1 0 0
       51 RETURN                           R0 0

PROTO_47:
        0 GETUPVAL                         R1 0
        1 LOADB                            R2 1
        2 SETTABLEKS                       R2 R1 K0 ["userPickedDataModel"]
        4 GETUPVAL                         R1 0
        5 MOVE                             R3 R0
        6 NAMECALL                         R1 R1 K1 ["switchTargetDataModel"]
        8 CALL                             R1 2 0
        9 RETURN                           R0 0

PROTO_48:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["categories"]
        3 LOADNIL                          R3
        4 LOADNIL                          R4
        5 FORGPREP                         R2
        6 GETTABLEKS                       R7 R6 K1 ["id"]
        8 JUMPIFNOTEQ                      R7 R0 ; [+41]
       10 GETUPVAL                         R7 0
       11 GETTABLEKS                       R7 R7 K2 ["state"]
       13 GETTABLEKS                       R7 R7 K3 ["selectedCategory"]
       15 GETTABLEKS                       R7 R7 K4 ["module"]
       17 GETTABLEKS                       R7 R7 K5 ["reset"]
       19 CALL                             R7 0 0
       20 GETUPVAL                         R7 0
       21 GETTABLEKS                       R7 R7 K6 ["selectionManager"]
       23 NAMECALL                         R7 R7 K7 ["clear"]
       25 CALL                             R7 1 0
       26 GETUPVAL                         R7 0
       27 GETTABLEKS                       R7 R7 K6 ["selectionManager"]
       29 GETTABLEKS                       R9 R6 K4 ["module"]
       31 NAMECALL                         R7 R7 K8 ["setQuery"]
       33 CALL                             R7 2 0
       34 GETUPVAL                         R7 0
       35 LOADN                            R8 0
       36 SETTABLEKS                       R8 R7 K9 ["timeOfNextAutomaticUpdate"]
       38 GETUPVAL                         R7 0
       39 LOADB                            R8 1
       40 SETTABLEKS                       R8 R7 K10 ["forceUpdateOnce"]
       42 GETUPVAL                         R7 0
       43 DUPTABLE                         R9 K11 [{"selectedCategory"}]
       44 SETTABLEKS                       R6 R9 K3 ["selectedCategory"]
       46 NAMECALL                         R7 R7 K12 ["setState"]
       48 CALL                             R7 2 0
       49 RETURN                           R0 0
       50 FORGLOOP                         R2 2 ; [-45]
       52 RETURN                           R0 0

PROTO_49:
        0 GETUPVAL                         R1 0
        1 DUPTABLE                         R3 K1 [{"searchTerm"}]
        2 SETTABLEKS                       R0 R3 K0 ["searchTerm"]
        4 NAMECALL                         R1 R1 K2 ["setState"]
        6 CALL                             R1 2 0
        7 GETUPVAL                         R1 0
        8 LOADN                            R2 0
        9 SETTABLEKS                       R2 R1 K3 ["timeOfNextAutomaticUpdate"]
       11 RETURN                           R0 0

PROTO_50:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 1
        2 SETTABLEKS                       R1 R0 K0 ["forceUpdateOnce"]
        4 GETUPVAL                         R0 0
        5 LOADN                            R1 0
        6 SETTABLEKS                       R1 R0 K1 ["timeOfNextAutomaticUpdate"]
        8 RETURN                           R0 0

PROTO_51:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["togglePause"]
        3 CALL                             R0 0 0
        4 RETURN                           R0 0

PROTO_52:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["clearBaselines"]
        3 CALL                             R0 0 0
        4 GETUPVAL                         R0 1
        5 LOADB                            R1 1
        6 SETTABLEKS                       R1 R0 K1 ["forceUpdateOnce"]
        8 GETUPVAL                         R0 1
        9 LOADN                            R1 0
       10 SETTABLEKS                       R1 R0 K2 ["timeOfNextAutomaticUpdate"]
       12 RETURN                           R0 0

PROTO_53:
        0 DUPTABLE                         R1 K1 [{"filterMenuOpen"}]
        1 GETTABLEKS                       R3 R0 K0 ["filterMenuOpen"]
        3 NOT                              R2 R3
        4 SETTABLEKS                       R2 R1 K0 ["filterMenuOpen"]
        6 RETURN                           R1 1

PROTO_54:
        0 GETUPVAL                         R0 0
        1 DUPCLOSURE                       R2 K0 [PROTO_53]
        2 NAMECALL                         R0 R0 K1 ["setState"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_55:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["setFilter"]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K1 ["id"]
        6 GETUPVAL                         R4 2
        7 GETUPVAL                         R5 1
        8 GETTABLEKS                       R5 R5 K1 ["id"]
       10 GETTABLE                         R3 R4 R5
       11 NOT                              R2 R3
       12 CALL                             R0 2 0
       13 GETUPVAL                         R0 0
       14 GETTABLEKS                       R0 R0 K2 ["getFilterStateObservable"]
       16 CALL                             R0 0 1
       17 GETTABLEKS                       R0 R0 K3 ["get"]
       19 CALL                             R0 0 1
       20 GETUPVAL                         R1 3
       21 LOADB                            R2 1
       22 SETTABLEKS                       R2 R1 K4 ["forceUpdateOnce"]
       24 GETUPVAL                         R1 3
       25 LOADN                            R2 0
       26 SETTABLEKS                       R2 R1 K5 ["timeOfNextAutomaticUpdate"]
       28 GETUPVAL                         R1 3
       29 DUPTABLE                         R3 K7 [{"filterState"}]
       30 SETTABLEKS                       R0 R3 K6 ["filterState"]
       32 NAMECALL                         R1 R1 K8 ["setState"]
       34 CALL                             R1 2 0
       35 RETURN                           R0 0

PROTO_56:
        0 DUPTABLE                         R0 K2 [{"UIPadding", "UIListLayout"}]
        1 GETUPVAL                         R1 0
        2 GETTABLEKS                       R1 R1 K3 ["createElement"]
        4 LOADK                            R2 K0 ["UIPadding"]
        5 DUPTABLE                         R3 K6 [{"PaddingLeft", "PaddingRight"}]
        6 GETIMPORT                        R4 K9 [UDim.new]
        8 LOADN                            R5 0
        9 LOADN                            R6 4
       10 CALL                             R4 2 1
       11 SETTABLEKS                       R4 R3 K4 ["PaddingLeft"]
       13 GETIMPORT                        R4 K9 [UDim.new]
       15 LOADN                            R5 0
       16 LOADN                            R6 4
       17 CALL                             R4 2 1
       18 SETTABLEKS                       R4 R3 K5 ["PaddingRight"]
       20 CALL                             R1 2 1
       21 SETTABLEKS                       R1 R0 K0 ["UIPadding"]
       23 GETUPVAL                         R1 0
       24 GETTABLEKS                       R1 R1 K3 ["createElement"]
       26 LOADK                            R2 K1 ["UIListLayout"]
       27 DUPTABLE                         R3 K13 [{"FillDirection", "VerticalAlignment", "Padding"}]
       28 GETIMPORT                        R4 K16 [Enum.FillDirection.Horizontal]
       30 SETTABLEKS                       R4 R3 K10 ["FillDirection"]
       32 GETIMPORT                        R4 K18 [Enum.VerticalAlignment.Center]
       34 SETTABLEKS                       R4 R3 K11 ["VerticalAlignment"]
       36 GETIMPORT                        R4 K9 [UDim.new]
       38 LOADN                            R5 0
       39 LOADN                            R6 12
       40 CALL                             R4 2 1
       41 SETTABLEKS                       R4 R3 K12 ["Padding"]
       43 CALL                             R1 2 1
       44 SETTABLEKS                       R1 R0 K1 ["UIListLayout"]
       46 GETUPVAL                         R1 1
       47 GETTABLEKS                       R1 R1 K19 ["filterState"]
       49 JUMPIF                           R1 ; [+7]
       50 GETUPVAL                         R1 2
       51 GETTABLEKS                       R1 R1 K20 ["getFilterStateObservable"]
       53 CALL                             R1 0 1
       54 GETTABLEKS                       R1 R1 K21 ["get"]
       56 CALL                             R1 0 1
       57 GETUPVAL                         R2 2
       58 GETTABLEKS                       R2 R2 K22 ["filterOptions"]
       60 LOADNIL                          R3
       61 LOADNIL                          R4
       62 FORGPREP                         R2
       63 LOADK                            R8 K23 ["Filter_"]
       64 GETTABLEKS                       R9 R6 K24 ["id"]
       66 CONCAT                           R7 R8 R9
       67 GETUPVAL                         R8 0
       68 GETTABLEKS                       R8 R8 K3 ["createElement"]
       70 GETUPVAL                         R9 3
       71 DUPTABLE                         R10 K30 [{"LayoutOrder", "label", "isChecked", "size", "onActivated"}]
       72 SETTABLEKS                       R5 R10 K25 ["LayoutOrder"]
       74 GETTABLEKS                       R11 R6 K31 ["text"]
       76 SETTABLEKS                       R11 R10 K26 ["label"]
       78 GETTABLEKS                       R13 R6 K24 ["id"]
       80 GETTABLE                         R12 R1 R13
       81 ORK                              R11 R12 K32 [False]
       82 SETTABLEKS                       R11 R10 K27 ["isChecked"]
       84 GETUPVAL                         R11 4
       85 GETTABLEKS                       R11 R11 K33 ["Enums"]
       87 GETTABLEKS                       R11 R11 K34 ["InputSize"]
       89 GETTABLEKS                       R11 R11 K35 ["Small"]
       91 SETTABLEKS                       R11 R10 K28 ["size"]
       93 NEWCLOSURE                       R11 P0
       94 CAPTURE                          UPVAL U2
       95 CAPTURE                          VAL R6
       96 CAPTURE                          VAL R1
       97 CAPTURE                          UPVAL U5
       98 SETTABLEKS                       R11 R10 K29 ["onActivated"]
      100 CALL                             R8 2 1
      101 SETTABLE                         R8 R0 R7
      102 FORGLOOP                         R2 2 ; [-40]
      104 RETURN                           R0 1

PROTO_57:
        0 NEWTABLE                         R0 0 0
        2 GETUPVAL                         R1 0
        3 JUMPIFNOT                        R1 ; [+30]
        4 GETUPVAL                         R1 1
        5 JUMPIFNOT                        R1 ; [+21]
        6 GETUPVAL                         R1 1
        7 GETTABLEKS                       R1 R1 K0 ["getWarnings"]
        9 JUMPIFNOT                        R1 ; [+17]
       10 GETUPVAL                         R1 1
       11 GETTABLEKS                       R1 R1 K0 ["getWarnings"]
       13 GETUPVAL                         R2 2
       14 GETTABLEKS                       R2 R2 K1 ["localization"]
       16 CALL                             R1 1 3
       17 FORGPREP                         R1
       18 FASTCALL2                        TABLE_INSERT R0 R5 ; [+5]
       20 MOVE                             R7 R0
       21 MOVE                             R8 R5
       22 GETIMPORT                        R6 K4 [table.insert]
       24 CALL                             R6 2 0
       25 FORGLOOP                         R1 2 ; [-8]
       27 LENGTH                           R1 R0
       28 JUMPIFNOTEQKN                    R1 K5 [0] ; [+41]
       30 NEWTABLE                         R1 0 0
       32 RETURN                           R1 1
       33 JUMP                             ; [+36]
       34 MOVE                             R2 R0
       35 GETUPVAL                         R3 2
       36 GETTABLEKS                       R3 R3 K1 ["localization"]
       38 LOADK                            R5 K6 ["Messages"]
       39 LOADK                            R6 K7 ["LocalMachineValuesWarning"]
       40 NAMECALL                         R3 R3 K8 ["getText"]
       42 CALL                             R3 3 -1
       43 FASTCALL                         TABLE_INSERT ; [+2]
       44 GETIMPORT                        R1 K4 [table.insert]
       46 CALL                             R1 -1 0
       47 GETUPVAL                         R1 1
       48 JUMPIFNOT                        R1 ; [+21]
       49 GETUPVAL                         R1 1
       50 GETTABLEKS                       R1 R1 K0 ["getWarnings"]
       52 JUMPIFNOT                        R1 ; [+17]
       53 GETUPVAL                         R1 1
       54 GETTABLEKS                       R1 R1 K0 ["getWarnings"]
       56 GETUPVAL                         R2 2
       57 GETTABLEKS                       R2 R2 K1 ["localization"]
       59 CALL                             R1 1 3
       60 FORGPREP                         R1
       61 FASTCALL2                        TABLE_INSERT R0 R5 ; [+5]
       63 MOVE                             R7 R0
       64 MOVE                             R8 R5
       65 GETIMPORT                        R6 K4 [table.insert]
       67 CALL                             R6 2 0
       68 FORGLOOP                         R1 2 ; [-8]
       70 GETUPVAL                         R4 3
       71 GETTABLEKS                       R4 R4 K10 ["warningIndex"]
       73 SUBK                             R3 R4 K9 [1]
       74 LENGTH                           R4 R0
       75 MOD                              R2 R3 R4
       76 ADDK                             R1 R2 K9 [1]
       77 GETTABLE                         R3 R0 R1
       78 ORK                              R2 R3 K11 [""]
       79 GETUPVAL                         R3 0
       80 JUMPIFNOT                        R3 ; [+111]
       81 DUPTABLE                         R3 K16 [{"UIPadding", "Layout", "InfoIcon", "WarningText"}]
       82 GETUPVAL                         R4 4
       83 GETTABLEKS                       R4 R4 K17 ["createElement"]
       85 LOADK                            R5 K12 ["UIPadding"]
       86 DUPTABLE                         R6 K20 [{"PaddingLeft", "PaddingRight"}]
       87 GETIMPORT                        R7 K23 [UDim.new]
       89 LOADN                            R8 0
       90 LOADN                            R9 8
       91 CALL                             R7 2 1
       92 SETTABLEKS                       R7 R6 K18 ["PaddingLeft"]
       94 GETIMPORT                        R7 K23 [UDim.new]
       96 LOADN                            R8 0
       97 LOADN                            R9 8
       98 CALL                             R7 2 1
       99 SETTABLEKS                       R7 R6 K19 ["PaddingRight"]
      101 CALL                             R4 2 1
      102 SETTABLEKS                       R4 R3 K12 ["UIPadding"]
      104 GETUPVAL                         R4 4
      105 GETTABLEKS                       R4 R4 K17 ["createElement"]
      107 LOADK                            R5 K24 ["UIListLayout"]
      108 DUPTABLE                         R6 K29 [{"FillDirection", "HorizontalAlignment", "VerticalAlignment", "Padding"}]
      109 GETIMPORT                        R7 K32 [Enum.FillDirection.Horizontal]
      111 SETTABLEKS                       R7 R6 K25 ["FillDirection"]
      113 GETIMPORT                        R7 K34 [Enum.HorizontalAlignment.Left]
      115 SETTABLEKS                       R7 R6 K26 ["HorizontalAlignment"]
      117 GETIMPORT                        R7 K36 [Enum.VerticalAlignment.Center]
      119 SETTABLEKS                       R7 R6 K27 ["VerticalAlignment"]
      121 GETIMPORT                        R7 K23 [UDim.new]
      123 LOADN                            R8 0
      124 LOADN                            R9 4
      125 CALL                             R7 2 1
      126 SETTABLEKS                       R7 R6 K28 ["Padding"]
      128 CALL                             R4 2 1
      129 SETTABLEKS                       R4 R3 K13 ["Layout"]
      131 GETUPVAL                         R4 4
      132 GETTABLEKS                       R4 R4 K17 ["createElement"]
      134 GETUPVAL                         R5 5
      135 DUPTABLE                         R6 K40 [{["name"] = "circle-i", ["size"]}]
      136 GETUPVAL                         R7 6
      137 GETTABLEKS                       R7 R7 K41 ["Enums"]
      139 GETTABLEKS                       R7 R7 K42 ["IconSize"]
      141 GETTABLEKS                       R7 R7 K43 ["Small"]
      143 SETTABLEKS                       R7 R6 K39 ["size"]
      145 CALL                             R4 2 1
      146 SETTABLEKS                       R4 R3 K14 ["InfoIcon"]
      148 GETUPVAL                         R4 4
      149 GETTABLEKS                       R4 R4 K17 ["createElement"]
      151 LOADK                            R5 K44 ["TextLabel"]
      152 NEWTABLE                         R6 8 0
      154 GETIMPORT                        R7 K46 [UDim2.new]
      156 LOADN                            R8 1
      157 LOADN                            R9 -24
      158 LOADN                            R10 1
      159 LOADN                            R11 0
      160 CALL                             R7 4 1
      161 SETTABLEKS                       R7 R6 K47 ["Size"]
      163 LOADN                            R7 2
      164 SETTABLEKS                       R7 R6 K48 ["LayoutOrder"]
      166 LOADN                            R7 1
      167 SETTABLEKS                       R7 R6 K49 ["BackgroundTransparency"]
      169 SETTABLEKS                       R2 R6 K50 ["Text"]
      171 GETIMPORT                        R7 K52 [Enum.TextXAlignment.Left]
      173 SETTABLEKS                       R7 R6 K51 ["TextXAlignment"]
      175 GETIMPORT                        R7 K54 [Enum.TextYAlignment.Center]
      177 SETTABLEKS                       R7 R6 K53 ["TextYAlignment"]
      179 GETIMPORT                        R7 K57 [Enum.TextTruncate.AtEnd]
      181 SETTABLEKS                       R7 R6 K55 ["TextTruncate"]
      183 GETUPVAL                         R7 4
      184 GETTABLEKS                       R7 R7 K58 ["Tag"]
      186 LOADK                            R8 K59 ["SceneAnalysis-StandardText"]
      187 SETTABLE                         R8 R6 R7
      188 CALL                             R4 2 1
      189 SETTABLEKS                       R4 R3 K15 ["WarningText"]
      191 RETURN                           R3 1
      192 DUPTABLE                         R3 K16 [{"UIPadding", "Layout", "InfoIcon", "WarningText"}]
      193 GETUPVAL                         R4 4
      194 GETTABLEKS                       R4 R4 K17 ["createElement"]
      196 LOADK                            R5 K12 ["UIPadding"]
      197 DUPTABLE                         R6 K60 [{"PaddingLeft"}]
      198 GETIMPORT                        R7 K23 [UDim.new]
      200 LOADN                            R8 0
      201 LOADN                            R9 8
      202 CALL                             R7 2 1
      203 SETTABLEKS                       R7 R6 K18 ["PaddingLeft"]
      205 CALL                             R4 2 1
      206 SETTABLEKS                       R4 R3 K12 ["UIPadding"]
      208 GETUPVAL                         R4 4
      209 GETTABLEKS                       R4 R4 K17 ["createElement"]
      211 LOADK                            R5 K24 ["UIListLayout"]
      212 DUPTABLE                         R6 K29 [{"FillDirection", "HorizontalAlignment", "VerticalAlignment", "Padding"}]
      213 GETIMPORT                        R7 K32 [Enum.FillDirection.Horizontal]
      215 SETTABLEKS                       R7 R6 K25 ["FillDirection"]
      217 GETIMPORT                        R7 K61 [Enum.HorizontalAlignment.Center]
      219 SETTABLEKS                       R7 R6 K26 ["HorizontalAlignment"]
      221 GETIMPORT                        R7 K36 [Enum.VerticalAlignment.Center]
      223 SETTABLEKS                       R7 R6 K27 ["VerticalAlignment"]
      225 GETIMPORT                        R7 K23 [UDim.new]
      227 LOADN                            R8 0
      228 LOADN                            R9 4
      229 CALL                             R7 2 1
      230 SETTABLEKS                       R7 R6 K28 ["Padding"]
      232 CALL                             R4 2 1
      233 SETTABLEKS                       R4 R3 K13 ["Layout"]
      235 GETUPVAL                         R4 4
      236 GETTABLEKS                       R4 R4 K17 ["createElement"]
      238 GETUPVAL                         R5 5
      239 DUPTABLE                         R6 K40 [{["name"] = "circle-i", ["size"]}]
      240 GETUPVAL                         R7 6
      241 GETTABLEKS                       R7 R7 K41 ["Enums"]
      243 GETTABLEKS                       R7 R7 K42 ["IconSize"]
      245 GETTABLEKS                       R7 R7 K43 ["Small"]
      247 SETTABLEKS                       R7 R6 K39 ["size"]
      249 CALL                             R4 2 1
      250 SETTABLEKS                       R4 R3 K14 ["InfoIcon"]
      252 GETUPVAL                         R4 4
      253 GETTABLEKS                       R4 R4 K17 ["createElement"]
      255 LOADK                            R5 K44 ["TextLabel"]
      256 NEWTABLE                         R6 8 0
      258 GETIMPORT                        R7 K64 [Enum.AutomaticSize.X]
      260 SETTABLEKS                       R7 R6 K62 ["AutomaticSize"]
      262 GETIMPORT                        R7 K66 [UDim2.fromScale]
      264 LOADN                            R8 0
      265 LOADN                            R9 1
      266 CALL                             R7 2 1
      267 SETTABLEKS                       R7 R6 K47 ["Size"]
      269 LOADN                            R7 2
      270 SETTABLEKS                       R7 R6 K48 ["LayoutOrder"]
      272 LOADN                            R7 1
      273 SETTABLEKS                       R7 R6 K49 ["BackgroundTransparency"]
      275 SETTABLEKS                       R2 R6 K50 ["Text"]
      277 GETIMPORT                        R7 K52 [Enum.TextXAlignment.Left]
      279 SETTABLEKS                       R7 R6 K51 ["TextXAlignment"]
      281 GETIMPORT                        R7 K54 [Enum.TextYAlignment.Center]
      283 SETTABLEKS                       R7 R6 K53 ["TextYAlignment"]
      285 GETUPVAL                         R7 4
      286 GETTABLEKS                       R7 R7 K58 ["Tag"]
      288 LOADK                            R8 K67 ["SceneAnalysis-SmallText"]
      289 SETTABLE                         R8 R6 R7
      290 CALL                             R4 2 1
      291 SETTABLEKS                       R4 R3 K15 ["WarningText"]
      293 RETURN                           R3 1

PROTO_58:
        0 GETTABLEKS                       R1 R0 K0 ["props"]
        2 GETTABLEKS                       R2 R0 K1 ["state"]
        4 GETTABLEKS                       R3 R1 K2 ["Plugin"]
        6 GETTABLEKS                       R4 R2 K3 ["enabled"]
        8 GETTABLEKS                       R5 R2 K4 ["selectedCategory"]
       10 JUMPIFNOT                        R5 ; [+4]
       11 GETTABLEKS                       R5 R2 K4 ["selectedCategory"]
       13 GETTABLEKS                       R5 R5 K5 ["module"]
       15 MOVE                             R6 R5
       16 JUMPIFNOT                        R6 ; [+2]
       17 GETTABLEKS                       R6 R5 K6 ["filterOptions"]
       19 MOVE                             R7 R5
       20 JUMPIFNOT                        R7 ; [+2]
       21 GETTABLEKS                       R7 R5 K7 ["clearBaselines"]
       23 LOADNIL                          R8
       24 GETUPVAL                         R9 0
       25 JUMPIFNOT                        R9 ; [+51]
       26 NEWTABLE                         R8 0 0
       28 NEWTABLE                         R9 0 0
       30 GETTABLEKS                       R10 R2 K8 ["availableDataModels"]
       32 JUMPIF                           R10 ; [+2]
       33 NEWTABLE                         R10 0 0
       35 LOADNIL                          R11
       36 LOADNIL                          R12
       37 FORGPREP                         R10
       38 FASTCALL2                        TABLE_INSERT R8 R14 ; [+5]
       40 MOVE                             R16 R8
       41 MOVE                             R17 R14
       42 GETIMPORT                        R15 K11 [table.insert]
       44 CALL                             R15 2 0
       45 GETTABLEKS                       R15 R14 K12 ["id"]
       47 LOADB                            R16 1
       48 SETTABLE                         R16 R9 R15
       49 FORGLOOP                         R10 2 ; [-12]
       51 GETTABLEKS                       R10 R2 K13 ["targetDataModel"]
       53 JUMPIFNOT                        R10 ; [+23]
       54 GETTABLEKS                       R11 R2 K13 ["targetDataModel"]
       56 GETTABLE                         R10 R9 R11
       57 JUMPIF                           R10 ; [+19]
       58 LOADN                            R12 1
       59 DUPTABLE                         R13 K15 [{"id", "text"}]
       60 GETTABLEKS                       R14 R2 K13 ["targetDataModel"]
       62 SETTABLEKS                       R14 R13 K12 ["id"]
       64 GETTABLEKS                       R16 R2 K13 ["targetDataModel"]
       66 NAMECALL                         R14 R0 K16 ["dataModelLabel"]
       68 CALL                             R14 2 1
       69 SETTABLEKS                       R14 R13 K14 ["text"]
       71 FASTCALL3                        TABLE_INSERT R8 R12 R13
       73 MOVE                             R11 R8
       74 GETIMPORT                        R10 K11 [table.insert]
       76 CALL                             R10 3 0
       77 GETUPVAL                         R9 1
       78 GETTABLEKS                       R9 R9 K17 ["provide"]
       80 NEWTABLE                         R10 0 6
       82 GETUPVAL                         R11 2
       83 GETTABLEKS                       R11 R11 K18 ["new"]
       85 MOVE                             R12 R3
       86 CALL                             R11 1 1
       87 GETUPVAL                         R12 3
       88 GETTABLEKS                       R12 R12 K18 ["new"]
       90 NAMECALL                         R13 R3 K19 ["getMouse"]
       92 CALL                             R13 1 -1
       93 CALL                             R12 -1 1
       94 GETTABLEKS                       R13 R0 K20 ["localization"]
       96 GETTABLEKS                       R14 R0 K21 ["analytics"]
       98 GETTABLEKS                       R15 R0 K22 ["DEPRECATED_stylizer"]
      100 GETUPVAL                         R16 4
      101 GETTABLEKS                       R16 R16 K18 ["new"]
      103 GETTABLEKS                       R17 R0 K23 ["design"]
      105 CALL                             R16 1 -1
      106 SETLIST                          R10 R11 -1 [1]
      108 DUPTABLE                         R11 K25 [{"MainWidget"}]
      109 GETUPVAL                         R12 5
      110 GETTABLEKS                       R12 R12 K26 ["createElement"]
      112 GETUPVAL                         R13 6
      113 NEWTABLE                         R14 16 0
      115 LOADK                            R15 K27 ["SceneAnalysis"]
      116 SETTABLEKS                       R15 R14 K28 ["Id"]
      118 SETTABLEKS                       R4 R14 K29 ["Enabled"]
      120 GETTABLEKS                       R15 R0 K20 ["localization"]
      122 LOADK                            R17 K2 ["Plugin"]
      123 LOADK                            R18 K30 ["Name"]
      124 NAMECALL                         R15 R15 K31 ["getText"]
      126 CALL                             R15 3 1
      127 SETTABLEKS                       R15 R14 K32 ["Title"]
      129 GETIMPORT                        R15 K36 [Enum.ZIndexBehavior.Sibling]
      131 SETTABLEKS                       R15 R14 K34 ["ZIndexBehavior"]
      133 GETIMPORT                        R15 K39 [Enum.InitialDockState.Bottom]
      135 SETTABLEKS                       R15 R14 K37 ["InitialDockState"]
      137 GETIMPORT                        R15 K41 [Vector2.new]
      139 LOADN                            R16 640
      140 LOADN                            R17 480
      141 CALL                             R15 2 1
      142 SETTABLEKS                       R15 R14 K42 ["Size"]
      144 GETIMPORT                        R15 K41 [Vector2.new]
      146 LOADN                            R16 250
      147 LOADN                            R17 200
      148 CALL                             R15 2 1
      149 SETTABLEKS                       R15 R14 K43 ["MinSize"]
      151 GETTABLEKS                       R15 R0 K44 ["onClose"]
      153 SETTABLEKS                       R15 R14 K45 ["OnClose"]
      155 LOADB                            R15 1
      156 SETTABLEKS                       R15 R14 K46 ["ShouldRestore"]
      158 GETTABLEKS                       R15 R0 K47 ["onRestore"]
      160 SETTABLEKS                       R15 R14 K48 ["OnWidgetRestored"]
      162 GETTABLEKS                       R15 R1 K49 ["PluginLoaderContext"]
      164 GETTABLEKS                       R15 R15 K50 ["mainDockWidget"]
      166 SETTABLEKS                       R15 R14 K51 ["Widget"]
      168 GETTABLEKS                       R15 R0 K52 ["onDockWidgetCreated"]
      170 SETTABLEKS                       R15 R14 K53 ["OnWidgetCreated"]
      172 GETTABLEKS                       R15 R0 K23 ["design"]
      174 SETTABLEKS                       R15 R14 K54 ["PluginDesign"]
      176 GETUPVAL                         R15 5
      177 GETTABLEKS                       R15 R15 K55 ["Change"]
      179 GETTABLEKS                       R15 R15 K29 ["Enabled"]
      181 GETTABLEKS                       R16 R0 K56 ["onWidgetEnabledChanged"]
      183 SETTABLE                         R16 R14 R15
      184 DUPTABLE                         R15 K58 [{"Foundations"}]
      185 GETUPVAL                         R16 5
      186 GETTABLEKS                       R16 R16 K26 ["createElement"]
      188 GETUPVAL                         R17 7
      189 DUPTABLE                         R18 K60 [{"onStyleSheetChange"}]
      190 GETTABLEKS                       R19 R0 K61 ["onFoundationStyleSheetChange"]
      192 SETTABLEKS                       R19 R18 K59 ["onStyleSheetChange"]
      194 DUPTABLE                         R19 K63 [{"ContextStack"}]
      195 GETUPVAL                         R20 5
      196 GETTABLEKS                       R20 R20 K26 ["createElement"]
      198 GETUPVAL                         R21 8
      199 GETTABLEKS                       R21 R21 K62 ["ContextStack"]
      201 DUPTABLE                         R22 K65 [{"providers"}]
      202 NEWTABLE                         R23 0 1
      204 GETUPVAL                         R24 5
      205 GETTABLEKS                       R24 R24 K26 ["createElement"]
      207 GETUPVAL                         R25 9
      208 CALL                             R24 1 -1
      209 SETLIST                          R23 R24 -1 [1]
      211 SETTABLEKS                       R23 R22 K64 ["providers"]
      213 DUPTABLE                         R23 K69 [{"Wrapper", "StyleLink", "WidgetRegister"}]
      214 GETUPVAL                         R24 5
      215 GETTABLEKS                       R24 R24 K26 ["createElement"]
      217 LOADK                            R25 K70 ["Frame"]
      218 NEWTABLE                         R26 1 0
      220 GETUPVAL                         R27 5
      221 GETTABLEKS                       R27 R27 K71 ["Tag"]
      223 LOADK                            R28 K72 ["X-Fill X-Column SceneAnalysis-BackgroundColor"]
      224 SETTABLE                         R28 R26 R27
      225 DUPTABLE                         R27 K74 [{"ContentArea"}]
      226 GETUPVAL                         R28 5
      227 GETTABLEKS                       R28 R28 K26 ["createElement"]
      229 LOADK                            R29 K70 ["Frame"]
      230 DUPTABLE                         R30 K77 [{["Size"], ["BackgroundTransparency"] = 1}]
      231 GETIMPORT                        R31 K80 [UDim2.fromScale]
      233 LOADN                            R32 1
      234 LOADN                            R33 1
      235 CALL                             R31 2 1
      236 SETTABLEKS                       R31 R30 K42 ["Size"]
      238 DUPTABLE                         R31 K85 [{"Layout", "DropdownFrame", "FilterMenu", "SplitPane"}]
      239 GETUPVAL                         R32 5
      240 GETTABLEKS                       R32 R32 K26 ["createElement"]
      242 LOADK                            R33 K86 ["UIListLayout"]
      243 DUPTABLE                         R34 K92 [{"Padding", "FillDirection", "HorizontalAlignment", "VerticalAlignment", "SortOrder"}]
      244 GETIMPORT                        R35 K94 [UDim.new]
      246 LOADN                            R36 0
      247 LOADN                            R37 0
      248 CALL                             R35 2 1
      249 SETTABLEKS                       R35 R34 K87 ["Padding"]
      251 GETIMPORT                        R35 K96 [Enum.FillDirection.Vertical]
      253 SETTABLEKS                       R35 R34 K88 ["FillDirection"]
      255 GETIMPORT                        R35 K98 [Enum.HorizontalAlignment.Left]
      257 SETTABLEKS                       R35 R34 K89 ["HorizontalAlignment"]
      259 GETIMPORT                        R35 K100 [Enum.VerticalAlignment.Top]
      261 SETTABLEKS                       R35 R34 K90 ["VerticalAlignment"]
      263 GETIMPORT                        R35 K102 [Enum.SortOrder.LayoutOrder]
      265 SETTABLEKS                       R35 R34 K91 ["SortOrder"]
      267 CALL                             R32 2 1
      268 SETTABLEKS                       R32 R31 K81 ["Layout"]
      270 GETUPVAL                         R32 5
      271 GETTABLEKS                       R32 R32 K26 ["createElement"]
      273 LOADK                            R33 K70 ["Frame"]
      274 NEWTABLE                         R34 4 0
      276 GETIMPORT                        R35 K103 [UDim2.new]
      278 LOADN                            R36 1
      279 LOADN                            R37 0
      280 LOADN                            R38 0
      281 LOADN                            R39 30
      282 CALL                             R35 4 1
      283 SETTABLEKS                       R35 R34 K42 ["Size"]
      285 LOADN                            R35 1
      286 SETTABLEKS                       R35 R34 K101 ["LayoutOrder"]
      288 LOADN                            R35 1
      289 SETTABLEKS                       R35 R34 K75 ["BackgroundTransparency"]
      291 GETUPVAL                         R35 5
      292 GETTABLEKS                       R35 R35 K55 ["Change"]
      294 GETTABLEKS                       R35 R35 K104 ["AbsoluteSize"]
      296 GETTABLEKS                       R36 R0 K105 ["onHeaderSizeChange"]
      298 SETTABLE                         R36 R34 R35
      299 DUPTABLE                         R35 K111 [{"UIPadding", "Layout", "DataModelDropdownContainer", "DropdownContainer", "SearchContainer", "RightGroup"}]
      300 GETUPVAL                         R36 5
      301 GETTABLEKS                       R36 R36 K26 ["createElement"]
      303 LOADK                            R37 K106 ["UIPadding"]
      304 DUPTABLE                         R38 K116 [{"PaddingLeft", "PaddingRight", "PaddingTop", "PaddingBottom"}]
      305 GETIMPORT                        R39 K94 [UDim.new]
      307 LOADN                            R40 0
      308 LOADN                            R41 4
      309 CALL                             R39 2 1
      310 SETTABLEKS                       R39 R38 K112 ["PaddingLeft"]
      312 GETIMPORT                        R39 K94 [UDim.new]
      314 LOADN                            R40 0
      315 LOADN                            R41 4
      316 CALL                             R39 2 1
      317 SETTABLEKS                       R39 R38 K113 ["PaddingRight"]
      319 GETIMPORT                        R39 K94 [UDim.new]
      321 LOADN                            R40 0
      322 LOADN                            R41 4
      323 CALL                             R39 2 1
      324 SETTABLEKS                       R39 R38 K114 ["PaddingTop"]
      326 GETIMPORT                        R39 K94 [UDim.new]
      328 LOADN                            R40 0
      329 LOADN                            R41 4
      330 CALL                             R39 2 1
      331 SETTABLEKS                       R39 R38 K115 ["PaddingBottom"]
      333 CALL                             R36 2 1
      334 SETTABLEKS                       R36 R35 K106 ["UIPadding"]
      336 GETUPVAL                         R36 5
      337 GETTABLEKS                       R36 R36 K26 ["createElement"]
      339 LOADK                            R37 K86 ["UIListLayout"]
      340 DUPTABLE                         R38 K117 [{"FillDirection", "HorizontalAlignment", "VerticalAlignment", "Padding", "SortOrder"}]
      341 GETIMPORT                        R39 K119 [Enum.FillDirection.Horizontal]
      343 SETTABLEKS                       R39 R38 K88 ["FillDirection"]
      345 GETIMPORT                        R39 K98 [Enum.HorizontalAlignment.Left]
      347 SETTABLEKS                       R39 R38 K89 ["HorizontalAlignment"]
      349 GETIMPORT                        R39 K121 [Enum.VerticalAlignment.Center]
      351 SETTABLEKS                       R39 R38 K90 ["VerticalAlignment"]
      353 GETIMPORT                        R39 K94 [UDim.new]
      355 LOADN                            R40 0
      356 LOADN                            R41 4
      357 CALL                             R39 2 1
      358 SETTABLEKS                       R39 R38 K87 ["Padding"]
      360 GETIMPORT                        R39 K102 [Enum.SortOrder.LayoutOrder]
      362 SETTABLEKS                       R39 R38 K91 ["SortOrder"]
      364 CALL                             R36 2 1
      365 SETTABLEKS                       R36 R35 K81 ["Layout"]
      367 GETUPVAL                         R37 0
      368 JUMPIFNOT                        R37 ; [+53]
      369 GETUPVAL                         R36 5
      370 GETTABLEKS                       R36 R36 K26 ["createElement"]
      372 LOADK                            R37 K70 ["Frame"]
      373 DUPTABLE                         R38 K123 [{["Size"], ["BackgroundTransparency"] = 1, ["LayoutOrder"] = 0}]
      374 GETIMPORT                        R39 K103 [UDim2.new]
      376 LOADN                            R40 0
      377 LOADN                            R41 140
      378 LOADN                            R42 1
      379 LOADN                            R43 0
      380 CALL                             R39 4 1
      381 SETTABLEKS                       R39 R38 K42 ["Size"]
      383 DUPTABLE                         R39 K125 [{"Dropdown"}]
      384 GETUPVAL                         R40 5
      385 GETTABLEKS                       R40 R40 K26 ["createElement"]
      387 GETUPVAL                         R41 10
      388 GETTABLEKS                       R41 R41 K126 ["Root"]
      390 DUPTABLE                         R42 K134 [{["label"] = "", ["width"], ["size"], ["value"], ["items"], ["onItemChanged"]}]
      391 GETIMPORT                        R43 K94 [UDim.new]
      393 LOADN                            R44 1
      394 LOADN                            R45 0
      395 CALL                             R43 2 1
      396 SETTABLEKS                       R43 R42 K129 ["width"]
      398 GETUPVAL                         R43 11
      399 GETTABLEKS                       R43 R43 K135 ["Enums"]
      401 GETTABLEKS                       R43 R43 K136 ["InputSize"]
      403 GETTABLEKS                       R43 R43 K137 ["XSmall"]
      405 SETTABLEKS                       R43 R42 K130 ["size"]
      407 GETTABLEKS                       R43 R2 K13 ["targetDataModel"]
      409 SETTABLEKS                       R43 R42 K131 ["value"]
      411 SETTABLEKS                       R8 R42 K132 ["items"]
      413 NEWCLOSURE                       R43 P0
      414 CAPTURE                          VAL R0
      415 SETTABLEKS                       R43 R42 K133 ["onItemChanged"]
      417 CALL                             R40 2 1
      418 SETTABLEKS                       R40 R39 K124 ["Dropdown"]
      420 CALL                             R36 3 1
      421 JUMPIF                           R36 ; [+1]
      422 LOADNIL                          R36
      423 SETTABLEKS                       R36 R35 K107 ["DataModelDropdownContainer"]
      425 GETUPVAL                         R36 5
      426 GETTABLEKS                       R36 R36 K26 ["createElement"]
      428 LOADK                            R37 K70 ["Frame"]
      429 DUPTABLE                         R38 K138 [{["Size"], ["BackgroundTransparency"] = 1, ["LayoutOrder"] = 1}]
      430 GETIMPORT                        R39 K103 [UDim2.new]
      432 LOADN                            R40 0
      433 LOADN                            R41 200
      434 LOADN                            R42 1
      435 LOADN                            R43 0
      436 CALL                             R39 4 1
      437 SETTABLEKS                       R39 R38 K42 ["Size"]
      439 DUPTABLE                         R39 K125 [{"Dropdown"}]
      440 GETUPVAL                         R40 5
      441 GETTABLEKS                       R40 R40 K26 ["createElement"]
      443 GETUPVAL                         R41 10
      444 GETTABLEKS                       R41 R41 K126 ["Root"]
      446 DUPTABLE                         R42 K134 [{["label"] = "", ["width"], ["size"], ["value"], ["items"], ["onItemChanged"]}]
      447 GETIMPORT                        R43 K94 [UDim.new]
      449 LOADN                            R44 1
      450 LOADN                            R45 0
      451 CALL                             R43 2 1
      452 SETTABLEKS                       R43 R42 K129 ["width"]
      454 GETUPVAL                         R43 11
      455 GETTABLEKS                       R43 R43 K135 ["Enums"]
      457 GETTABLEKS                       R43 R43 K136 ["InputSize"]
      459 GETTABLEKS                       R43 R43 K137 ["XSmall"]
      461 SETTABLEKS                       R43 R42 K130 ["size"]
      463 GETTABLEKS                       R43 R0 K1 ["state"]
      465 GETTABLEKS                       R43 R43 K4 ["selectedCategory"]
      467 GETTABLEKS                       R43 R43 K12 ["id"]
      469 SETTABLEKS                       R43 R42 K131 ["value"]
      471 GETTABLEKS                       R43 R0 K139 ["categories"]
      473 SETTABLEKS                       R43 R42 K132 ["items"]
      475 NEWCLOSURE                       R43 P1
      476 CAPTURE                          VAL R0
      477 SETTABLEKS                       R43 R42 K133 ["onItemChanged"]
      479 CALL                             R40 2 1
      480 SETTABLEKS                       R40 R39 K124 ["Dropdown"]
      482 CALL                             R36 3 1
      483 SETTABLEKS                       R36 R35 K108 ["DropdownContainer"]
      485 GETUPVAL                         R37 12
      486 JUMPIFNOT                        R37 ; [+10]
      487 GETTABLEKS                       R37 R2 K140 ["windowWidth"]
      489 JUMPIFEQKN                       R37 K122 [0] ; [+7]
      491 LOADB                            R36 0
      492 GETTABLEKS                       R37 R2 K140 ["windowWidth"]
      494 LOADN                            R38 400
      495 JUMPIFNOTLE                      R38 R37 ; [+80]
      497 GETUPVAL                         R36 5
      498 GETTABLEKS                       R36 R36 K26 ["createElement"]
      500 LOADK                            R37 K70 ["Frame"]
      501 DUPTABLE                         R38 K142 [{["Size"], ["BackgroundTransparency"] = 1, ["LayoutOrder"] = 2}]
      502 GETIMPORT                        R39 K80 [UDim2.fromScale]
      504 LOADN                            R40 0
      505 LOADN                            R41 1
      506 CALL                             R39 2 1
      507 SETTABLEKS                       R39 R38 K42 ["Size"]
      509 DUPTABLE                         R39 K145 [{"UIFlexItem", "SearchInput"}]
      510 GETUPVAL                         R40 5
      511 GETTABLEKS                       R40 R40 K26 ["createElement"]
      513 LOADK                            R41 K143 ["UIFlexItem"]
      514 DUPTABLE                         R42 K147 [{"FlexMode"}]
      515 GETIMPORT                        R43 K150 [Enum.UIFlexMode.Fill]
      517 SETTABLEKS                       R43 R42 K146 ["FlexMode"]
      519 CALL                             R40 2 1
      520 SETTABLEKS                       R40 R39 K143 ["UIFlexItem"]
      522 GETUPVAL                         R40 5
      523 GETTABLEKS                       R40 R40 K26 ["createElement"]
      525 GETUPVAL                         R41 13
      526 DUPTABLE                         R42 K154 [{["label"] = "", ["leadingIcon"], ["placeholder"], ["width"], ["size"], ["text"], ["onChanged"]}]
      527 GETUPVAL                         R43 11
      528 GETTABLEKS                       R43 R43 K135 ["Enums"]
      530 GETTABLEKS                       R43 R43 K155 ["IconName"]
      532 GETTABLEKS                       R43 R43 K156 ["MagnifyingGlass"]
      534 SETTABLEKS                       R43 R42 K151 ["leadingIcon"]
      536 GETTABLEKS                       R43 R0 K20 ["localization"]
      538 LOADK                            R45 K157 ["Controls"]
      539 LOADK                            R46 K158 ["SearchPlaceholder"]
      540 NAMECALL                         R43 R43 K31 ["getText"]
      542 CALL                             R43 3 1
      543 SETTABLEKS                       R43 R42 K152 ["placeholder"]
      545 GETIMPORT                        R43 K94 [UDim.new]
      547 LOADN                            R44 1
      548 LOADN                            R45 0
      549 CALL                             R43 2 1
      550 SETTABLEKS                       R43 R42 K129 ["width"]
      552 GETUPVAL                         R43 11
      553 GETTABLEKS                       R43 R43 K135 ["Enums"]
      555 GETTABLEKS                       R43 R43 K136 ["InputSize"]
      557 GETTABLEKS                       R43 R43 K137 ["XSmall"]
      559 SETTABLEKS                       R43 R42 K130 ["size"]
      561 GETTABLEKS                       R44 R0 K1 ["state"]
      563 GETTABLEKS                       R44 R44 K159 ["searchTerm"]
      565 ORK                              R43 R44 K128 [""]
      566 SETTABLEKS                       R43 R42 K14 ["text"]
      568 NEWCLOSURE                       R43 P2
      569 CAPTURE                          VAL R0
      570 SETTABLEKS                       R43 R42 K153 ["onChanged"]
      572 CALL                             R40 2 1
      573 SETTABLEKS                       R40 R39 K144 ["SearchInput"]
      575 CALL                             R36 3 1
      576 SETTABLEKS                       R36 R35 K109 ["SearchContainer"]
      578 GETUPVAL                         R36 5
      579 GETTABLEKS                       R36 R36 K26 ["createElement"]
      581 LOADK                            R37 K70 ["Frame"]
      582 DUPTABLE                         R38 K162 [{["AutomaticSize"], ["Size"], ["BackgroundTransparency"] = 1, ["LayoutOrder"] = 3}]
      583 GETIMPORT                        R39 K164 [Enum.AutomaticSize.X]
      585 SETTABLEKS                       R39 R38 K160 ["AutomaticSize"]
      587 GETIMPORT                        R39 K80 [UDim2.fromScale]
      589 LOADN                            R40 0
      590 LOADN                            R41 1
      591 CALL                             R39 2 1
      592 SETTABLEKS                       R39 R38 K42 ["Size"]
      594 DUPTABLE                         R39 K169 [{"Layout", "ManualRefreshButton", "AutoupdateToggle", "ClearBaselineButton", "FilterButton"}]
      595 GETUPVAL                         R40 5
      596 GETTABLEKS                       R40 R40 K26 ["createElement"]
      598 LOADK                            R41 K86 ["UIListLayout"]
      599 GETUPVAL                         R43 12
      600 JUMPIFNOT                        R43 ; [+18]
      601 DUPTABLE                         R42 K170 [{"FillDirection", "HorizontalAlignment", "VerticalAlignment", "SortOrder"}]
      602 GETIMPORT                        R43 K119 [Enum.FillDirection.Horizontal]
      604 SETTABLEKS                       R43 R42 K88 ["FillDirection"]
      606 GETIMPORT                        R43 K172 [Enum.HorizontalAlignment.Right]
      608 SETTABLEKS                       R43 R42 K89 ["HorizontalAlignment"]
      610 GETIMPORT                        R43 K121 [Enum.VerticalAlignment.Center]
      612 SETTABLEKS                       R43 R42 K90 ["VerticalAlignment"]
      614 GETIMPORT                        R43 K102 [Enum.SortOrder.LayoutOrder]
      616 SETTABLEKS                       R43 R42 K91 ["SortOrder"]
      618 JUMP                             ; [+13]
      619 DUPTABLE                         R42 K173 [{"FillDirection", "HorizontalAlignment", "VerticalAlignment"}]
      620 GETIMPORT                        R43 K119 [Enum.FillDirection.Horizontal]
      622 SETTABLEKS                       R43 R42 K88 ["FillDirection"]
      624 GETIMPORT                        R43 K172 [Enum.HorizontalAlignment.Right]
      626 SETTABLEKS                       R43 R42 K89 ["HorizontalAlignment"]
      628 GETIMPORT                        R43 K121 [Enum.VerticalAlignment.Center]
      630 SETTABLEKS                       R43 R42 K90 ["VerticalAlignment"]
      632 CALL                             R40 2 1
      633 SETTABLEKS                       R40 R39 K81 ["Layout"]
      635 GETUPVAL                         R40 12
      636 JUMPIFNOT                        R40 ; [+31]
      637 GETTABLEKS                       R40 R2 K174 ["paused"]
      639 JUMPIFNOT                        R40 ; [+28]
      640 GETUPVAL                         R40 5
      641 GETTABLEKS                       R40 R40 K26 ["createElement"]
      643 GETUPVAL                         R41 14
      644 DUPTABLE                         R42 K177 [{["LayoutOrder"] = 1, ["icon"], ["size"], ["onActivated"]}]
      645 GETUPVAL                         R43 11
      646 GETTABLEKS                       R43 R43 K135 ["Enums"]
      648 GETTABLEKS                       R43 R43 K155 ["IconName"]
      650 GETTABLEKS                       R43 R43 K178 ["ArrowSpinClockwise"]
      652 SETTABLEKS                       R43 R42 K175 ["icon"]
      654 GETUPVAL                         R43 11
      655 GETTABLEKS                       R43 R43 K135 ["Enums"]
      657 GETTABLEKS                       R43 R43 K136 ["InputSize"]
      659 GETTABLEKS                       R43 R43 K179 ["Small"]
      661 SETTABLEKS                       R43 R42 K130 ["size"]
      663 NEWCLOSURE                       R43 P3
      664 CAPTURE                          VAL R0
      665 SETTABLEKS                       R43 R42 K176 ["onActivated"]
      667 CALL                             R40 2 1
      668 SETTABLEKS                       R40 R39 K165 ["ManualRefreshButton"]
      670 GETUPVAL                         R41 12
      671 JUMPIFNOT                        R41 ; [+10]
      672 GETTABLEKS                       R41 R2 K140 ["windowWidth"]
      674 JUMPIFEQKN                       R41 K122 [0] ; [+7]
      676 LOADB                            R40 0
      677 GETTABLEKS                       R41 R2 K140 ["windowWidth"]
      679 LOADN                            R42 400
      680 JUMPIFNOTLE                      R42 R41 ; [+37]
      682 GETUPVAL                         R40 5
      683 GETTABLEKS                       R40 R40 K26 ["createElement"]
      685 GETUPVAL                         R41 15
      686 DUPTABLE                         R42 K181 [{"LayoutOrder", "isChecked", "label", "size", "onActivated"}]
      687 GETUPVAL                         R44 12
      688 JUMPIFNOT                        R44 ; [+2]
      689 LOADN                            R43 2
      690 JUMP                             ; [+1]
      691 LOADN                            R43 1
      692 SETTABLEKS                       R43 R42 K101 ["LayoutOrder"]
      694 GETTABLEKS                       R44 R2 K174 ["paused"]
      696 NOT                              R43 R44
      697 SETTABLEKS                       R43 R42 K180 ["isChecked"]
      699 GETTABLEKS                       R43 R0 K20 ["localization"]
      701 LOADK                            R45 K157 ["Controls"]
      702 LOADK                            R46 K166 ["AutoupdateToggle"]
      703 NAMECALL                         R43 R43 K31 ["getText"]
      705 CALL                             R43 3 1
      706 SETTABLEKS                       R43 R42 K127 ["label"]
      708 GETUPVAL                         R43 16
      709 GETTABLEKS                       R43 R43 K179 ["Small"]
      711 SETTABLEKS                       R43 R42 K130 ["size"]
      713 NEWCLOSURE                       R43 P4
      714 CAPTURE                          VAL R0
      715 SETTABLEKS                       R43 R42 K176 ["onActivated"]
      717 CALL                             R40 2 1
      718 SETTABLEKS                       R40 R39 K166 ["AutoupdateToggle"]
      720 MOVE                             R40 R7
      721 JUMPIFNOT                        R40 ; [+46]
      722 GETUPVAL                         R40 5
      723 GETTABLEKS                       R40 R40 K26 ["createElement"]
      725 GETUPVAL                         R41 14
      726 DUPTABLE                         R42 K182 [{"LayoutOrder", "icon", "size", "onActivated"}]
      727 GETUPVAL                         R44 12
      728 JUMPIFNOT                        R44 ; [+2]
      729 LOADN                            R43 3
      730 JUMP                             ; [+1]
      731 LOADN                            R43 2
      732 SETTABLEKS                       R43 R42 K101 ["LayoutOrder"]
      734 GETUPVAL                         R44 12
      735 JUMPIFNOT                        R44 ; [+8]
      736 GETUPVAL                         R43 11
      737 GETTABLEKS                       R43 R43 K135 ["Enums"]
      739 GETTABLEKS                       R43 R43 K155 ["IconName"]
      741 GETTABLEKS                       R43 R43 K183 ["Eraser"]
      743 JUMP                             ; [+7]
      744 GETUPVAL                         R43 11
      745 GETTABLEKS                       R43 R43 K135 ["Enums"]
      747 GETTABLEKS                       R43 R43 K155 ["IconName"]
      749 GETTABLEKS                       R43 R43 K184 ["ArrowRotateRight"]
      751 SETTABLEKS                       R43 R42 K175 ["icon"]
      753 GETUPVAL                         R43 11
      754 GETTABLEKS                       R43 R43 K135 ["Enums"]
      756 GETTABLEKS                       R43 R43 K136 ["InputSize"]
      758 GETTABLEKS                       R43 R43 K179 ["Small"]
      760 SETTABLEKS                       R43 R42 K130 ["size"]
      762 NEWCLOSURE                       R43 P5
      763 CAPTURE                          VAL R5
      764 CAPTURE                          VAL R0
      765 SETTABLEKS                       R43 R42 K176 ["onActivated"]
      767 CALL                             R40 2 1
      768 SETTABLEKS                       R40 R39 K167 ["ClearBaselineButton"]
      770 MOVE                             R40 R6
      771 JUMPIFNOT                        R40 ; [+35]
      772 GETUPVAL                         R40 5
      773 GETTABLEKS                       R40 R40 K26 ["createElement"]
      775 GETUPVAL                         R41 14
      776 DUPTABLE                         R42 K182 [{"LayoutOrder", "icon", "size", "onActivated"}]
      777 GETUPVAL                         R44 12
      778 JUMPIFNOT                        R44 ; [+2]
      779 LOADN                            R43 4
      780 JUMP                             ; [+1]
      781 LOADN                            R43 3
      782 SETTABLEKS                       R43 R42 K101 ["LayoutOrder"]
      784 GETUPVAL                         R43 11
      785 GETTABLEKS                       R43 R43 K135 ["Enums"]
      787 GETTABLEKS                       R43 R43 K155 ["IconName"]
      789 GETTABLEKS                       R43 R43 K185 ["ThreeSlidersHorizontal"]
      791 SETTABLEKS                       R43 R42 K175 ["icon"]
      793 GETUPVAL                         R43 11
      794 GETTABLEKS                       R43 R43 K135 ["Enums"]
      796 GETTABLEKS                       R43 R43 K136 ["InputSize"]
      798 GETTABLEKS                       R43 R43 K179 ["Small"]
      800 SETTABLEKS                       R43 R42 K130 ["size"]
      802 NEWCLOSURE                       R43 P6
      803 CAPTURE                          VAL R0
      804 SETTABLEKS                       R43 R42 K176 ["onActivated"]
      806 CALL                             R40 2 1
      807 SETTABLEKS                       R40 R39 K168 ["FilterButton"]
      809 CALL                             R36 3 1
      810 SETTABLEKS                       R36 R35 K110 ["RightGroup"]
      812 CALL                             R32 3 1
      813 SETTABLEKS                       R32 R31 K82 ["DropdownFrame"]
      815 MOVE                             R32 R6
      816 JUMPIFNOT                        R32 ; [+119]
      817 GETTABLEKS                       R32 R2 K186 ["filterMenuOpen"]
      819 JUMPIFNOT                        R32 ; [+116]
      820 GETUPVAL                         R32 5
      821 GETTABLEKS                       R32 R32 K26 ["createElement"]
      823 LOADK                            R33 K70 ["Frame"]
      824 DUPTABLE                         R34 K187 [{["Size"], ["LayoutOrder"] = 2, ["BackgroundTransparency"] = 1}]
      825 GETIMPORT                        R35 K103 [UDim2.new]
      827 LOADN                            R36 1
      828 LOADN                            R37 0
      829 LOADN                            R38 0
      830 LOADN                            R39 30
      831 CALL                             R35 4 1
      832 SETTABLEKS                       R35 R34 K42 ["Size"]
      834 DUPTABLE                         R35 K188 [{"UIPadding", "UIListLayout"}]
      835 GETUPVAL                         R36 5
      836 GETTABLEKS                       R36 R36 K26 ["createElement"]
      838 LOADK                            R37 K106 ["UIPadding"]
      839 DUPTABLE                         R38 K189 [{"PaddingLeft", "PaddingRight"}]
      840 GETIMPORT                        R39 K94 [UDim.new]
      842 LOADN                            R40 0
      843 LOADN                            R41 4
      844 CALL                             R39 2 1
      845 SETTABLEKS                       R39 R38 K112 ["PaddingLeft"]
      847 GETIMPORT                        R39 K94 [UDim.new]
      849 LOADN                            R40 0
      850 LOADN                            R41 4
      851 CALL                             R39 2 1
      852 SETTABLEKS                       R39 R38 K113 ["PaddingRight"]
      854 CALL                             R36 2 1
      855 SETTABLEKS                       R36 R35 K106 ["UIPadding"]
      857 GETUPVAL                         R36 5
      858 GETTABLEKS                       R36 R36 K26 ["createElement"]
      860 LOADK                            R37 K86 ["UIListLayout"]
      861 DUPTABLE                         R38 K190 [{"FillDirection", "VerticalAlignment", "Padding"}]
      862 GETIMPORT                        R39 K119 [Enum.FillDirection.Horizontal]
      864 SETTABLEKS                       R39 R38 K88 ["FillDirection"]
      866 GETIMPORT                        R39 K121 [Enum.VerticalAlignment.Center]
      868 SETTABLEKS                       R39 R38 K90 ["VerticalAlignment"]
      870 GETIMPORT                        R39 K94 [UDim.new]
      872 LOADN                            R40 0
      873 LOADN                            R41 12
      874 CALL                             R39 2 1
      875 SETTABLEKS                       R39 R38 K87 ["Padding"]
      877 CALL                             R36 2 1
      878 SETTABLEKS                       R36 R35 K86 ["UIListLayout"]
      880 GETTABLEKS                       R36 R2 K191 ["filterState"]
      882 JUMPIF                           R36 ; [+6]
      883 GETTABLEKS                       R36 R5 K192 ["getFilterStateObservable"]
      885 CALL                             R36 0 1
      886 GETTABLEKS                       R36 R36 K193 ["get"]
      888 CALL                             R36 0 1
      889 GETTABLEKS                       R37 R5 K6 ["filterOptions"]
      891 LOADNIL                          R38
      892 LOADNIL                          R39
      893 FORGPREP                         R37
      894 LOADK                            R43 K194 ["Filter_"]
      895 GETTABLEKS                       R44 R41 K12 ["id"]
      897 CONCAT                           R42 R43 R44
      898 GETUPVAL                         R43 5
      899 GETTABLEKS                       R43 R43 K26 ["createElement"]
      901 GETUPVAL                         R44 15
      902 DUPTABLE                         R45 K195 [{"LayoutOrder", "label", "isChecked", "size", "onActivated"}]
      903 SETTABLEKS                       R40 R45 K101 ["LayoutOrder"]
      905 GETTABLEKS                       R46 R41 K14 ["text"]
      907 SETTABLEKS                       R46 R45 K127 ["label"]
      909 GETTABLEKS                       R48 R41 K12 ["id"]
      911 GETTABLE                         R47 R36 R48
      912 ORK                              R46 R47 K196 [False]
      913 SETTABLEKS                       R46 R45 K180 ["isChecked"]
      915 GETUPVAL                         R46 11
      916 GETTABLEKS                       R46 R46 K135 ["Enums"]
      918 GETTABLEKS                       R46 R46 K136 ["InputSize"]
      920 GETTABLEKS                       R46 R46 K179 ["Small"]
      922 SETTABLEKS                       R46 R45 K130 ["size"]
      924 NEWCLOSURE                       R46 P7
      925 CAPTURE                          VAL R5
      926 CAPTURE                          VAL R41
      927 CAPTURE                          VAL R36
      928 CAPTURE                          VAL R0
      929 SETTABLEKS                       R46 R45 K176 ["onActivated"]
      931 CALL                             R43 2 1
      932 SETTABLE                         R43 R35 R42
      933 FORGLOOP                         R37 2 ; [-40]
      935 CALL                             R32 3 1
      936 SETTABLEKS                       R32 R31 K83 ["FilterMenu"]
      938 GETUPVAL                         R32 5
      939 GETTABLEKS                       R32 R32 K26 ["createElement"]
      941 GETUPVAL                         R33 17
      942 DUPTABLE                         R34 K204 [{["Size"], ["LayoutOrder"] = 3, ["InitialSizes"], ["UseScale"] = True, ["ClampSize"] = True, ["HideBars"] = False, ["MinSizes"], ["MaxSizes"], ["Layout"]}]
      943 GETIMPORT                        R35 K80 [UDim2.fromScale]
      945 LOADN                            R36 1
      946 LOADN                            R37 1
      947 CALL                             R35 2 1
      948 SETTABLEKS                       R35 R34 K42 ["Size"]
      950 NEWTABLE                         R35 0 2
      952 GETIMPORT                        R36 K94 [UDim.new]
      954 LOADK                            R37 K205 [0.5]
      955 LOADN                            R38 0
      956 CALL                             R36 2 1
      957 GETIMPORT                        R37 K94 [UDim.new]
      959 LOADK                            R38 K205 [0.5]
      960 LOADN                            R39 0
      961 CALL                             R37 2 -1
      962 SETLIST                          R35 R36 -1 [1]
      964 SETTABLEKS                       R35 R34 K197 ["InitialSizes"]
      966 NEWTABLE                         R35 0 2
      968 GETIMPORT                        R36 K94 [UDim.new]
      970 LOADK                            R37 K206 [0.1]
      971 LOADN                            R38 0
      972 CALL                             R36 2 1
      973 GETIMPORT                        R37 K94 [UDim.new]
      975 LOADK                            R38 K206 [0.1]
      976 LOADN                            R39 0
      977 CALL                             R37 2 -1
      978 SETLIST                          R35 R36 -1 [1]
      980 SETTABLEKS                       R35 R34 K202 ["MinSizes"]
      982 NEWTABLE                         R35 0 2
      984 LOADNIL                          R36
      985 LOADNIL                          R37
      986 SETLIST                          R35 R36 2 [1]
      988 SETTABLEKS                       R35 R34 K203 ["MaxSizes"]
      990 GETIMPORT                        R35 K96 [Enum.FillDirection.Vertical]
      992 SETTABLEKS                       R35 R34 K81 ["Layout"]
      994 NEWTABLE                         R35 0 2
      996 GETUPVAL                         R36 5
      997 GETTABLEKS                       R36 R36 K26 ["createElement"]
      999 LOADK                            R37 K70 ["Frame"]
     1000 DUPTABLE                         R38 K208 [{["Size"], ["Position"], ["BackgroundTransparency"] = 1}]
     1001 GETIMPORT                        R39 K80 [UDim2.fromScale]
     1003 LOADN                            R40 1
     1004 LOADN                            R41 1
     1005 CALL                             R39 2 1
     1006 SETTABLEKS                       R39 R38 K42 ["Size"]
     1008 GETIMPORT                        R39 K103 [UDim2.new]
     1010 LOADN                            R40 0
     1011 LOADN                            R41 0
     1012 LOADN                            R42 0
     1013 LOADN                            R43 0
     1014 CALL                             R39 4 1
     1015 SETTABLEKS                       R39 R38 K207 ["Position"]
     1017 DUPTABLE                         R39 K210 [{"Treemap"}]
     1018 GETUPVAL                         R40 5
     1019 GETTABLEKS                       R40 R40 K26 ["createElement"]
     1021 GETUPVAL                         R41 18
     1022 DUPTABLE                         R42 K217 [{"ref", "Size", "Position", "NodeOutput", "treemapContext", "valueFormat", "colorRamp", "localization", "tooltipLabels"}]
     1023 GETTABLEKS                       R43 R0 K218 ["treemapRef"]
     1025 SETTABLEKS                       R43 R42 K211 ["ref"]
     1027 GETIMPORT                        R43 K103 [UDim2.new]
     1029 LOADN                            R44 1
     1030 LOADN                            R45 -8
     1031 LOADN                            R46 1
     1032 LOADN                            R47 -8
     1033 CALL                             R43 4 1
     1034 SETTABLEKS                       R43 R42 K42 ["Size"]
     1036 GETIMPORT                        R43 K220 [UDim2.fromOffset]
     1038 LOADN                            R44 4
     1039 LOADN                            R45 4
     1040 CALL                             R43 2 1
     1041 SETTABLEKS                       R43 R42 K207 ["Position"]
     1043 GETUPVAL                         R43 19
     1044 GETTABLEKS                       R43 R43 K221 ["mockData"]
     1046 SETTABLEKS                       R43 R42 K212 ["NodeOutput"]
     1048 GETTABLEKS                       R43 R0 K213 ["treemapContext"]
     1050 SETTABLEKS                       R43 R42 K213 ["treemapContext"]
     1052 GETTABLEKS                       R44 R2 K4 ["selectedCategory"]
     1054 JUMPIFNOT                        R44 ; [+5]
     1055 GETTABLEKS                       R43 R2 K4 ["selectedCategory"]
     1057 GETTABLEKS                       R43 R43 K214 ["valueFormat"]
     1059 JUMPIF                           R43 ; [+1]
     1060 LOADK                            R43 K222 ["memory"]
     1061 SETTABLEKS                       R43 R42 K214 ["valueFormat"]
     1063 GETTABLEKS                       R44 R2 K4 ["selectedCategory"]
     1065 JUMPIFNOT                        R44 ; [+5]
     1066 GETTABLEKS                       R43 R2 K4 ["selectedCategory"]
     1068 GETTABLEKS                       R43 R43 K215 ["colorRamp"]
     1070 JUMPIF                           R43 ; [+3]
     1071 GETUPVAL                         R43 20
     1072 GETTABLEKS                       R43 R43 K223 ["Default"]
     1074 SETTABLEKS                       R43 R42 K215 ["colorRamp"]
     1076 GETTABLEKS                       R43 R0 K20 ["localization"]
     1078 SETTABLEKS                       R43 R42 K20 ["localization"]
     1080 GETTABLEKS                       R44 R2 K4 ["selectedCategory"]
     1082 JUMPIFNOT                        R44 ; [+12]
     1083 GETTABLEKS                       R44 R2 K4 ["selectedCategory"]
     1085 GETTABLEKS                       R44 R44 K5 ["module"]
     1087 JUMPIFNOT                        R44 ; [+7]
     1088 GETTABLEKS                       R43 R2 K4 ["selectedCategory"]
     1090 GETTABLEKS                       R43 R43 K5 ["module"]
     1092 GETTABLEKS                       R43 R43 K216 ["tooltipLabels"]
     1094 JUMPIF                           R43 ; [+1]
     1095 LOADNIL                          R43
     1096 SETTABLEKS                       R43 R42 K216 ["tooltipLabels"]
     1098 CALL                             R40 2 1
     1099 SETTABLEKS                       R40 R39 K209 ["Treemap"]
     1101 CALL                             R36 3 1
     1102 GETUPVAL                         R37 5
     1103 GETTABLEKS                       R37 R37 K26 ["createElement"]
     1105 LOADK                            R38 K70 ["Frame"]
     1106 DUPTABLE                         R39 K225 [{["Size"], ["BackgroundTransparency"] = 1, ["ClipsDescendants"]}]
     1107 GETIMPORT                        R40 K103 [UDim2.new]
     1109 LOADN                            R41 1
     1110 LOADN                            R42 0
     1111 LOADN                            R43 1
     1112 LOADN                            R44 -32
     1113 CALL                             R40 4 1
     1114 SETTABLEKS                       R40 R39 K42 ["Size"]
     1116 GETUPVAL                         R40 12
     1117 SETTABLEKS                       R40 R39 K224 ["ClipsDescendants"]
     1119 DUPTABLE                         R40 K230 [{"ListPadding", "UIListLayout", "Summary", "ListWrapper", "WarningBar"}]
     1120 GETUPVAL                         R41 5
     1121 GETTABLEKS                       R41 R41 K26 ["createElement"]
     1123 LOADK                            R42 K106 ["UIPadding"]
     1124 DUPTABLE                         R43 K231 [{"PaddingLeft"}]
     1125 GETIMPORT                        R44 K94 [UDim.new]
     1127 LOADN                            R45 0
     1128 LOADN                            R46 4
     1129 CALL                             R44 2 1
     1130 SETTABLEKS                       R44 R43 K112 ["PaddingLeft"]
     1132 CALL                             R41 2 1
     1133 SETTABLEKS                       R41 R40 K226 ["ListPadding"]
     1135 GETUPVAL                         R41 5
     1136 GETTABLEKS                       R41 R41 K26 ["createElement"]
     1138 LOADK                            R42 K86 ["UIListLayout"]
     1139 DUPTABLE                         R43 K232 [{"SortOrder", "FillDirection"}]
     1140 GETIMPORT                        R44 K102 [Enum.SortOrder.LayoutOrder]
     1142 SETTABLEKS                       R44 R43 K91 ["SortOrder"]
     1144 GETIMPORT                        R44 K96 [Enum.FillDirection.Vertical]
     1146 SETTABLEKS                       R44 R43 K88 ["FillDirection"]
     1148 CALL                             R41 2 1
     1149 SETTABLEKS                       R41 R40 K86 ["UIListLayout"]
     1151 GETUPVAL                         R41 5
     1152 GETTABLEKS                       R41 R41 K26 ["createElement"]
     1154 GETUPVAL                         R42 21
     1155 DUPTABLE                         R43 K236 [{["LayoutOrder"] = 1, ["query"], ["queryInfo"], ["selectedIdsHash"], ["localization"]}]
     1156 GETTABLEKS                       R45 R2 K4 ["selectedCategory"]
     1158 JUMPIFNOT                        R45 ; [+5]
     1159 GETTABLEKS                       R44 R2 K4 ["selectedCategory"]
     1161 GETTABLEKS                       R44 R44 K5 ["module"]
     1163 JUMP                             ; [+1]
     1164 LOADNIL                          R44
     1165 SETTABLEKS                       R44 R43 K233 ["query"]
     1167 GETTABLEKS                       R44 R2 K4 ["selectedCategory"]
     1169 SETTABLEKS                       R44 R43 K234 ["queryInfo"]
     1171 GETTABLEKS                       R44 R2 K235 ["selectedIdsHash"]
     1173 SETTABLEKS                       R44 R43 K235 ["selectedIdsHash"]
     1175 GETTABLEKS                       R44 R0 K20 ["localization"]
     1177 SETTABLEKS                       R44 R43 K20 ["localization"]
     1179 CALL                             R41 2 1
     1180 SETTABLEKS                       R41 R40 K227 ["Summary"]
     1182 GETUPVAL                         R41 5
     1183 GETTABLEKS                       R41 R41 K26 ["createElement"]
     1185 LOADK                            R42 K70 ["Frame"]
     1186 DUPTABLE                         R43 K237 [{["Size"], ["LayoutOrder"] = 2, ["BackgroundTransparency"] = 1, ["ClipsDescendants"]}]
     1187 GETIMPORT                        R44 K103 [UDim2.new]
     1189 LOADN                            R45 1
     1190 LOADN                            R46 0
     1191 LOADN                            R47 1
     1192 LOADN                            R48 -58
     1193 CALL                             R44 4 1
     1194 SETTABLEKS                       R44 R43 K42 ["Size"]
     1196 GETUPVAL                         R44 12
     1197 SETTABLEKS                       R44 R43 K224 ["ClipsDescendants"]
     1199 DUPTABLE                         R44 K240 [{"UISizeConstraint", "List"}]
     1200 GETUPVAL                         R46 12
     1201 JUMPIFNOT                        R46 ; [+14]
     1202 GETUPVAL                         R45 5
     1203 GETTABLEKS                       R45 R45 K26 ["createElement"]
     1205 LOADK                            R46 K238 ["UISizeConstraint"]
     1206 DUPTABLE                         R47 K241 [{"MinSize"}]
     1207 GETIMPORT                        R48 K41 [Vector2.new]
     1209 LOADN                            R49 0
     1210 LOADN                            R50 100
     1211 CALL                             R48 2 1
     1212 SETTABLEKS                       R48 R47 K43 ["MinSize"]
     1214 CALL                             R45 2 1
     1215 JUMPIF                           R45 ; [+1]
     1216 LOADNIL                          R45
     1217 SETTABLEKS                       R45 R44 K238 ["UISizeConstraint"]
     1219 GETUPVAL                         R45 5
     1220 GETTABLEKS                       R45 R45 K26 ["createElement"]
     1222 GETUPVAL                         R46 22
     1223 DUPTABLE                         R47 K251 [{"ref", "windowHeight", "rootNodeObservable", "scrollHeightObservable", "scrollRef", "onAbsoluteSizeChange", "onCanvasPositionChange", "ZIndex", "onNodeClicked", "onNodeRightClicked", "query", "queryInfo"}]
     1224 GETTABLEKS                       R48 R0 K252 ["virtualizedListRef"]
     1226 SETTABLEKS                       R48 R47 K211 ["ref"]
     1228 GETTABLEKS                       R48 R2 K242 ["windowHeight"]
     1230 SETTABLEKS                       R48 R47 K242 ["windowHeight"]
     1232 GETTABLEKS                       R49 R2 K4 ["selectedCategory"]
     1234 JUMPIFNOT                        R49 ; [+8]
     1235 GETTABLEKS                       R48 R2 K4 ["selectedCategory"]
     1237 GETTABLEKS                       R48 R48 K5 ["module"]
     1239 GETTABLEKS                       R48 R48 K253 ["getNodesObservable"]
     1241 CALL                             R48 0 1
     1242 JUMP                             ; [+1]
     1243 LOADNIL                          R48
     1244 SETTABLEKS                       R48 R47 K243 ["rootNodeObservable"]
     1246 GETTABLEKS                       R48 R0 K244 ["scrollHeightObservable"]
     1248 SETTABLEKS                       R48 R47 K244 ["scrollHeightObservable"]
     1250 GETTABLEKS                       R48 R0 K245 ["scrollRef"]
     1252 SETTABLEKS                       R48 R47 K245 ["scrollRef"]
     1254 GETTABLEKS                       R48 R0 K246 ["onAbsoluteSizeChange"]
     1256 SETTABLEKS                       R48 R47 K246 ["onAbsoluteSizeChange"]
     1258 GETTABLEKS                       R48 R0 K247 ["onCanvasPositionChange"]
     1260 SETTABLEKS                       R48 R47 K247 ["onCanvasPositionChange"]
     1262 GETTABLEKS                       R48 R1 K248 ["ZIndex"]
     1264 SETTABLEKS                       R48 R47 K248 ["ZIndex"]
     1266 GETTABLEKS                       R48 R0 K249 ["onNodeClicked"]
     1268 SETTABLEKS                       R48 R47 K249 ["onNodeClicked"]
     1270 GETTABLEKS                       R48 R0 K254 ["onListNodeRightClicked"]
     1272 SETTABLEKS                       R48 R47 K250 ["onNodeRightClicked"]
     1274 GETTABLEKS                       R49 R2 K4 ["selectedCategory"]
     1276 JUMPIFNOT                        R49 ; [+5]
     1277 GETTABLEKS                       R48 R2 K4 ["selectedCategory"]
     1279 GETTABLEKS                       R48 R48 K5 ["module"]
     1281 JUMP                             ; [+1]
     1282 LOADNIL                          R48
     1283 SETTABLEKS                       R48 R47 K233 ["query"]
     1285 GETTABLEKS                       R48 R2 K4 ["selectedCategory"]
     1287 SETTABLEKS                       R48 R47 K234 ["queryInfo"]
     1289 CALL                             R45 2 1
     1290 SETTABLEKS                       R45 R44 K239 ["List"]
     1292 CALL                             R41 3 1
     1293 SETTABLEKS                       R41 R40 K228 ["ListWrapper"]
     1295 GETUPVAL                         R41 5
     1296 GETTABLEKS                       R41 R41 K26 ["createElement"]
     1298 LOADK                            R42 K70 ["Frame"]
     1299 DUPTABLE                         R43 K255 [{["Size"], ["LayoutOrder"] = 3, ["BackgroundTransparency"] = 1}]
     1300 GETIMPORT                        R44 K103 [UDim2.new]
     1302 LOADN                            R45 1
     1303 LOADN                            R46 0
     1304 LOADN                            R47 0
     1305 LOADN                            R48 24
     1306 CALL                             R44 4 1
     1307 SETTABLEKS                       R44 R43 K42 ["Size"]
     1309 NEWTABLE                         R45 0 0
     1311 GETUPVAL                         R46 12
     1312 JUMPIFNOT                        R46 ; [+26]
     1313 JUMPIFNOT                        R5 ; [+18]
     1314 GETTABLEKS                       R46 R5 K256 ["getWarnings"]
     1316 JUMPIFNOT                        R46 ; [+15]
     1317 GETTABLEKS                       R46 R5 K256 ["getWarnings"]
     1319 GETTABLEKS                       R47 R0 K20 ["localization"]
     1321 CALL                             R46 1 3
     1322 FORGPREP                         R46
     1323 FASTCALL2                        TABLE_INSERT R45 R50 ; [+5]
     1325 MOVE                             R52 R45
     1326 MOVE                             R53 R50
     1327 GETIMPORT                        R51 K11 [table.insert]
     1329 CALL                             R51 2 0
     1330 FORGLOOP                         R46 2 ; [-8]
     1332 LENGTH                           R46 R45
     1333 JUMPIFNOTEQKN                    R46 K122 [0] ; [+36]
     1335 NEWTABLE                         R44 0 0
     1337 JUMP                             ; [+254]
     1338 JUMP                             ; [+31]
     1339 MOVE                             R47 R45
     1340 GETTABLEKS                       R48 R0 K20 ["localization"]
     1342 LOADK                            R50 K257 ["Messages"]
     1343 LOADK                            R51 K258 ["LocalMachineValuesWarning"]
     1344 NAMECALL                         R48 R48 K31 ["getText"]
     1346 CALL                             R48 3 -1
     1347 FASTCALL                         TABLE_INSERT ; [+2]
     1348 GETIMPORT                        R46 K11 [table.insert]
     1350 CALL                             R46 -1 0
     1351 JUMPIFNOT                        R5 ; [+18]
     1352 GETTABLEKS                       R46 R5 K256 ["getWarnings"]
     1354 JUMPIFNOT                        R46 ; [+15]
     1355 GETTABLEKS                       R46 R5 K256 ["getWarnings"]
     1357 GETTABLEKS                       R47 R0 K20 ["localization"]
     1359 CALL                             R46 1 3
     1360 FORGPREP                         R46
     1361 FASTCALL2                        TABLE_INSERT R45 R50 ; [+5]
     1363 MOVE                             R52 R45
     1364 MOVE                             R53 R50
     1365 GETIMPORT                        R51 K11 [table.insert]
     1367 CALL                             R51 2 0
     1368 FORGLOOP                         R46 2 ; [-8]
     1370 GETTABLEKS                       R49 R2 K259 ["warningIndex"]
     1372 SUBK                             R48 R49 K76 [1]
     1373 LENGTH                           R49 R45
     1374 MOD                              R47 R48 R49
     1375 ADDK                             R46 R47 K76 [1]
     1376 GETTABLE                         R48 R45 R46
     1377 ORK                              R47 R48 K128 [""]
     1378 GETUPVAL                         R48 12
     1379 JUMPIFNOT                        R48 ; [+111]
     1380 DUPTABLE                         R44 K262 [{"UIPadding", "Layout", "InfoIcon", "WarningText"}]
     1381 GETUPVAL                         R48 5
     1382 GETTABLEKS                       R48 R48 K26 ["createElement"]
     1384 LOADK                            R49 K106 ["UIPadding"]
     1385 DUPTABLE                         R50 K189 [{"PaddingLeft", "PaddingRight"}]
     1386 GETIMPORT                        R51 K94 [UDim.new]
     1388 LOADN                            R52 0
     1389 LOADN                            R53 8
     1390 CALL                             R51 2 1
     1391 SETTABLEKS                       R51 R50 K112 ["PaddingLeft"]
     1393 GETIMPORT                        R51 K94 [UDim.new]
     1395 LOADN                            R52 0
     1396 LOADN                            R53 8
     1397 CALL                             R51 2 1
     1398 SETTABLEKS                       R51 R50 K113 ["PaddingRight"]
     1400 CALL                             R48 2 1
     1401 SETTABLEKS                       R48 R44 K106 ["UIPadding"]
     1403 GETUPVAL                         R48 5
     1404 GETTABLEKS                       R48 R48 K26 ["createElement"]
     1406 LOADK                            R49 K86 ["UIListLayout"]
     1407 DUPTABLE                         R50 K263 [{"FillDirection", "HorizontalAlignment", "VerticalAlignment", "Padding"}]
     1408 GETIMPORT                        R51 K119 [Enum.FillDirection.Horizontal]
     1410 SETTABLEKS                       R51 R50 K88 ["FillDirection"]
     1412 GETIMPORT                        R51 K98 [Enum.HorizontalAlignment.Left]
     1414 SETTABLEKS                       R51 R50 K89 ["HorizontalAlignment"]
     1416 GETIMPORT                        R51 K121 [Enum.VerticalAlignment.Center]
     1418 SETTABLEKS                       R51 R50 K90 ["VerticalAlignment"]
     1420 GETIMPORT                        R51 K94 [UDim.new]
     1422 LOADN                            R52 0
     1423 LOADN                            R53 4
     1424 CALL                             R51 2 1
     1425 SETTABLEKS                       R51 R50 K87 ["Padding"]
     1427 CALL                             R48 2 1
     1428 SETTABLEKS                       R48 R44 K81 ["Layout"]
     1430 GETUPVAL                         R48 5
     1431 GETTABLEKS                       R48 R48 K26 ["createElement"]
     1433 GETUPVAL                         R49 23
     1434 DUPTABLE                         R50 K266 [{["name"] = "circle-i", ["size"]}]
     1435 GETUPVAL                         R51 11
     1436 GETTABLEKS                       R51 R51 K135 ["Enums"]
     1438 GETTABLEKS                       R51 R51 K267 ["IconSize"]
     1440 GETTABLEKS                       R51 R51 K179 ["Small"]
     1442 SETTABLEKS                       R51 R50 K130 ["size"]
     1444 CALL                             R48 2 1
     1445 SETTABLEKS                       R48 R44 K260 ["InfoIcon"]
     1447 GETUPVAL                         R48 5
     1448 GETTABLEKS                       R48 R48 K26 ["createElement"]
     1450 LOADK                            R49 K268 ["TextLabel"]
     1451 NEWTABLE                         R50 8 0
     1453 GETIMPORT                        R51 K103 [UDim2.new]
     1455 LOADN                            R52 1
     1456 LOADN                            R53 -24
     1457 LOADN                            R54 1
     1458 LOADN                            R55 0
     1459 CALL                             R51 4 1
     1460 SETTABLEKS                       R51 R50 K42 ["Size"]
     1462 LOADN                            R51 2
     1463 SETTABLEKS                       R51 R50 K101 ["LayoutOrder"]
     1465 LOADN                            R51 1
     1466 SETTABLEKS                       R51 R50 K75 ["BackgroundTransparency"]
     1468 SETTABLEKS                       R47 R50 K269 ["Text"]
     1470 GETIMPORT                        R51 K271 [Enum.TextXAlignment.Left]
     1472 SETTABLEKS                       R51 R50 K270 ["TextXAlignment"]
     1474 GETIMPORT                        R51 K273 [Enum.TextYAlignment.Center]
     1476 SETTABLEKS                       R51 R50 K272 ["TextYAlignment"]
     1478 GETIMPORT                        R51 K276 [Enum.TextTruncate.AtEnd]
     1480 SETTABLEKS                       R51 R50 K274 ["TextTruncate"]
     1482 GETUPVAL                         R51 5
     1483 GETTABLEKS                       R51 R51 K71 ["Tag"]
     1485 LOADK                            R52 K277 ["SceneAnalysis-StandardText"]
     1486 SETTABLE                         R52 R50 R51
     1487 CALL                             R48 2 1
     1488 SETTABLEKS                       R48 R44 K261 ["WarningText"]
     1490 JUMP                             ; [+101]
     1491 DUPTABLE                         R44 K262 [{"UIPadding", "Layout", "InfoIcon", "WarningText"}]
     1492 GETUPVAL                         R48 5
     1493 GETTABLEKS                       R48 R48 K26 ["createElement"]
     1495 LOADK                            R49 K106 ["UIPadding"]
     1496 DUPTABLE                         R50 K231 [{"PaddingLeft"}]
     1497 GETIMPORT                        R51 K94 [UDim.new]
     1499 LOADN                            R52 0
     1500 LOADN                            R53 8
     1501 CALL                             R51 2 1
     1502 SETTABLEKS                       R51 R50 K112 ["PaddingLeft"]
     1504 CALL                             R48 2 1
     1505 SETTABLEKS                       R48 R44 K106 ["UIPadding"]
     1507 GETUPVAL                         R48 5
     1508 GETTABLEKS                       R48 R48 K26 ["createElement"]
     1510 LOADK                            R49 K86 ["UIListLayout"]
     1511 DUPTABLE                         R50 K263 [{"FillDirection", "HorizontalAlignment", "VerticalAlignment", "Padding"}]
     1512 GETIMPORT                        R51 K119 [Enum.FillDirection.Horizontal]
     1514 SETTABLEKS                       R51 R50 K88 ["FillDirection"]
     1516 GETIMPORT                        R51 K278 [Enum.HorizontalAlignment.Center]
     1518 SETTABLEKS                       R51 R50 K89 ["HorizontalAlignment"]
     1520 GETIMPORT                        R51 K121 [Enum.VerticalAlignment.Center]
     1522 SETTABLEKS                       R51 R50 K90 ["VerticalAlignment"]
     1524 GETIMPORT                        R51 K94 [UDim.new]
     1526 LOADN                            R52 0
     1527 LOADN                            R53 4
     1528 CALL                             R51 2 1
     1529 SETTABLEKS                       R51 R50 K87 ["Padding"]
     1531 CALL                             R48 2 1
     1532 SETTABLEKS                       R48 R44 K81 ["Layout"]
     1534 GETUPVAL                         R48 5
     1535 GETTABLEKS                       R48 R48 K26 ["createElement"]
     1537 GETUPVAL                         R49 23
     1538 DUPTABLE                         R50 K266 [{["name"] = "circle-i", ["size"]}]
     1539 GETUPVAL                         R51 11
     1540 GETTABLEKS                       R51 R51 K135 ["Enums"]
     1542 GETTABLEKS                       R51 R51 K267 ["IconSize"]
     1544 GETTABLEKS                       R51 R51 K179 ["Small"]
     1546 SETTABLEKS                       R51 R50 K130 ["size"]
     1548 CALL                             R48 2 1
     1549 SETTABLEKS                       R48 R44 K260 ["InfoIcon"]
     1551 GETUPVAL                         R48 5
     1552 GETTABLEKS                       R48 R48 K26 ["createElement"]
     1554 LOADK                            R49 K268 ["TextLabel"]
     1555 NEWTABLE                         R50 8 0
     1557 GETIMPORT                        R51 K164 [Enum.AutomaticSize.X]
     1559 SETTABLEKS                       R51 R50 K160 ["AutomaticSize"]
     1561 GETIMPORT                        R51 K80 [UDim2.fromScale]
     1563 LOADN                            R52 0
     1564 LOADN                            R53 1
     1565 CALL                             R51 2 1
     1566 SETTABLEKS                       R51 R50 K42 ["Size"]
     1568 LOADN                            R51 2
     1569 SETTABLEKS                       R51 R50 K101 ["LayoutOrder"]
     1571 LOADN                            R51 1
     1572 SETTABLEKS                       R51 R50 K75 ["BackgroundTransparency"]
     1574 SETTABLEKS                       R47 R50 K269 ["Text"]
     1576 GETIMPORT                        R51 K271 [Enum.TextXAlignment.Left]
     1578 SETTABLEKS                       R51 R50 K270 ["TextXAlignment"]
     1580 GETIMPORT                        R51 K273 [Enum.TextYAlignment.Center]
     1582 SETTABLEKS                       R51 R50 K272 ["TextYAlignment"]
     1584 GETUPVAL                         R51 5
     1585 GETTABLEKS                       R51 R51 K71 ["Tag"]
     1587 LOADK                            R52 K279 ["SceneAnalysis-SmallText"]
     1588 SETTABLE                         R52 R50 R51
     1589 CALL                             R48 2 1
     1590 SETTABLEKS                       R48 R44 K261 ["WarningText"]
     1592 CALL                             R41 3 1
     1593 SETTABLEKS                       R41 R40 K229 ["WarningBar"]
     1595 CALL                             R37 3 1
     1596 SETLIST                          R35 R36 2 [1]
     1598 CALL                             R32 3 1
     1599 SETTABLEKS                       R32 R31 K84 ["SplitPane"]
     1601 CALL                             R28 3 1
     1602 SETTABLEKS                       R28 R27 K73 ["ContentArea"]
     1604 CALL                             R24 3 1
     1605 SETTABLEKS                       R24 R23 K66 ["Wrapper"]
     1607 GETUPVAL                         R25 12
     1608 JUMPIFNOT                        R25 ; [+2]
     1609 LOADNIL                          R24
     1610 JUMP                             ; [+10]
     1611 GETUPVAL                         R24 5
     1612 GETTABLEKS                       R24 R24 K26 ["createElement"]
     1614 LOADK                            R25 K67 ["StyleLink"]
     1615 DUPTABLE                         R26 K281 [{"StyleSheet"}]
     1616 GETTABLEKS                       R27 R0 K23 ["design"]
     1618 SETTABLEKS                       R27 R26 K280 ["StyleSheet"]
     1620 CALL                             R24 2 1
     1621 SETTABLEKS                       R24 R23 K67 ["StyleLink"]
     1623 GETUPVAL                         R24 5
     1624 GETTABLEKS                       R24 R24 K26 ["createElement"]
     1626 GETUPVAL                         R25 24
     1627 CALL                             R24 1 1
     1628 SETTABLEKS                       R24 R23 K68 ["WidgetRegister"]
     1630 CALL                             R20 3 1
     1631 SETTABLEKS                       R20 R19 K62 ["ContextStack"]
     1633 CALL                             R16 3 1
     1634 SETTABLEKS                       R16 R15 K57 ["Foundations"]
     1636 CALL                             R12 3 1
     1637 SETTABLEKS                       R12 R11 K24 ["MainWidget"]
     1639 CALL                             R9 2 -1
     1640 RETURN                           R9 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["SceneAnalysis"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["React"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["ReactUtils"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K6 ["Packages"]
       25 GETTABLEKS                       R4 R4 K9 ["Framework"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K5 [require]
       30 GETTABLEKS                       R5 R0 K6 ["Packages"]
       32 GETTABLEKS                       R5 R5 K10 ["StudioFoundation"]
       34 CALL                             R4 1 1
       35 GETTABLEKS                       R5 R4 K11 ["Components"]
       37 GETTABLEKS                       R5 R5 K12 ["FoundationProviderAdapter"]
       39 GETTABLEKS                       R6 R4 K13 ["Util"]
       41 GETTABLEKS                       R6 R6 K14 ["StudioUri"]
       43 GETIMPORT                        R7 K5 [require]
       45 GETTABLEKS                       R8 R0 K15 ["Bin"]
       47 GETTABLEKS                       R8 R8 K16 ["Common"]
       49 GETTABLEKS                       R8 R8 K17 ["defineLuaFlags"]
       51 CALL                             R7 1 1
       52 GETTABLEKS                       R8 R7 K18 ["getFFlagSceneAnalysisRenderAttribution"]
       54 CALL                             R8 0 1
       55 GETTABLEKS                       R9 R7 K19 ["getFFlagSceneAnalysisCollisionGeometryMemoryEnabled"]
       57 CALL                             R9 0 1
       58 GETTABLEKS                       R10 R7 K20 ["getFFlagSceneAnalysisBugfixesMay2026"]
       60 CALL                             R10 0 1
       61 GETTABLEKS                       R11 R7 K21 ["getFFlagSceneAnalysisMdiDataModelPicker"]
       63 CALL                             R11 0 1
       64 GETIMPORT                        R12 K5 [require]
       66 GETTABLEKS                       R13 R0 K6 ["Packages"]
       68 GETTABLEKS                       R13 R13 K22 ["Foundation"]
       70 CALL                             R12 1 1
       71 GETTABLEKS                       R13 R12 K23 ["Dropdown"]
       73 GETTABLEKS                       R14 R12 K24 ["Toggle"]
       75 GETTABLEKS                       R15 R12 K25 ["TextInput"]
       77 GETTABLEKS                       R16 R12 K26 ["Icon"]
       79 GETTABLEKS                       R17 R12 K27 ["IconButton"]
       81 GETTABLEKS                       R18 R12 K28 ["Enums"]
       83 GETTABLEKS                       R18 R18 K29 ["InputSize"]
       85 GETTABLEKS                       R19 R3 K30 ["UI"]
       87 GETTABLEKS                       R19 R19 K31 ["DockWidget"]
       89 GETTABLEKS                       R20 R3 K32 ["ContextServices"]
       91 GETTABLEKS                       R21 R20 K33 ["Plugin"]
       93 GETTABLEKS                       R22 R20 K34 ["Mouse"]
       95 GETTABLEKS                       R23 R20 K35 ["Design"]
       97 GETTABLEKS                       R24 R3 K36 ["Style"]
       99 GETTABLEKS                       R24 R24 K37 ["Themes"]
      101 GETTABLEKS                       R24 R24 K38 ["StudioTheme"]
      103 GETTABLEKS                       R25 R3 K39 ["Styling"]
      105 GETTABLEKS                       R25 R25 K40 ["registerPluginStyles"]
      107 GETTABLEKS                       R26 R0 K41 ["Src"]
      109 GETTABLEKS                       R26 R26 K42 ["Resources"]
      111 GETTABLEKS                       R26 R26 K43 ["Localization"]
      113 GETTABLEKS                       R26 R26 K44 ["SourceStrings"]
      115 GETTABLEKS                       R27 R0 K41 ["Src"]
      117 GETTABLEKS                       R27 R27 K42 ["Resources"]
      119 GETTABLEKS                       R27 R27 K43 ["Localization"]
      121 GETTABLEKS                       R27 R27 K45 ["LocalizedStrings"]
      123 GETTABLEKS                       R28 R0 K41 ["Src"]
      125 GETTABLEKS                       R28 R28 K11 ["Components"]
      127 GETIMPORT                        R29 K5 [require]
      129 GETTABLEKS                       R30 R28 K46 ["Treemap"]
      131 CALL                             R29 1 1
      132 GETIMPORT                        R30 K5 [require]
      134 GETTABLEKS                       R31 R28 K47 ["ControlledSplitPane"]
      136 CALL                             R30 1 1
      137 GETIMPORT                        R31 K5 [require]
      139 GETTABLEKS                       R32 R28 K48 ["VirtualizedList"]
      141 CALL                             R31 1 1
      142 GETIMPORT                        R32 K5 [require]
      144 GETTABLEKS                       R33 R28 K49 ["SummaryPane"]
      146 CALL                             R32 1 1
      147 GETIMPORT                        R33 K5 [require]
      149 GETTABLEKS                       R34 R0 K41 ["Src"]
      151 GETTABLEKS                       R34 R34 K13 ["Util"]
      153 GETTABLEKS                       R34 R34 K50 ["Observable"]
      155 CALL                             R33 1 1
      156 GETIMPORT                        R34 K5 [require]
      158 GETTABLEKS                       R35 R28 K51 ["WidgetRegister"]
      160 CALL                             R34 1 1
      161 GETIMPORT                        R35 K5 [require]
      163 GETTABLEKS                       R36 R0 K41 ["Src"]
      165 GETTABLEKS                       R36 R36 K52 ["Providers"]
      167 GETTABLEKS                       R36 R36 K53 ["MouseContextProvider"]
      169 CALL                             R35 1 1
      170 GETIMPORT                        R36 K5 [require]
      172 GETTABLEKS                       R37 R0 K41 ["Src"]
      174 GETTABLEKS                       R37 R37 K42 ["Resources"]
      176 GETTABLEKS                       R37 R37 K54 ["ColorRamps"]
      178 CALL                             R36 1 1
      179 GETIMPORT                        R37 K5 [require]
      181 GETTABLEKS                       R38 R0 K6 ["Packages"]
      183 GETTABLEKS                       R38 R38 K55 ["Dash"]
      185 CALL                             R37 1 1
      186 GETIMPORT                        R38 K5 [require]
      188 GETTABLEKS                       R39 R0 K41 ["Src"]
      190 GETTABLEKS                       R39 R39 K11 ["Components"]
      192 GETTABLEKS                       R39 R39 K46 ["Treemap"]
      194 GETTABLEKS                       R39 R39 K56 ["TreemapMockData"]
      196 CALL                             R38 1 1
      197 GETIMPORT                        R39 K5 [require]
      199 GETTABLEKS                       R40 R0 K41 ["Src"]
      201 GETTABLEKS                       R40 R40 K11 ["Components"]
      203 GETTABLEKS                       R40 R40 K46 ["Treemap"]
      205 GETTABLEKS                       R40 R40 K57 ["TreemapTypes"]
      207 CALL                             R39 1 1
      208 DUPCLOSURE                       R40 K58 [PROTO_1]
      209 GETTABLEKS                       R41 R1 K59 ["PureComponent"]
      211 LOADK                            R43 K60 ["MainPlugin"]
      212 NAMECALL                         R41 R41 K61 ["extend"]
      214 CALL                             R41 2 1
      215 GETTABLEKS                       R42 R6 K62 ["fromAction"]
      217 LOADK                            R43 K2 ["SceneAnalysis"]
      218 LOADK                            R44 K24 ["Toggle"]
      219 CALL                             R42 2 1
      220 GETIMPORT                        R43 K5 [require]
      222 GETTABLEKS                       R44 R0 K41 ["Src"]
      224 GETTABLEKS                       R44 R44 K13 ["Util"]
      226 GETTABLEKS                       R44 R44 K63 ["AssetDMBridge"]
      228 CALL                             R43 1 1
      229 GETIMPORT                        R44 K5 [require]
      231 GETTABLEKS                       R45 R0 K41 ["Src"]
      233 GETTABLEKS                       R45 R45 K13 ["Util"]
      235 GETTABLEKS                       R45 R45 K64 ["SelectionManager"]
      237 CALL                             R44 1 1
      238 GETIMPORT                        R45 K5 [require]
      240 GETTABLEKS                       R46 R0 K41 ["Src"]
      242 GETTABLEKS                       R46 R46 K13 ["Util"]
      244 GETTABLEKS                       R46 R46 K65 ["dataModelTypeLabel"]
      246 CALL                             R45 1 1
      247 GETIMPORT                        R46 K5 [require]
      249 GETTABLEKS                       R47 R0 K41 ["Src"]
      251 GETTABLEKS                       R47 R47 K66 ["Queries"]
      253 GETTABLEKS                       R47 R47 K67 ["UnparentedInstancesView"]
      255 GETTABLEKS                       R47 R47 K68 ["FetchUnparentedInstances"]
      257 CALL                             R46 1 1
      258 GETIMPORT                        R47 K5 [require]
      260 GETTABLEKS                       R48 R0 K41 ["Src"]
      262 GETTABLEKS                       R48 R48 K66 ["Queries"]
      264 GETTABLEKS                       R48 R48 K69 ["ScriptMemoryView"]
      266 GETTABLEKS                       R48 R48 K70 ["FetchAllScriptMemory"]
      268 CALL                             R47 1 1
      269 GETIMPORT                        R48 K5 [require]
      271 GETTABLEKS                       R49 R0 K41 ["Src"]
      273 GETTABLEKS                       R49 R49 K66 ["Queries"]
      275 GETTABLEKS                       R49 R49 K71 ["SceneTrianglesView"]
      277 GETTABLEKS                       R49 R49 K72 ["FetchSceneTriangles"]
      279 CALL                             R48 1 1
      280 GETIMPORT                        R49 K5 [require]
      282 GETTABLEKS                       R50 R0 K41 ["Src"]
      284 GETTABLEKS                       R50 R50 K66 ["Queries"]
      286 GETTABLEKS                       R50 R50 K73 ["SceneGeometryView"]
      288 GETTABLEKS                       R50 R50 K74 ["FetchSceneGeometry"]
      290 CALL                             R49 1 1
      291 GETIMPORT                        R50 K5 [require]
      293 GETTABLEKS                       R51 R0 K41 ["Src"]
      295 GETTABLEKS                       R51 R51 K66 ["Queries"]
      297 GETTABLEKS                       R51 R51 K75 ["InstanceCompositionView"]
      299 GETTABLEKS                       R51 R51 K76 ["FetchInstanceComposition"]
      301 CALL                             R50 1 1
      302 GETIMPORT                        R51 K5 [require]
      304 GETTABLEKS                       R52 R0 K41 ["Src"]
      306 GETTABLEKS                       R52 R52 K66 ["Queries"]
      308 GETTABLEKS                       R52 R52 K77 ["AnimationMemoryView"]
      310 GETTABLEKS                       R52 R52 K78 ["FetchAnimationMemory"]
      312 CALL                             R51 1 1
      313 GETIMPORT                        R52 K5 [require]
      315 GETTABLEKS                       R53 R0 K41 ["Src"]
      317 GETTABLEKS                       R53 R53 K66 ["Queries"]
      319 GETTABLEKS                       R53 R53 K79 ["AudioMemoryView"]
      321 GETTABLEKS                       R53 R53 K80 ["FetchAudioMemory"]
      323 CALL                             R52 1 1
      324 GETIMPORT                        R53 K5 [require]
      326 GETTABLEKS                       R54 R0 K41 ["Src"]
      328 GETTABLEKS                       R54 R54 K66 ["Queries"]
      330 GETTABLEKS                       R54 R54 K81 ["CollisionGeometryMemoryView"]
      332 GETTABLEKS                       R54 R54 K82 ["FetchCollisionGeometryMemory"]
      334 CALL                             R53 1 1
      335 GETIMPORT                        R54 K5 [require]
      337 GETTABLEKS                       R55 R0 K41 ["Src"]
      339 GETTABLEKS                       R55 R55 K11 ["Components"]
      341 GETTABLEKS                       R55 R55 K46 ["Treemap"]
      343 GETTABLEKS                       R55 R55 K83 ["TreemapContext"]
      345 CALL                             R54 1 1
      346 DUPCLOSURE                       R55 K84 [PROTO_23]
      347 CAPTURE                          VAL R42
      348 CAPTURE                          VAL R10
      349 CAPTURE                          VAL R20
      350 CAPTURE                          VAL R26
      351 CAPTURE                          VAL R27
      352 CAPTURE                          VAL R1
      353 CAPTURE                          VAL R33
      354 CAPTURE                          VAL R44
      355 CAPTURE                          VAL R37
      356 CAPTURE                          VAL R43
      357 CAPTURE                          VAL R3
      358 CAPTURE                          VAL R54
      359 CAPTURE                          VAL R24
      360 CAPTURE                          VAL R4
      361 CAPTURE                          VAL R25
      362 CAPTURE                          VAL R46
      363 CAPTURE                          VAL R36
      364 CAPTURE                          VAL R47
      365 CAPTURE                          VAL R48
      366 CAPTURE                          VAL R50
      367 CAPTURE                          VAL R52
      368 CAPTURE                          VAL R51
      369 CAPTURE                          VAL R9
      370 CAPTURE                          VAL R53
      371 CAPTURE                          VAL R8
      372 CAPTURE                          VAL R49
      373 CAPTURE                          VAL R11
      374 SETTABLEKS                       R55 R41 K85 ["init"]
      376 DUPCLOSURE                       R55 K86 [PROTO_25]
      377 CAPTURE                          VAL R45
      378 SETTABLEKS                       R55 R41 K87 ["resolveCurrentDataModelName"]
      380 DUPCLOSURE                       R55 K88 [PROTO_26]
      381 CAPTURE                          VAL R45
      382 SETTABLEKS                       R55 R41 K89 ["dataModelLabel"]
      384 DUPCLOSURE                       R55 K90 [PROTO_27]
      385 SETTABLEKS                       R55 R41 K91 ["buildDataModelItems"]
      387 DUPCLOSURE                       R55 K92 [PROTO_28]
      388 CAPTURE                          VAL R43
      389 SETTABLEKS                       R55 R41 K93 ["switchTargetDataModel"]
      391 DUPCLOSURE                       R55 K94 [PROTO_32]
      392 CAPTURE                          VAL R43
      393 SETTABLEKS                       R55 R41 K95 ["setupDataModelPicker"]
      395 DUPCLOSURE                       R55 K96 [PROTO_33]
      396 SETTABLEKS                       R55 R41 K97 ["recoverIfTargetGone"]
      398 DUPCLOSURE                       R55 K98 [PROTO_36]
      399 SETTABLEKS                       R55 R41 K99 ["rebindFocusFollowing"]
      401 DUPCLOSURE                       R55 K100 [PROTO_38]
      402 SETTABLEKS                       R55 R41 K101 ["rebindFocusedSession"]
      404 DUPCLOSURE                       R55 K102 [PROTO_39]
      405 SETTABLEKS                       R55 R41 K103 ["unhookHeartbeat"]
      407 DUPCLOSURE                       R55 K104 [PROTO_45]
      408 CAPTURE                          VAL R10
      409 SETTABLEKS                       R55 R41 K105 ["hookHeartbeat"]
      411 DUPCLOSURE                       R55 K106 [PROTO_46]
      412 CAPTURE                          VAL R10
      413 SETTABLEKS                       R55 R41 K107 ["willUnmount"]
      415 DUPCLOSURE                       R55 K108 [PROTO_58]
      416 CAPTURE                          VAL R11
      417 CAPTURE                          VAL R20
      418 CAPTURE                          VAL R21
      419 CAPTURE                          VAL R22
      420 CAPTURE                          VAL R23
      421 CAPTURE                          VAL R1
      422 CAPTURE                          VAL R19
      423 CAPTURE                          VAL R5
      424 CAPTURE                          VAL R2
      425 CAPTURE                          VAL R35
      426 CAPTURE                          VAL R13
      427 CAPTURE                          VAL R12
      428 CAPTURE                          VAL R10
      429 CAPTURE                          VAL R15
      430 CAPTURE                          VAL R17
      431 CAPTURE                          VAL R14
      432 CAPTURE                          VAL R18
      433 CAPTURE                          VAL R30
      434 CAPTURE                          VAL R29
      435 CAPTURE                          VAL R38
      436 CAPTURE                          VAL R36
      437 CAPTURE                          VAL R32
      438 CAPTURE                          VAL R31
      439 CAPTURE                          VAL R16
      440 CAPTURE                          VAL R34
      441 SETTABLEKS                       R55 R41 K109 ["render"]
      443 RETURN                           R41 1
