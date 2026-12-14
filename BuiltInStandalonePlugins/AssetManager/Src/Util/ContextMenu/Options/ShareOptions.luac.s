PROTO_0:
        0 NAMECALL                         R2 R0 K0 ["getItemsCache"]
        2 CALL                             R2 1 1
        3 NAMECALL                         R3 R0 K1 ["getCurrentShownScope"]
        5 CALL                             R3 1 1
        6 GETTABLEKS                       R3 R3 K2 ["Uid"]
        8 MOVE                             R4 R1
        9 LOADNIL                          R5
       10 LOADNIL                          R6
       11 FORGPREP                         R4
       12 MOVE                             R11 R3
       13 MOVE                             R12 R8
       14 GETUPVAL                         R13 0
       15 GETTABLEKS                       R13 R13 K3 ["AssetInfoField"]
       17 GETTABLEKS                       R13 R13 K4 ["Creator"]
       19 NAMECALL                         R9 R2 K5 ["getItemField"]
       21 CALL                             R9 4 1
       22 JUMPIFNOT                        R9 ; [+11]
       23 GETTABLEKS                       R10 R9 K6 ["Type"]
       25 GETUPVAL                         R11 0
       26 GETTABLEKS                       R11 R11 K7 ["ScopeType"]
       28 GETTABLEKS                       R11 R11 K8 ["Universe"]
       30 JUMPIFNOTEQ                      R10 R11 ; [+3]
       32 LOADB                            R10 1
       33 RETURN                           R10 1
       34 FORGLOOP                         R4 2 ; [-23]
       36 LOADB                            R4 0
       37 RETURN                           R4 1

PROTO_1:
        0 GETUPVAL                         R2 0
        1 CALL                             R2 0 1
        2 JUMPIFNOT                        R2 ; [+7]
        3 GETUPVAL                         R2 1
        4 MOVE                             R3 R0
        5 MOVE                             R4 R1
        6 CALL                             R2 2 1
        7 JUMPIFNOT                        R2 ; [+2]
        8 LOADB                            R2 0
        9 RETURN                           R2 1
       10 MOVE                             R4 R1
       11 NAMECALL                         R2 R0 K0 ["getAssetTypes"]
       13 CALL                             R2 2 1
       14 GETUPVAL                         R3 2
       15 LOADNIL                          R4
       16 LOADNIL                          R5
       17 FORGPREP                         R3
       18 GETTABLE                         R8 R2 R6
       19 JUMPIFNOT                        R8 ; [+2]
       20 LOADB                            R8 1
       21 RETURN                           R8 1
       22 FORGLOOP                         R3 2 ; [-5]
       24 LOADB                            R3 0
       25 RETURN                           R3 1

PROTO_2:
        0 GETTABLEKS                       R1 R0 K0 ["ItemsController"]
        2 GETUPVAL                         R2 0
        3 GETTABLEKS                       R2 R2 K1 ["keys"]
        5 NAMECALL                         R3 R1 K2 ["getSelection"]
        7 CALL                             R3 1 -1
        8 CALL                             R2 -1 1
        9 GETUPVAL                         R4 1
       10 CALL                             R4 0 1
       11 JUMPIFNOT                        R4 ; [+4]
       12 NAMECALL                         R3 R1 K3 ["selectionHasShareableAssets"]
       14 CALL                             R3 1 1
       15 JUMP                             ; [+3]
       16 NAMECALL                         R3 R1 K4 ["selectionHasInsertableAssets"]
       18 CALL                             R3 1 1
       19 MOVE                             R4 R3
       20 JUMPIFNOT                        R4 ; [+7]
       21 LENGTH                           R5 R2
       22 GETUPVAL                         R6 2
       23 CALL                             R6 0 1
       24 JUMPIFLE                         R5 R6 ; [+2]
       26 LOADB                            R4 0 +1
       27 LOADB                            R4 1
       28 RETURN                           R4 1

PROTO_3:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["keys"]
        3 GETTABLEKS                       R4 R1 K1 ["ItemsController"]
        5 NAMECALL                         R4 R4 K2 ["getSelection"]
        7 CALL                             R4 1 -1
        8 CALL                             R3 -1 1
        9 GETUPVAL                         R4 1
       10 GETTABLEKS                       R5 R1 K3 ["PluginController"]
       12 GETTABLEKS                       R6 R1 K4 ["Networking"]
       14 GETTABLEKS                       R7 R1 K5 ["Localization"]
       16 MOVE                             R8 R3
       17 CALL                             R4 4 0
       18 RETURN                           R0 0

PROTO_4:
        0 LOADB                            R3 1
        1 RETURN                           R3 1

PROTO_5:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["keys"]
        3 GETTABLEKS                       R4 R1 K1 ["ItemsController"]
        5 NAMECALL                         R4 R4 K2 ["getSelection"]
        7 CALL                             R4 1 -1
        8 CALL                             R3 -1 1
        9 GETUPVAL                         R4 1
       10 GETTABLEKS                       R5 R1 K1 ["ItemsController"]
       12 GETTABLEKS                       R6 R1 K3 ["PluginController"]
       14 GETTABLEKS                       R7 R1 K4 ["Networking"]
       16 GETTABLEKS                       R8 R1 K5 ["Localization"]
       18 MOVE                             R9 R3
       19 GETTABLEKS                       R10 R1 K6 ["LayoutController"]
       21 GETTABLEKS                       R11 R1 K7 ["ExplorerController"]
       23 GETTABLEKS                       R12 R1 K8 ["SearchController"]
       25 CALL                             R4 8 0
       26 RETURN                           R0 0

PROTO_6:
        0 LOADB                            R3 1
        1 RETURN                           R3 1

PROTO_7:
        0 GETTABLEKS                       R3 R1 K0 ["ItemsController"]
        2 GETUPVAL                         R4 0
        3 GETTABLEKS                       R4 R4 K1 ["keys"]
        5 NAMECALL                         R5 R3 K2 ["getSelection"]
        7 CALL                             R5 1 -1
        8 CALL                             R4 -1 1
        9 GETUPVAL                         R7 1
       10 CALL                             R7 0 1
       11 JUMPIFNOT                        R7 ; [+7]
       12 GETUPVAL                         R7 2
       13 MOVE                             R8 R3
       14 MOVE                             R9 R4
       15 CALL                             R7 2 1
       16 JUMPIFNOT                        R7 ; [+2]
       17 LOADB                            R6 0
       18 JUMP                             ; [+15]
       19 MOVE                             R9 R4
       20 NAMECALL                         R7 R3 K3 ["getAssetTypes"]
       22 CALL                             R7 2 1
       23 GETUPVAL                         R8 3
       24 LOADNIL                          R9
       25 LOADNIL                          R10
       26 FORGPREP                         R8
       27 GETTABLE                         R13 R7 R11
       28 JUMPIFNOT                        R13 ; [+2]
       29 LOADB                            R6 1
       30 JUMP                             ; [+3]
       31 FORGLOOP                         R8 2 ; [-5]
       33 LOADB                            R6 0
       34 NOT                              R5 R6
       35 RETURN                           R5 1

PROTO_8:
        0 LOADB                            R3 0
        1 GETUPVAL                         R4 0
        2 GETTABLEKS                       R4 R4 K0 ["MenuContext"]
        4 GETTABLEKS                       R4 R4 K1 ["Asset"]
        6 JUMPIFNOTEQ                      R0 R4 ; [+13]
        8 GETIMPORT                        R4 K3 [next]
       10 GETTABLEKS                       R5 R1 K4 ["ItemsController"]
       12 NAMECALL                         R5 R5 K5 ["getSelection"]
       14 CALL                             R5 1 -1
       15 CALL                             R4 -1 1
       16 JUMPIFNOTEQKNIL                  R4 ; [+2]
       18 LOADB                            R3 0 +1
       19 LOADB                            R3 1
       20 RETURN                           R3 1

PROTO_9:
        0 GETUPVAL                         R4 0
        1 MOVE                             R5 R1
        2 CALL                             R4 1 1
        3 NOT                              R3 R4
        4 RETURN                           R3 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssetManager"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Dash"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Src"]
       18 GETTABLEKS                       R3 R3 K9 ["Types"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K8 ["Src"]
       25 GETTABLEKS                       R4 R4 K10 ["Flags"]
       27 GETTABLEKS                       R4 R4 K11 ["getFFlagAmrEnableTextDocuments"]
       29 CALL                             R3 1 1
       30 GETIMPORT                        R4 K5 [require]
       32 GETTABLEKS                       R5 R0 K8 ["Src"]
       34 GETTABLEKS                       R5 R5 K10 ["Flags"]
       36 GETTABLEKS                       R5 R5 K12 ["getFFlagAmrExperienceCreatorTypeDisableOpenUse"]
       38 CALL                             R4 1 1
       39 GETIMPORT                        R5 K5 [require]
       41 GETTABLEKS                       R6 R0 K8 ["Src"]
       43 GETTABLEKS                       R6 R6 K10 ["Flags"]
       45 GETTABLEKS                       R6 R6 K13 ["getFIntAmrShareAssetMax"]
       47 CALL                             R5 1 1
       48 GETIMPORT                        R6 K5 [require]
       50 GETTABLEKS                       R7 R0 K8 ["Src"]
       52 GETTABLEKS                       R7 R7 K14 ["Util"]
       54 GETTABLEKS                       R7 R7 K15 ["Dialogs"]
       56 GETTABLEKS                       R7 R7 K16 ["openConfirmShareOpenUse"]
       58 CALL                             R6 1 1
       59 GETIMPORT                        R7 K5 [require]
       61 GETTABLEKS                       R8 R0 K8 ["Src"]
       63 GETTABLEKS                       R8 R8 K14 ["Util"]
       65 GETTABLEKS                       R8 R8 K15 ["Dialogs"]
       67 GETTABLEKS                       R8 R8 K17 ["openQuickShare"]
       69 CALL                             R7 1 1
       70 NEWTABLE                         R8 4 0
       72 GETTABLEKS                       R9 R2 K18 ["AssetType"]
       74 GETTABLEKS                       R9 R9 K19 ["Mesh"]
       76 LOADB                            R10 1
       77 SETTABLE                         R10 R8 R9
       78 GETTABLEKS                       R9 R2 K18 ["AssetType"]
       80 GETTABLEKS                       R9 R9 K20 ["Image"]
       82 LOADB                            R10 1
       83 SETTABLE                         R10 R8 R9
       84 GETTABLEKS                       R9 R2 K18 ["AssetType"]
       86 GETTABLEKS                       R9 R9 K21 ["Decal"]
       88 LOADB                            R10 1
       89 SETTABLE                         R10 R8 R9
       90 DUPCLOSURE                       R9 K22 [PROTO_0]
       91 CAPTURE                          VAL R2
       92 DUPCLOSURE                       R10 K23 [PROTO_1]
       93 CAPTURE                          VAL R4
       94 CAPTURE                          VAL R9
       95 CAPTURE                          VAL R8
       96 DUPCLOSURE                       R11 K24 [PROTO_2]
       97 CAPTURE                          VAL R1
       98 CAPTURE                          VAL R3
       99 CAPTURE                          VAL R5
      100 DUPTABLE                         R12 K31 [{["TextKey"] = "ContextMenu", ["TextSubKey"] = "WithCollaborators", ["OnItemClicked"], ["ShouldRender"]}]
      101 DUPCLOSURE                       R13 K32 [PROTO_3]
      102 CAPTURE                          VAL R1
      103 CAPTURE                          VAL R7
      104 SETTABLEKS                       R13 R12 K29 ["OnItemClicked"]
      106 DUPCLOSURE                       R13 K33 [PROTO_4]
      107 SETTABLEKS                       R13 R12 K30 ["ShouldRender"]
      109 DUPTABLE                         R13 K36 [{["TextKey"] = "ContextMenu", ["TextSubKey"] = "OpenUse", ["OnItemClicked"], ["ShouldRender"], ["ShouldDisable"]}]
      110 DUPCLOSURE                       R14 K37 [PROTO_5]
      111 CAPTURE                          VAL R1
      112 CAPTURE                          VAL R6
      113 SETTABLEKS                       R14 R13 K29 ["OnItemClicked"]
      115 DUPCLOSURE                       R14 K38 [PROTO_6]
      116 SETTABLEKS                       R14 R13 K30 ["ShouldRender"]
      118 DUPCLOSURE                       R14 K39 [PROTO_7]
      119 CAPTURE                          VAL R1
      120 CAPTURE                          VAL R4
      121 CAPTURE                          VAL R9
      122 CAPTURE                          VAL R8
      123 SETTABLEKS                       R14 R13 K35 ["ShouldDisable"]
      125 DUPTABLE                         R14 K42 [{["TextKey"] = "ContextMenu", ["TextSubKey"] = "QuickShare", ["Children"], ["ShouldRender"], ["ShouldDisable"]}]
      126 NEWTABLE                         R15 0 2
      128 MOVE                             R16 R12
      129 MOVE                             R17 R13
      130 SETLIST                          R15 R16 2 [1]
      132 SETTABLEKS                       R15 R14 K41 ["Children"]
      134 DUPCLOSURE                       R15 K43 [PROTO_8]
      135 CAPTURE                          VAL R2
      136 SETTABLEKS                       R15 R14 K30 ["ShouldRender"]
      138 DUPCLOSURE                       R15 K44 [PROTO_9]
      139 CAPTURE                          VAL R11
      140 SETTABLEKS                       R15 R14 K35 ["ShouldDisable"]
      142 NEWTABLE                         R15 0 1
      144 MOVE                             R16 R14
      145 SETLIST                          R15 R16 1 [1]
      147 RETURN                           R15 1
