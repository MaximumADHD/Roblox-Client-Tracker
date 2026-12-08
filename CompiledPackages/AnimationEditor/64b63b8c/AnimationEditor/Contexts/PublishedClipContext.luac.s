PROTO_0:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 JUMPIFNOT                        R1 ; [+11]
        3 GETUPVAL                         R1 1
        4 GETTABLEKS                       R1 R1 K0 ["AssetIdUtils"]
        6 GETTABLEKS                       R1 R1 K1 ["getAssetIdAndVersion"]
        8 MOVE                             R2 R0
        9 CALL                             R1 1 1
       10 JUMPIFNOT                        R1 ; [+3]
       11 GETTABLEKS                       R2 R1 K2 ["assetId"]
       13 RETURN                           R2 1
       14 GETIMPORT                        R2 K5 [string.match]
       16 MOVE                             R3 R0
       17 LOADK                            R4 K6 ["(%d+)%s*$"]
       18 CALL                             R2 2 -1
       19 FASTCALL                         TONUMBER ; [+2]
       20 GETIMPORT                        R1 K8 [tonumber]
       22 CALL                             R1 -1 1
       23 RETURN                           R1 1

PROTO_1:
        0 NEWTABLE                         R1 0 0
        2 NAMECALL                         R2 R0 K0 ["GetDescendants"]
        4 CALL                             R2 1 3
        5 FORGPREP                         R2
        6 LOADK                            R9 K1 ["AnimationNodeDefinition"]
        7 NAMECALL                         R7 R6 K2 ["IsA"]
        9 CALL                             R7 2 1
       10 JUMPIFNOT                        R7 ; [+30]
       11 GETTABLEKS                       R7 R6 K3 ["NodeType"]
       13 GETIMPORT                        R8 K7 [Enum.AnimationNodeType.ClipNode]
       15 JUMPIFNOTEQ                      R7 R8 ; [+25]
       17 LOADK                            R9 K8 ["AnimationId"]
       18 NAMECALL                         R7 R6 K9 ["GetAttribute"]
       20 CALL                             R7 2 1
       21 FASTCALL1                        TYPEOF R7 ; [+3]
       22 MOVE                             R9 R7
       23 GETIMPORT                        R8 K11 [typeof]
       25 CALL                             R8 1 1
       26 JUMPIFNOTEQKS                    R8 K12 ["string"] ; [+14]
       28 GETIMPORT                        R8 K15 [table.find]
       30 MOVE                             R9 R1
       31 MOVE                             R10 R7
       32 CALL                             R8 2 1
       33 JUMPIF                           R8 ; [+7]
       34 FASTCALL2                        TABLE_INSERT R1 R7 ; [+5]
       36 MOVE                             R9 R1
       37 MOVE                             R10 R7
       38 GETIMPORT                        R8 K17 [table.insert]
       40 CALL                             R8 2 0
       41 FORGLOOP                         R2 2 ; [-36]
       43 RETURN                           R1 1

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 NAMECALL                         R0 R0 K0 ["ReloadAnimationClipAsync"]
        4 CALL                             R0 2 0
        5 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 JUMPIF                           R1 ; [+3]
        3 NEWTABLE                         R1 0 0
        5 RETURN                           R1 1
        6 NEWTABLE                         R1 0 0
        8 MOVE                             R2 R0
        9 LOADNIL                          R3
       10 LOADNIL                          R4
       11 FORGPREP                         R2
       12 NEWCLOSURE                       R8 P0
       13 CAPTURE                          UPVAL U1
       14 CAPTURE                          VAL R6
       15 FASTPCALL                        pcall 1 ; [+2]
       16 GETIMPORT                        R7 K1 [pcall]
       18 CALL                             R7 1 2
       19 JUMPIFNOT                        R7 ; [+8]
       20 FASTCALL2                        TABLE_INSERT R1 R6 ; [+5]
       22 MOVE                             R10 R1
       23 MOVE                             R11 R6
       24 GETIMPORT                        R9 K4 [table.insert]
       26 CALL                             R9 2 0
       27 JUMP                             ; [+9]
       28 GETIMPORT                        R9 K6 [warn]
       30 LOADK                            R10 K7 ["[PublishedClipContext] Failed to reload %*: %*"]
       31 MOVE                             R12 R6
       32 MOVE                             R13 R8
       33 NAMECALL                         R10 R10 K8 ["format"]
       35 CALL                             R10 3 1
       36 CALL                             R9 1 0
       37 FORGLOOP                         R2 2 ; [-26]
       39 RETURN                           R1 1

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["observeAllGraphsInAnimSaves"]
        3 CALL                             R0 0 -1
        4 RETURN                           R0 -1

PROTO_5:
        0 GETIMPORT                        R1 K2 [table.clone]
        2 MOVE                             R2 R0
        3 CALL                             R1 1 1
        4 GETUPVAL                         R2 0
        5 LOADNIL                          R3
        6 LOADNIL                          R4
        7 FORGPREP                         R2
        8 GETTABLE                         R9 R1 R6
        9 ORK                              R8 R9 K4 [0]
       10 ADDK                             R7 R8 K3 [1]
       11 SETTABLE                         R7 R1 R6
       12 FORGLOOP                         R2 2 ; [-5]
       14 RETURN                           R1 1

PROTO_6:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 CALL                             R0 1 1
        3 LENGTH                           R1 R0
        4 JUMPIFNOTEQKN                    R1 K0 [0] ; [+2]
        6 RETURN                           R0 0
        7 GETUPVAL                         R1 2
        8 NEWCLOSURE                       R2 P0
        9 CAPTURE                          VAL R0
       10 CALL                             R1 1 0
       11 RETURN                           R0 0

PROTO_7:
        0 GETTABLEKS                       R2 R0 K0 ["assetId"]
        2 FASTCALL1                        TONUMBER R2 ; [+2]
        3 GETIMPORT                        R1 K2 [tonumber]
        5 CALL                             R1 1 1
        6 JUMPIFNOTEQKNIL                  R1 ; [+2]
        8 RETURN                           R0 0
        9 GETIMPORT                        R2 K5 [table.clone]
       11 GETUPVAL                         R3 0
       12 LOADB                            R4 0
       13 CALL                             R3 1 -1
       14 CALL                             R2 -1 1
       15 GETUPVAL                         R3 1
       16 GETTABLEKS                       R3 R3 K6 ["observeSelectedGraphInstance"]
       18 LOADB                            R4 0
       19 CALL                             R3 1 1
       20 JUMPIFEQKNIL                     R3 ; [+14]
       22 GETIMPORT                        R4 K8 [table.find]
       24 MOVE                             R5 R2
       25 MOVE                             R6 R3
       26 CALL                             R4 2 1
       27 JUMPIF                           R4 ; [+7]
       28 FASTCALL2                        TABLE_INSERT R2 R3 ; [+5]
       30 MOVE                             R5 R2
       31 MOVE                             R6 R3
       32 GETIMPORT                        R4 K10 [table.insert]
       34 CALL                             R4 2 0
       35 NEWTABLE                         R4 0 0
       37 MOVE                             R5 R2
       38 LOADNIL                          R6
       39 LOADNIL                          R7
       40 FORGPREP                         R5
       41 GETUPVAL                         R10 2
       42 MOVE                             R11 R9
       43 CALL                             R10 1 3
       44 FORGPREP                         R10
       45 GETUPVAL                         R16 3
       46 CALL                             R16 0 1
       47 JUMPIFNOT                        R16 ; [+11]
       48 GETUPVAL                         R16 4
       49 GETTABLEKS                       R16 R16 K11 ["AssetIdUtils"]
       51 GETTABLEKS                       R16 R16 K12 ["getAssetIdAndVersion"]
       53 MOVE                             R17 R14
       54 CALL                             R16 1 1
       55 JUMPIFNOT                        R16 ; [+3]
       56 GETTABLEKS                       R15 R16 K0 ["assetId"]
       58 JUMP                             ; [+9]
       59 GETIMPORT                        R16 K15 [string.match]
       61 MOVE                             R17 R14
       62 LOADK                            R18 K16 ["(%d+)%s*$"]
       63 CALL                             R16 2 -1
       64 FASTCALL                         TONUMBER ; [+2]
       65 GETIMPORT                        R15 K2 [tonumber]
       67 CALL                             R15 -1 1
       68 JUMPIFNOTEQ                      R15 R1 ; [+14]
       70 GETIMPORT                        R15 K8 [table.find]
       72 MOVE                             R16 R4
       73 MOVE                             R17 R14
       74 CALL                             R15 2 1
       75 JUMPIF                           R15 ; [+7]
       76 FASTCALL2                        TABLE_INSERT R4 R14 ; [+5]
       78 MOVE                             R16 R4
       79 MOVE                             R17 R14
       80 GETIMPORT                        R15 K10 [table.insert]
       82 CALL                             R15 2 0
       83 FORGLOOP                         R10 2 ; [-39]
       85 FORGLOOP                         R5 2 ; [-45]
       87 LENGTH                           R5 R4
       88 JUMPIFNOTEQKN                    R5 K17 [0] ; [+2]
       90 RETURN                           R0 0
       91 GETUPVAL                         R6 5
       92 GETIMPORT                        R7 K20 [task.spawn]
       94 NEWCLOSURE                       R8 P0
       95 CAPTURE                          UPVAL U6
       96 CAPTURE                          VAL R4
       97 CAPTURE                          UPVAL U7
       98 CALL                             R7 1 -1
       99 FASTCALL                         TABLE_INSERT ; [+2]
      100 GETIMPORT                        R5 K10 [table.insert]
      102 CALL                             R5 -1 0
      103 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Disconnect"]
        3 CALL                             R0 1 0
        4 GETUPVAL                         R0 1
        5 LOADNIL                          R1
        6 LOADNIL                          R2
        7 FORGPREP                         R0
        8 GETIMPORT                        R5 K3 [task.cancel]
       10 MOVE                             R6 R4
       11 CALL                             R5 1 0
       12 FORGLOOP                         R0 2 ; [-5]
       14 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 1
        2 JUMPIF                           R0 ; [+1]
        3 RETURN                           R0 0
        4 NEWTABLE                         R0 0 0
        6 GETUPVAL                         R1 1
        7 GETTABLEKS                       R1 R1 K0 ["onAnimationPublished"]
        9 NEWCLOSURE                       R2 P0
       10 CAPTURE                          UPVAL U2
       11 CAPTURE                          UPVAL U3
       12 CAPTURE                          UPVAL U4
       13 CAPTURE                          UPVAL U5
       14 CAPTURE                          UPVAL U6
       15 CAPTURE                          VAL R0
       16 CAPTURE                          UPVAL U7
       17 CAPTURE                          UPVAL U8
       18 CALL                             R1 1 1
       19 NEWCLOSURE                       R2 P1
       20 CAPTURE                          VAL R1
       21 CAPTURE                          VAL R0
       22 RETURN                           R2 1

PROTO_10:
        0 DUPTABLE                         R0 K1 [{"clipReloadVersions"}]
        1 GETUPVAL                         R1 0
        2 SETTABLEKS                       R1 R0 K0 ["clipReloadVersions"]
        4 RETURN                           R0 1

PROTO_11:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useContext"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["Context"]
        6 CALL                             R1 1 1
        7 GETUPVAL                         R2 0
        8 GETTABLEKS                       R2 R2 K2 ["useState"]
       10 NEWTABLE                         R3 0 0
       12 CALL                             R2 1 2
       13 GETUPVAL                         R4 2
       14 GETTABLEKS                       R4 R4 K3 ["useProducer"]
       16 MOVE                             R5 R2
       17 CALL                             R4 1 0
       18 GETTABLEKS                       R4 R0 K4 ["reloadAnimationClipsAsync"]
       20 JUMPIF                           R4 ; [+1]
       21 GETUPVAL                         R4 3
       22 GETUPVAL                         R5 0
       23 GETTABLEKS                       R5 R5 K5 ["useMemo"]
       25 DUPCLOSURE                       R6 K6 [PROTO_4]
       26 CAPTURE                          UPVAL U4
       27 NEWTABLE                         R7 0 0
       29 CALL                             R5 2 1
       30 GETUPVAL                         R6 0
       31 GETTABLEKS                       R6 R6 K7 ["useEffect"]
       33 NEWCLOSURE                       R7 P1
       34 CAPTURE                          UPVAL U5
       35 CAPTURE                          UPVAL U6
       36 CAPTURE                          VAL R5
       37 CAPTURE                          VAL R1
       38 CAPTURE                          UPVAL U7
       39 CAPTURE                          UPVAL U8
       40 CAPTURE                          UPVAL U9
       41 CAPTURE                          VAL R4
       42 CAPTURE                          VAL R3
       43 NEWTABLE                         R8 0 3
       45 GETTABLEKS                       R9 R1 K8 ["observeSelectedGraphInstance"]
       47 MOVE                             R10 R5
       48 MOVE                             R11 R4
       49 SETLIST                          R8 R9 3 [1]
       51 CALL                             R6 2 0
       52 GETUPVAL                         R6 0
       53 GETTABLEKS                       R6 R6 K5 ["useMemo"]
       55 NEWCLOSURE                       R7 P2
       56 CAPTURE                          VAL R2
       57 NEWTABLE                         R8 0 1
       59 MOVE                             R9 R2
       60 SETLIST                          R8 R9 1 [1]
       62 CALL                             R6 2 1
       63 GETUPVAL                         R7 0
       64 GETTABLEKS                       R7 R7 K9 ["createElement"]
       66 GETUPVAL                         R8 10
       67 GETTABLEKS                       R8 R8 K10 ["Provider"]
       69 DUPTABLE                         R9 K12 [{"value"}]
       70 SETTABLEKS                       R6 R9 K11 ["value"]
       72 GETTABLEKS                       R10 R0 K13 ["children"]
       74 CALL                             R7 3 -1
       75 RETURN                           R7 -1

PROTO_12:
        0 GETIMPORT                        R1 K2 [table.clone]
        2 MOVE                             R2 R0
        3 CALL                             R1 1 1
        4 GETUPVAL                         R2 0
        5 LOADNIL                          R3
        6 LOADNIL                          R4
        7 FORGPREP                         R2
        8 GETUPVAL                         R8 1
        9 GETTABLE                         R7 R8 R6
       10 SETTABLE                         R7 R1 R6
       11 FORGLOOP                         R2 2 ; [-4]
       13 RETURN                           R1 1

PROTO_13:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 CALL                             R0 1 1
        3 LENGTH                           R1 R0
        4 JUMPIFNOTEQKN                    R1 K0 [0] ; [+2]
        6 RETURN                           R0 0
        7 GETUPVAL                         R1 2
        8 NEWCLOSURE                       R2 P0
        9 CAPTURE                          VAL R0
       10 CAPTURE                          UPVAL U3
       11 CALL                             R1 1 0
       12 RETURN                           R0 0

PROTO_14:
        0 GETIMPORT                        R0 K2 [task.cancel]
        2 GETUPVAL                         R1 0
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_15:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 1
        2 JUMPIF                           R0 ; [+1]
        3 RETURN                           R0 0
        4 NEWTABLE                         R0 0 0
        6 GETUPVAL                         R1 1
        7 LOADNIL                          R2
        8 LOADNIL                          R3
        9 FORGPREP                         R1
       10 GETUPVAL                         R7 2
       11 GETTABLE                         R6 R7 R4
       12 JUMPIFEQ                         R6 R5 ; [+8]
       14 FASTCALL2                        TABLE_INSERT R0 R4 ; [+5]
       16 MOVE                             R7 R0
       17 MOVE                             R8 R4
       18 GETIMPORT                        R6 K2 [table.insert]
       20 CALL                             R6 2 0
       21 FORGLOOP                         R1 2 ; [-12]
       23 LENGTH                           R1 R0
       24 JUMPIFNOTEQKN                    R1 K3 [0] ; [+2]
       26 RETURN                           R0 0
       27 GETIMPORT                        R1 K6 [task.spawn]
       29 NEWCLOSURE                       R2 P0
       30 CAPTURE                          UPVAL U3
       31 CAPTURE                          VAL R0
       32 CAPTURE                          UPVAL U4
       33 CAPTURE                          UPVAL U1
       34 CALL                             R1 1 1
       35 NEWCLOSURE                       R2 P1
       36 CAPTURE                          VAL R1
       37 RETURN                           R2 1

PROTO_16:
        0 DUPTABLE                         R0 K1 [{"clipReloadVersions"}]
        1 GETUPVAL                         R1 0
        2 SETTABLEKS                       R1 R0 K0 ["clipReloadVersions"]
        4 RETURN                           R0 1

PROTO_17:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useConsumer"]
        3 NEWTABLE                         R2 0 0
        5 CALL                             R1 1 1
        6 GETUPVAL                         R2 1
        7 GETTABLEKS                       R2 R2 K1 ["useState"]
        9 NEWTABLE                         R3 0 0
       11 CALL                             R2 1 2
       12 GETTABLEKS                       R4 R0 K2 ["reloadAnimationClipsAsync"]
       14 JUMPIF                           R4 ; [+1]
       15 GETUPVAL                         R4 2
       16 GETUPVAL                         R5 1
       17 GETTABLEKS                       R5 R5 K3 ["useEffect"]
       19 NEWCLOSURE                       R6 P0
       20 CAPTURE                          UPVAL U3
       21 CAPTURE                          VAL R1
       22 CAPTURE                          VAL R2
       23 CAPTURE                          VAL R4
       24 CAPTURE                          VAL R3
       25 NEWTABLE                         R7 0 3
       27 MOVE                             R8 R1
       28 MOVE                             R9 R2
       29 MOVE                             R10 R4
       30 SETLIST                          R7 R8 3 [1]
       32 CALL                             R5 2 0
       33 GETUPVAL                         R5 1
       34 GETTABLEKS                       R5 R5 K4 ["useMemo"]
       36 NEWCLOSURE                       R6 P1
       37 CAPTURE                          VAL R2
       38 NEWTABLE                         R7 0 1
       40 MOVE                             R8 R2
       41 SETLIST                          R7 R8 1 [1]
       43 CALL                             R5 2 1
       44 GETUPVAL                         R6 1
       45 GETTABLEKS                       R6 R6 K5 ["createElement"]
       47 GETUPVAL                         R7 4
       48 GETTABLEKS                       R7 R7 K6 ["Provider"]
       50 DUPTABLE                         R8 K8 [{"value"}]
       51 SETTABLEKS                       R5 R8 K7 ["value"]
       53 GETTABLEKS                       R9 R0 K9 ["children"]
       55 CALL                             R6 3 -1
       56 RETURN                           R6 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AnimationEditor"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [game]
        9 LOADK                            R3 K6 ["AnimationClipProvider"]
       10 NAMECALL                         R1 R1 K7 ["GetService"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K9 [require]
       15 GETTABLEKS                       R3 R0 K10 ["Parent"]
       17 GETTABLEKS                       R3 R3 K11 ["AnimationPublishingLibrary"]
       19 CALL                             R2 1 1
       20 GETIMPORT                        R3 K9 [require]
       22 GETTABLEKS                       R4 R0 K10 ["Parent"]
       24 GETTABLEKS                       R4 R4 K12 ["AssetVersions"]
       26 CALL                             R3 1 1
       27 GETIMPORT                        R4 K9 [require]
       29 GETTABLEKS                       R5 R0 K13 ["Contexts"]
       31 GETTABLEKS                       R5 R5 K14 ["GraphDropdownContextUtils"]
       33 CALL                             R4 1 1
       34 GETIMPORT                        R5 K9 [require]
       36 GETTABLEKS                       R6 R0 K15 ["Util"]
       38 GETTABLEKS                       R6 R6 K16 ["Networking"]
       40 GETTABLEKS                       R6 R6 K17 ["NetworkUtils"]
       42 CALL                             R5 1 1
       43 GETIMPORT                        R6 K9 [require]
       45 GETTABLEKS                       R7 R0 K10 ["Parent"]
       47 GETTABLEKS                       R7 R7 K18 ["React"]
       49 CALL                             R6 1 1
       50 GETIMPORT                        R7 K9 [require]
       52 GETTABLEKS                       R8 R0 K13 ["Contexts"]
       54 GETTABLEKS                       R8 R8 K19 ["SelectedGraphContext"]
       56 CALL                             R7 1 1
       57 GETIMPORT                        R8 K9 [require]
       59 GETTABLEKS                       R9 R0 K20 ["Flags"]
       61 GETTABLEKS                       R9 R9 K21 ["getFFlagAnimGraphUI_ClipVersionSelection"]
       63 CALL                             R8 1 1
       64 GETIMPORT                        R9 K9 [require]
       66 GETTABLEKS                       R10 R0 K20 ["Flags"]
       68 GETTABLEKS                       R10 R10 K22 ["getFFlagAnimGraphUI_ReloadPublishedClips"]
       70 CALL                             R9 1 1
       71 GETIMPORT                        R10 K9 [require]
       73 GETTABLEKS                       R11 R0 K20 ["Flags"]
       75 GETTABLEKS                       R11 R11 K23 ["getFFlagAnimationClipProviderReload"]
       77 CALL                             R10 1 1
       78 GETTABLEKS                       R11 R6 K24 ["createContext"]
       80 DUPTABLE                         R12 K26 [{"clipReloadVersions"}]
       81 NEWTABLE                         R13 0 0
       83 SETTABLEKS                       R13 R12 K25 ["clipReloadVersions"]
       85 CALL                             R11 1 1
       86 LOADK                            R12 K27 ["PublishedClipContext"]
       87 SETTABLEKS                       R12 R11 K28 ["displayName"]
       89 GETTABLEKS                       R12 R5 K29 ["createReplicatedState"]
       91 LOADK                            R13 K30 ["PublishedClipContext_clipReloadVersions"]
       92 CALL                             R12 1 1
       93 DUPCLOSURE                       R13 K31 [PROTO_0]
       94 CAPTURE                          VAL R8
       95 CAPTURE                          VAL R3
       96 DUPCLOSURE                       R14 K32 [PROTO_1]
       97 DUPCLOSURE                       R15 K33 [PROTO_3]
       98 CAPTURE                          VAL R10
       99 CAPTURE                          VAL R1
      100 DUPCLOSURE                       R16 K34 [PROTO_11]
      101 CAPTURE                          VAL R6
      102 CAPTURE                          VAL R7
      103 CAPTURE                          VAL R12
      104 CAPTURE                          VAL R15
      105 CAPTURE                          VAL R4
      106 CAPTURE                          VAL R9
      107 CAPTURE                          VAL R2
      108 CAPTURE                          VAL R14
      109 CAPTURE                          VAL R8
      110 CAPTURE                          VAL R3
      111 CAPTURE                          VAL R11
      112 DUPCLOSURE                       R17 K35 [PROTO_17]
      113 CAPTURE                          VAL R12
      114 CAPTURE                          VAL R6
      115 CAPTURE                          VAL R15
      116 CAPTURE                          VAL R9
      117 CAPTURE                          VAL R11
      118 DUPTABLE                         R18 K39 [{"Context", "EditableDataModelProvider", "UIDataModelProvider"}]
      119 SETTABLEKS                       R11 R18 K36 ["Context"]
      121 SETTABLEKS                       R16 R18 K37 ["EditableDataModelProvider"]
      123 SETTABLEKS                       R17 R18 K38 ["UIDataModelProvider"]
      125 RETURN                           R18 1
