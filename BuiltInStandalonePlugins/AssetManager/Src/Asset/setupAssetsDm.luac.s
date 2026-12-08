PROTO_0:
        0 GETUPVAL                         R0 0
        1 LOADK                            R2 K0 ["GameId"]
        2 GETIMPORT                        R3 K2 [game]
        4 GETTABLEKS                       R3 R3 K0 ["GameId"]
        6 NAMECALL                         R0 R0 K3 ["SetItem"]
        8 CALL                             R0 3 0
        9 RETURN                           R0 0

PROTO_1:
        0 GETIMPORT                        R2 K2 [task.spawn]
        2 GETUPVAL                         R3 0
        3 GETUPVAL                         R4 1
        4 MOVE                             R5 R0
        5 MOVE                             R6 R1
        6 CALL                             R2 4 0
        7 RETURN                           R0 0

PROTO_2:
        0 GETIMPORT                        R2 K2 [task.spawn]
        2 GETUPVAL                         R3 0
        3 GETUPVAL                         R4 1
        4 MOVE                             R5 R0
        5 MOVE                             R6 R1
        6 CALL                             R2 4 0
        7 RETURN                           R0 0

PROTO_3:
        0 GETIMPORT                        R2 K2 [task.spawn]
        2 GETUPVAL                         R3 0
        3 GETUPVAL                         R4 1
        4 MOVE                             R5 R0
        5 MOVE                             R6 R1
        6 CALL                             R2 4 0
        7 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 LOADK                            R3 K0 ["AssetAccessController"]
        3 NAMECALL                         R1 R1 K1 ["GetPluginComponent"]
        5 CALL                             R1 2 1
        6 GETUPVAL                         R2 2
        7 GETUPVAL                         R3 3
        8 CALL                             R0 3 0
        9 RETURN                           R0 0

PROTO_5:
        0 NEWCLOSURE                       R1 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          UPVAL U1
        3 CAPTURE                          UPVAL U2
        4 CAPTURE                          UPVAL U3
        5 FASTPCALL                        pcall 1 ; [+2]
        6 GETIMPORT                        R0 K1 [pcall]
        8 CALL                             R0 1 0
        9 GETUPVAL                         R0 1
       10 LOADK                            R2 K2 ["OnPublishForShareFinished"]
       11 GETUPVAL                         R3 4
       12 NAMECALL                         R0 R0 K3 ["Invoke"]
       14 CALL                             R0 3 0
       15 RETURN                           R0 0

PROTO_6:
        0 GETIMPORT                        R3 K2 [task.spawn]
        2 NEWCLOSURE                       R4 P0
        3 CAPTURE                          UPVAL U0
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          VAL R1
        6 CAPTURE                          VAL R2
        7 CAPTURE                          VAL R0
        8 CALL                             R3 1 0
        9 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["new"]
        3 GETUPVAL                         R2 1
        4 CALL                             R1 1 1
        5 SETUPVAL                         R1 2
        6 GETUPVAL                         R2 3
        7 CALL                             R2 0 1
        8 JUMPIFNOT                        R2 ; [+5]
        9 GETTABLEKS                       R4 R0 K1 ["InventoryPublishStates"]
       11 NAMECALL                         R2 R1 K2 ["setInventoryPublishStates"]
       13 CALL                             R2 2 0
       14 GETTABLEKS                       R4 R0 K3 ["Ids"]
       16 GETTABLEKS                       R5 R0 K4 ["VersionNumbers"]
       18 GETTABLEKS                       R6 R0 K5 ["Types"]
       20 GETTABLEKS                       R7 R0 K6 ["Names"]
       22 GETTABLEKS                       R8 R0 K7 ["IsPackage"]
       24 GETTABLEKS                       R9 R0 K8 ["Creators"]
       26 NAMECALL                         R2 R1 K9 ["start"]
       28 CALL                             R2 7 0
       29 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOT                        R1 ; [+9]
        2 GETUPVAL                         R1 0
        3 GETUPVAL                         R3 1
        4 GETTABLEKS                       R4 R0 K0 ["ShouldCancel"]
        6 NAMECALL                         R1 R1 K1 ["stop"]
        8 CALL                             R1 3 0
        9 LOADNIL                          R1
       10 SETUPVAL                         R1 0
       11 RETURN                           R0 0

PROTO_9:
        0 GETIMPORT                        R1 K2 [task.spawn]
        2 GETUPVAL                         R2 0
        3 GETUPVAL                         R3 1
        4 MOVE                             R4 R0
        5 CALL                             R1 3 0
        6 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R0 0
        1 LOADK                            R2 K0 ["PlaceOpener"]
        2 NAMECALL                         R0 R0 K1 ["GetPluginComponent"]
        4 CALL                             R0 2 1
        5 DUPTABLE                         R3 K3 [{"PlaceLaunchInfo"}]
        6 DUPTABLE                         R4 K6 [{"PlaceId", "UniverseId"}]
        7 GETUPVAL                         R5 1
        8 SETTABLEKS                       R5 R4 K4 ["PlaceId"]
       10 GETIMPORT                        R5 K8 [game]
       12 GETTABLEKS                       R5 R5 K9 ["GameId"]
       14 SETTABLEKS                       R5 R4 K5 ["UniverseId"]
       16 SETTABLEKS                       R4 R3 K2 ["PlaceLaunchInfo"]
       18 NAMECALL                         R1 R0 K10 ["OpenPlaceAsync"]
       20 CALL                             R1 2 0
       21 RETURN                           R0 0

PROTO_11:
        0 NEWCLOSURE                       R2 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          VAL R0
        3 FASTPCALL                        pcall 1 ; [+2]
        4 GETIMPORT                        R1 K1 [pcall]
        6 CALL                             R1 1 1
        7 JUMPIF                           R1 ; [+4]
        8 GETIMPORT                        R2 K3 [warn]
       10 LOADK                            R3 K4 ["Failed to open place"]
       11 CALL                             R2 1 0
       12 RETURN                           R0 0

PROTO_12:
        0 GETUPVAL                         R2 0
        1 GETUPVAL                         R4 1
        2 GETTABLEKS                       R4 R4 K0 ["ASSET_MANAGER"]
        4 GETTABLEKS                       R4 R4 K1 ["CPC_EVENTS"]
        6 GETTABLEKS                       R4 R4 K2 ["IMPORT_ASSET_VERSION"]
        8 MOVE                             R5 R0
        9 MOVE                             R6 R1
       10 NAMECALL                         R2 R2 K3 ["Fire"]
       12 CALL                             R2 4 0
       13 RETURN                           R0 0

PROTO_13:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R3 1
        2 GETTABLEKS                       R3 R3 K0 ["ASSET_MANAGER"]
        4 GETTABLEKS                       R3 R3 K1 ["CPC_EVENTS"]
        6 GETTABLEKS                       R3 R3 K2 ["ADD_TO_PROJECT"]
        8 MOVE                             R4 R0
        9 NAMECALL                         R1 R1 K3 ["Fire"]
       11 CALL                             R1 3 0
       12 RETURN                           R0 0

PROTO_14:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["new"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["ASSET_MANAGER"]
        6 GETTABLEKS                       R2 R2 K2 ["CPC_ID"]
        8 CALL                             R1 1 1
        9 NEWTABLE                         R2 16 0
       11 LOADK                            R5 K3 ["GameId"]
       12 GETIMPORT                        R6 K5 [game]
       14 GETTABLEKS                       R6 R6 K3 ["GameId"]
       16 NAMECALL                         R3 R0 K6 ["SetItem"]
       18 CALL                             R3 3 0
       19 GETIMPORT                        R3 K5 [game]
       21 LOADK                            R5 K3 ["GameId"]
       22 NAMECALL                         R3 R3 K7 ["GetPropertyChangedSignal"]
       24 CALL                             R3 2 1
       25 NEWCLOSURE                       R5 P0
       26 CAPTURE                          VAL R0
       27 NAMECALL                         R3 R3 K8 ["Connect"]
       29 CALL                             R3 2 1
       30 SETTABLEKS                       R3 R2 K9 ["OnGameIdChangedConnection"]
       32 LOADK                            R5 K10 ["RequestInsert"]
       33 NEWCLOSURE                       R6 P1
       34 CAPTURE                          UPVAL U2
       35 CAPTURE                          VAL R0
       36 NAMECALL                         R3 R0 K11 ["OnInvoke"]
       38 CALL                             R3 3 1
       39 SETTABLEKS                       R3 R2 K12 ["RequestInsertConnection"]
       41 GETUPVAL                         R3 3
       42 CALL                             R3 0 1
       43 JUMPIFNOT                        R3 ; [+9]
       44 LOADK                            R5 K13 ["OnAddToExperience"]
       45 NEWCLOSURE                       R6 P2
       46 CAPTURE                          UPVAL U4
       47 CAPTURE                          VAL R0
       48 NAMECALL                         R3 R0 K11 ["OnInvoke"]
       50 CALL                             R3 3 1
       51 SETTABLEKS                       R3 R2 K14 ["OnAddToExperienceConnection"]
       53 GETUPVAL                         R3 5
       54 CALL                             R3 0 1
       55 JUMPIFNOT                        R3 ; [+17]
       56 GETUPVAL                         R3 6
       57 CALL                             R3 0 1
       58 JUMPIFNOT                        R3 ; [+5]
       59 GETUPVAL                         R3 7
       60 NAMECALL                         R3 R3 K15 ["IsEdit"]
       62 CALL                             R3 1 1
       63 JUMPIFNOT                        R3 ; [+9]
       64 LOADK                            R5 K16 ["OnPublishItems"]
       65 NEWCLOSURE                       R6 P3
       66 CAPTURE                          UPVAL U8
       67 CAPTURE                          VAL R0
       68 NAMECALL                         R3 R0 K11 ["OnInvoke"]
       70 CALL                             R3 3 1
       71 SETTABLEKS                       R3 R2 K17 ["OnPublishItemsConnection"]
       73 GETUPVAL                         R3 9
       74 CALL                             R3 0 1
       75 JUMPIFNOT                        R3 ; [+14]
       76 GETUPVAL                         R3 7
       77 NAMECALL                         R3 R3 K15 ["IsEdit"]
       79 CALL                             R3 1 1
       80 JUMPIFNOT                        R3 ; [+9]
       81 LOADK                            R5 K18 ["OnPublishForShare"]
       82 NEWCLOSURE                       R6 P4
       83 CAPTURE                          UPVAL U10
       84 CAPTURE                          VAL R0
       85 NAMECALL                         R3 R0 K11 ["OnInvoke"]
       87 CALL                             R3 3 1
       88 SETTABLEKS                       R3 R2 K19 ["OnPublishForShareConnection"]
       90 LOADNIL                          R3
       91 LOADK                            R6 K20 ["StartDragInsertManager"]
       92 NEWCLOSURE                       R7 P5
       93 CAPTURE                          UPVAL U11
       94 CAPTURE                          VAL R0
       95 CAPTURE                          REF R3
       96 CAPTURE                          UPVAL U12
       97 NAMECALL                         R4 R0 K11 ["OnInvoke"]
       99 CALL                             R4 3 1
      100 SETTABLEKS                       R4 R2 K21 ["DragManagerStartConnection"]
      102 LOADK                            R6 K22 ["StopDragInsertManager"]
      103 NEWCLOSURE                       R7 P6
      104 CAPTURE                          REF R3
      105 CAPTURE                          VAL R0
      106 NAMECALL                         R4 R0 K11 ["OnInvoke"]
      108 CALL                             R4 3 1
      109 SETTABLEKS                       R4 R2 K23 ["DragManagerStopConnection"]
      111 LOADK                            R6 K24 ["OnSelectItems"]
      112 NEWCLOSURE                       R7 P7
      113 CAPTURE                          UPVAL U13
      114 CAPTURE                          VAL R0
      115 NAMECALL                         R4 R0 K11 ["OnInvoke"]
      117 CALL                             R4 3 1
      118 SETTABLEKS                       R4 R2 K25 ["OnSelectItemsConnection"]
      120 LOADK                            R6 K26 ["OnOpenPlace"]
      121 NEWCLOSURE                       R7 P8
      122 CAPTURE                          VAL R0
      123 NAMECALL                         R4 R0 K11 ["OnInvoke"]
      125 CALL                             R4 3 1
      126 SETTABLEKS                       R4 R2 K27 ["OnOpenPlaceConnection"]
      128 LOADK                            R6 K28 ["ImportAssetVersion"]
      129 NEWCLOSURE                       R7 P9
      130 CAPTURE                          VAL R1
      131 CAPTURE                          UPVAL U1
      132 NAMECALL                         R4 R0 K11 ["OnInvoke"]
      134 CALL                             R4 3 1
      135 SETTABLEKS                       R4 R2 K29 ["OnImportAssetVersionConnection"]
      137 GETUPVAL                         R4 14
      138 CALL                             R4 0 1
      139 JUMPIFNOT                        R4 ; [+9]
      140 LOADK                            R6 K30 ["OnAddToProject"]
      141 NEWCLOSURE                       R7 P10
      142 CAPTURE                          VAL R1
      143 CAPTURE                          UPVAL U1
      144 NAMECALL                         R4 R0 K11 ["OnInvoke"]
      146 CALL                             R4 3 1
      147 SETTABLEKS                       R4 R2 K31 ["OnAddToProjectConnection"]
      149 CLOSEUPVALS                      R3
      150 RETURN                           R2 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssetManager"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [game]
        9 LOADK                            R3 K6 ["RunService"]
       10 NAMECALL                         R1 R1 K7 ["GetService"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K9 [require]
       15 GETTABLEKS                       R3 R0 K10 ["Packages"]
       17 GETTABLEKS                       R3 R3 K11 ["Framework"]
       19 CALL                             R2 1 1
       20 GETIMPORT                        R3 K9 [require]
       22 GETTABLEKS                       R4 R0 K10 ["Packages"]
       24 GETTABLEKS                       R4 R4 K12 ["SharedPluginConstants"]
       26 CALL                             R3 1 1
       27 GETTABLEKS                       R4 R2 K13 ["Util"]
       29 GETTABLEKS                       R4 R4 K14 ["CrossPluginCommunication"]
       31 GETIMPORT                        R5 K9 [require]
       33 GETTABLEKS                       R6 R0 K15 ["Src"]
       35 GETTABLEKS                       R6 R6 K16 ["Asset"]
       37 GETTABLEKS                       R6 R6 K17 ["DragInsertManager"]
       39 CALL                             R5 1 1
       40 GETIMPORT                        R6 K9 [require]
       42 GETTABLEKS                       R7 R0 K15 ["Src"]
       44 GETTABLEKS                       R7 R7 K18 ["Types"]
       46 CALL                             R6 1 1
       47 GETIMPORT                        R7 K9 [require]
       49 GETTABLEKS                       R8 R0 K15 ["Src"]
       51 GETTABLEKS                       R8 R8 K16 ["Asset"]
       53 GETTABLEKS                       R8 R8 K13 ["Util"]
       55 GETTABLEKS                       R8 R8 K19 ["handleInvokeRequestInsert"]
       57 CALL                             R7 1 1
       58 GETIMPORT                        R8 K9 [require]
       60 GETTABLEKS                       R9 R0 K15 ["Src"]
       62 GETTABLEKS                       R9 R9 K16 ["Asset"]
       64 GETTABLEKS                       R9 R9 K13 ["Util"]
       66 GETTABLEKS                       R9 R9 K20 ["handleInvokeOnSelectItems"]
       68 CALL                             R8 1 1
       69 GETIMPORT                        R9 K9 [require]
       71 GETTABLEKS                       R10 R0 K15 ["Src"]
       73 GETTABLEKS                       R10 R10 K16 ["Asset"]
       75 GETTABLEKS                       R10 R10 K13 ["Util"]
       77 GETTABLEKS                       R10 R10 K21 ["handleInvokeOnAddToExperience"]
       79 CALL                             R9 1 1
       80 GETIMPORT                        R10 K9 [require]
       82 GETTABLEKS                       R11 R0 K15 ["Src"]
       84 GETTABLEKS                       R11 R11 K16 ["Asset"]
       86 GETTABLEKS                       R11 R11 K13 ["Util"]
       88 GETTABLEKS                       R11 R11 K22 ["handleInvokeOnPublishItems"]
       90 CALL                             R10 1 1
       91 GETIMPORT                        R11 K9 [require]
       93 GETTABLEKS                       R12 R0 K15 ["Src"]
       95 GETTABLEKS                       R12 R12 K16 ["Asset"]
       97 GETTABLEKS                       R12 R12 K13 ["Util"]
       99 GETTABLEKS                       R12 R12 K23 ["publishDraftAssets"]
      101 CALL                             R11 1 1
      102 GETIMPORT                        R12 K9 [require]
      104 GETTABLEKS                       R13 R0 K15 ["Src"]
      106 GETTABLEKS                       R13 R13 K24 ["Flags"]
      108 GETTABLEKS                       R13 R13 K25 ["getFFlagAmrAddToExperience"]
      110 CALL                             R12 1 1
      111 GETIMPORT                        R13 K9 [require]
      113 GETTABLEKS                       R14 R0 K15 ["Src"]
      115 GETTABLEKS                       R14 R14 K24 ["Flags"]
      117 GETTABLEKS                       R14 R14 K26 ["getFFlagAmrDragPayloadAssets"]
      119 CALL                             R13 1 1
      120 GETIMPORT                        R14 K9 [require]
      122 GETTABLEKS                       R15 R0 K15 ["Src"]
      124 GETTABLEKS                       R15 R15 K24 ["Flags"]
      126 GETTABLEKS                       R15 R15 K27 ["getFFlagAmrEnablePublishOption"]
      128 CALL                             R14 1 1
      129 GETIMPORT                        R15 K9 [require]
      131 GETTABLEKS                       R16 R0 K15 ["Src"]
      133 GETTABLEKS                       R16 R16 K24 ["Flags"]
      135 GETTABLEKS                       R16 R16 K28 ["getFFlagAmrPublishInsertUsesInventoryDraftState"]
      137 CALL                             R15 1 1
      138 GETIMPORT                        R16 K9 [require]
      140 GETTABLEKS                       R17 R0 K15 ["Src"]
      142 GETTABLEKS                       R17 R17 K24 ["Flags"]
      144 GETTABLEKS                       R17 R17 K29 ["getFFlagAmrPublishDraftsOnShare"]
      146 CALL                             R16 1 1
      147 GETIMPORT                        R17 K9 [require]
      149 GETTABLEKS                       R18 R0 K15 ["Src"]
      151 GETTABLEKS                       R18 R18 K24 ["Flags"]
      153 GETTABLEKS                       R18 R18 K30 ["getFFlagAmrPublishItemsEditDmOnly"]
      155 CALL                             R17 1 1
      156 DUPCLOSURE                       R18 K31 [PROTO_14]
      157 CAPTURE                          VAL R4
      158 CAPTURE                          VAL R3
      159 CAPTURE                          VAL R7
      160 CAPTURE                          VAL R12
      161 CAPTURE                          VAL R9
      162 CAPTURE                          VAL R14
      163 CAPTURE                          VAL R17
      164 CAPTURE                          VAL R1
      165 CAPTURE                          VAL R10
      166 CAPTURE                          VAL R16
      167 CAPTURE                          VAL R11
      168 CAPTURE                          VAL R5
      169 CAPTURE                          VAL R15
      170 CAPTURE                          VAL R8
      171 CAPTURE                          VAL R13
      172 RETURN                           R18 1
