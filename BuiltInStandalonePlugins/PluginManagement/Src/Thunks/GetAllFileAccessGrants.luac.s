PROTO_0:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["GetFileAccessGrantsAsync"]
        3 CALL                             R0 1 -1
        4 RETURN                           R0 -1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 ADDK                             R1 R1 K0 [1]
        2 SETUPVAL                         R1 0
        3 GETUPVAL                         R1 0
        4 NEWCLOSURE                       R3 P0
        5 CAPTURE                          UPVAL U1
        6 FASTPCALL                        pcall 1 ; [+2]
        7 GETIMPORT                        R2 K2 [pcall]
        9 CALL                             R2 1 2
       10 GETUPVAL                         R4 0
       11 JUMPIFEQ                         R1 R4 ; [+3]
       13 LOADB                            R4 0
       14 RETURN                           R4 1
       15 JUMPIF                           R2 ; [+26]
       16 GETIMPORT                        R4 K4 [warn]
       18 LOADK                            R5 K5 ["Failed to load plugin file access grants: %*"]
       19 MOVE                             R7 R3
       20 NAMECALL                         R5 R5 K6 ["format"]
       22 CALL                             R5 2 1
       23 CALL                             R4 1 0
       24 NAMECALL                         R4 R0 K7 ["getState"]
       26 CALL                             R4 1 1
       27 GETTABLEKS                       R4 R4 K8 ["Management"]
       29 GETTABLEKS                       R4 R4 K9 ["localPlugins"]
       31 JUMPIFNOTEQKNIL                  R4 ; [+8]
       33 GETUPVAL                         R6 2
       34 NEWTABLE                         R7 0 0
       36 CALL                             R6 1 -1
       37 NAMECALL                         R4 R0 K10 ["dispatch"]
       39 CALL                             R4 -1 0
       40 LOADB                            R4 0
       41 RETURN                           R4 1
       42 NEWTABLE                         R4 0 0
       44 MOVE                             R5 R3
       45 LOADNIL                          R6
       46 LOADNIL                          R7
       47 FORGPREP                         R5
       48 GETTABLEKS                       R11 R9 K11 ["AssetId"]
       50 FASTCALL1                        TONUMBER R11 ; [+2]
       51 GETIMPORT                        R10 K13 [tonumber]
       53 CALL                             R10 1 1
       54 GETUPVAL                         R11 3
       55 GETTABLEKS                       R11 R11 K14 ["LOCAL_PLUGIN_ASSET_ID"]
       57 JUMPIFNOTEQ                      R10 R11 ; [+17]
       59 GETTABLEKS                       R10 R9 K15 ["PluginId"]
       61 DUPTABLE                         R11 K20 [{["pluginId"], ["name"], ["description"] = ""}]
       62 GETTABLEKS                       R12 R9 K15 ["PluginId"]
       64 SETTABLEKS                       R12 R11 K16 ["pluginId"]
       66 GETUPVAL                         R12 4
       67 GETTABLEKS                       R12 R12 K21 ["getName"]
       69 GETTABLEKS                       R13 R9 K15 ["PluginId"]
       71 CALL                             R12 1 1
       72 SETTABLEKS                       R12 R11 K17 ["name"]
       74 SETTABLE                         R11 R4 R10
       75 FORGLOOP                         R5 2 ; [-28]
       77 GETUPVAL                         R7 5
       78 MOVE                             R8 R3
       79 CALL                             R7 1 -1
       80 NAMECALL                         R5 R0 K10 ["dispatch"]
       82 CALL                             R5 -1 0
       83 GETUPVAL                         R7 2
       84 MOVE                             R8 R4
       85 CALL                             R7 1 -1
       86 NAMECALL                         R5 R0 K10 ["dispatch"]
       88 CALL                             R5 -1 0
       89 LOADB                            R5 1
       90 RETURN                           R5 1

PROTO_2:
        0 NEWCLOSURE                       R1 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          VAL R0
        3 CAPTURE                          UPVAL U1
        4 CAPTURE                          UPVAL U2
        5 CAPTURE                          UPVAL U3
        6 CAPTURE                          UPVAL U4
        7 RETURN                           R1 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETIMPORT                        R1 K4 [require]
       11 GETTABLEKS                       R2 R0 K5 ["Src"]
       13 GETTABLEKS                       R2 R2 K6 ["Actions"]
       15 GETTABLEKS                       R2 R2 K7 ["SetAllFileAccessGrants"]
       17 CALL                             R1 1 1
       18 GETIMPORT                        R2 K4 [require]
       20 GETTABLEKS                       R3 R0 K5 ["Src"]
       22 GETTABLEKS                       R3 R3 K6 ["Actions"]
       24 GETTABLEKS                       R3 R3 K8 ["SetLoadedLocalPluginData"]
       26 CALL                             R2 1 1
       27 GETIMPORT                        R3 K4 [require]
       29 GETTABLEKS                       R4 R0 K5 ["Src"]
       31 GETTABLEKS                       R4 R4 K9 ["Util"]
       33 GETTABLEKS                       R4 R4 K10 ["Constants"]
       35 CALL                             R3 1 1
       36 GETIMPORT                        R4 K4 [require]
       38 GETTABLEKS                       R5 R0 K5 ["Src"]
       40 GETTABLEKS                       R5 R5 K9 ["Util"]
       42 GETTABLEKS                       R5 R5 K11 ["Types"]
       44 CALL                             R4 1 1
       45 GETIMPORT                        R5 K4 [require]
       47 GETTABLEKS                       R6 R0 K5 ["Src"]
       49 GETTABLEKS                       R6 R6 K9 ["Util"]
       51 GETTABLEKS                       R6 R6 K12 ["getLocalPluginPath"]
       53 CALL                             R5 1 1
       54 LOADN                            R6 0
       55 NEWCLOSURE                       R7 P0
       56 CAPTURE                          REF R6
       57 CAPTURE                          VAL R2
       58 CAPTURE                          VAL R3
       59 CAPTURE                          VAL R5
       60 CAPTURE                          VAL R1
       61 CLOSEUPVALS                      R6
       62 RETURN                           R7 1
