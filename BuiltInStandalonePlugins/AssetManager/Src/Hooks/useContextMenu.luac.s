PROTO_0:
        0 NEWTABLE                         R0 0 0
        2 GETUPVAL                         R1 0
        3 LOADNIL                          R2
        4 LOADNIL                          R3
        5 FORGPREP                         R1
        6 NEWTABLE                         R6 0 0
        8 MOVE                             R7 R5
        9 LOADNIL                          R8
       10 LOADNIL                          R9
       11 FORGPREP                         R7
       12 GETUPVAL                         R12 1
       13 MOVE                             R13 R11
       14 GETUPVAL                         R14 2
       15 GETUPVAL                         R15 3
       16 GETUPVAL                         R16 4
       17 CALL                             R12 4 1
       18 JUMPIFEQKNIL                     R12 ; [+8]
       20 FASTCALL2                        TABLE_INSERT R6 R12 ; [+5]
       22 MOVE                             R14 R6
       23 MOVE                             R15 R12
       24 GETIMPORT                        R13 K2 [table.insert]
       26 CALL                             R13 2 0
       27 FORGLOOP                         R7 2 ; [-16]
       29 LENGTH                           R7 R6
       30 LOADN                            R8 0
       31 JUMPIFNOTLT                      R8 R7 ; [+10]
       33 DUPTABLE                         R9 K4 [{"items"}]
       34 SETTABLEKS                       R6 R9 K3 ["items"]
       36 FASTCALL2                        TABLE_INSERT R0 R9 ; [+4]
       38 MOVE                             R8 R0
       39 GETIMPORT                        R7 K2 [table.insert]
       41 CALL                             R7 2 0
       42 FORGLOOP                         R1 2 ; [-37]
       44 GETUPVAL                         R1 3
       45 GETTABLEKS                       R1 R1 K5 ["PluginController"]
       47 MOVE                             R3 R0
       48 NAMECALL                         R1 R1 K6 ["setContextMenuItems"]
       50 CALL                             R1 2 0
       51 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R3 0
        1 GETUPVAL                         R4 1
        2 GETTABLEKS                       R4 R4 K0 ["IxpVariable"]
        4 GETTABLEKS                       R4 R4 K1 ["Omnisearch"]
        6 CALL                             R3 1 1
        7 GETUPVAL                         R4 1
        8 GETTABLEKS                       R4 R4 K2 ["IxpValue"]
       10 GETTABLEKS                       R4 R4 K3 ["Experiment"]
       12 JUMPIFEQ                         R3 R4 ; [+2]
       14 LOADB                            R2 0 +1
       15 LOADB                            R2 1
       16 DUPTABLE                         R3 K12 [{"ItemsController", "SearchController", "ExplorerController", "PluginController", "LayoutController", "Networking", "Localization", "IsOmnisearchEnabled"}]
       17 GETUPVAL                         R4 2
       18 GETTABLEKS                       R4 R4 K13 ["use"]
       20 CALL                             R4 0 1
       21 SETTABLEKS                       R4 R3 K4 ["ItemsController"]
       23 GETUPVAL                         R4 3
       24 GETTABLEKS                       R4 R4 K13 ["use"]
       26 CALL                             R4 0 1
       27 SETTABLEKS                       R4 R3 K5 ["SearchController"]
       29 GETUPVAL                         R4 4
       30 GETTABLEKS                       R4 R4 K13 ["use"]
       32 CALL                             R4 0 1
       33 SETTABLEKS                       R4 R3 K6 ["ExplorerController"]
       35 GETUPVAL                         R4 5
       36 GETTABLEKS                       R4 R4 K13 ["use"]
       38 CALL                             R4 0 1
       39 SETTABLEKS                       R4 R3 K7 ["PluginController"]
       41 GETUPVAL                         R4 6
       42 GETTABLEKS                       R4 R4 K13 ["use"]
       44 CALL                             R4 0 1
       45 SETTABLEKS                       R4 R3 K8 ["LayoutController"]
       47 GETUPVAL                         R4 7
       48 GETTABLEKS                       R4 R4 K13 ["use"]
       50 CALL                             R4 0 1
       51 SETTABLEKS                       R4 R3 K9 ["Networking"]
       53 GETUPVAL                         R4 8
       54 GETTABLEKS                       R4 R4 K13 ["use"]
       56 CALL                             R4 0 1
       57 SETTABLEKS                       R4 R3 K10 ["Localization"]
       59 SETTABLEKS                       R2 R3 K11 ["IsOmnisearchEnabled"]
       61 GETUPVAL                         R4 9
       62 GETTABLEKS                       R4 R4 K14 ["useCallback"]
       64 NEWCLOSURE                       R5 P0
       65 CAPTURE                          UPVAL U10
       66 CAPTURE                          UPVAL U11
       67 CAPTURE                          VAL R0
       68 CAPTURE                          VAL R3
       69 CAPTURE                          VAL R1
       70 NEWTABLE                         R6 0 3
       72 MOVE                             R7 R0
       73 MOVE                             R8 R1
       74 MOVE                             R9 R2
       75 SETLIST                          R6 R7 3 [1]
       77 CALL                             R4 2 -1
       78 RETURN                           R4 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssetManager"]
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
       23 GETTABLEKS                       R4 R0 K9 ["Src"]
       25 GETTABLEKS                       R4 R4 K10 ["Types"]
       27 CALL                             R3 1 1
       28 GETTABLEKS                       R4 R1 K11 ["ContextServices"]
       30 GETTABLEKS                       R5 R4 K12 ["Localization"]
       32 GETIMPORT                        R6 K5 [require]
       34 GETTABLEKS                       R7 R0 K9 ["Src"]
       36 GETTABLEKS                       R7 R7 K13 ["Controllers"]
       38 GETTABLEKS                       R7 R7 K14 ["ExplorerController"]
       40 CALL                             R6 1 1
       41 GETIMPORT                        R7 K5 [require]
       43 GETTABLEKS                       R8 R0 K9 ["Src"]
       45 GETTABLEKS                       R8 R8 K13 ["Controllers"]
       47 GETTABLEKS                       R8 R8 K15 ["ItemsController"]
       49 CALL                             R7 1 1
       50 GETIMPORT                        R8 K5 [require]
       52 GETTABLEKS                       R9 R0 K9 ["Src"]
       54 GETTABLEKS                       R9 R9 K13 ["Controllers"]
       56 GETTABLEKS                       R9 R9 K16 ["LayoutController"]
       58 CALL                             R8 1 1
       59 GETIMPORT                        R9 K5 [require]
       61 GETTABLEKS                       R10 R0 K9 ["Src"]
       63 GETTABLEKS                       R10 R10 K17 ["Networking"]
       65 CALL                             R9 1 1
       66 GETIMPORT                        R10 K5 [require]
       68 GETTABLEKS                       R11 R0 K9 ["Src"]
       70 GETTABLEKS                       R11 R11 K18 ["Util"]
       72 GETTABLEKS                       R11 R11 K19 ["ContextMenu"]
       74 GETTABLEKS                       R11 R11 K20 ["Options"]
       76 CALL                             R10 1 1
       77 GETIMPORT                        R11 K5 [require]
       79 GETTABLEKS                       R12 R0 K9 ["Src"]
       81 GETTABLEKS                       R12 R12 K13 ["Controllers"]
       83 GETTABLEKS                       R12 R12 K21 ["PluginController"]
       85 CALL                             R11 1 1
       86 GETIMPORT                        R12 K5 [require]
       88 GETTABLEKS                       R13 R0 K9 ["Src"]
       90 GETTABLEKS                       R13 R13 K13 ["Controllers"]
       92 GETTABLEKS                       R13 R13 K22 ["SearchController"]
       94 CALL                             R12 1 1
       95 GETIMPORT                        R13 K5 [require]
       97 GETTABLEKS                       R14 R0 K9 ["Src"]
       99 GETTABLEKS                       R14 R14 K18 ["Util"]
      101 GETTABLEKS                       R14 R14 K19 ["ContextMenu"]
      103 GETTABLEKS                       R14 R14 K23 ["createFoundationMenuItemRecursive"]
      105 CALL                             R13 1 1
      106 GETIMPORT                        R14 K5 [require]
      108 GETTABLEKS                       R15 R0 K9 ["Src"]
      110 GETTABLEKS                       R15 R15 K24 ["Hooks"]
      112 GETTABLEKS                       R15 R15 K25 ["useIxpValue"]
      114 CALL                             R14 1 1
      115 DUPCLOSURE                       R15 K26 [PROTO_1]
      116 CAPTURE                          VAL R14
      117 CAPTURE                          VAL R3
      118 CAPTURE                          VAL R7
      119 CAPTURE                          VAL R12
      120 CAPTURE                          VAL R6
      121 CAPTURE                          VAL R11
      122 CAPTURE                          VAL R8
      123 CAPTURE                          VAL R9
      124 CAPTURE                          VAL R5
      125 CAPTURE                          VAL R2
      126 CAPTURE                          VAL R10
      127 CAPTURE                          VAL R13
      128 RETURN                           R15 1
