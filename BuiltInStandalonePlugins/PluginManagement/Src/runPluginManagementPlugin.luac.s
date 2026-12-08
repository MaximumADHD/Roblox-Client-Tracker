PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 GETUPVAL                         R3 2
        3 GETUPVAL                         R4 3
        4 NAMECALL                         R4 R4 K0 ["get"]
        6 CALL                             R4 1 -1
        7 CALL                             R2 -1 -1
        8 NAMECALL                         R0 R0 K1 ["dispatch"]
       10 CALL                             R0 -1 0
       11 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 GETUPVAL                         R3 2
        3 CALL                             R2 1 -1
        4 NAMECALL                         R0 R0 K0 ["dispatch"]
        6 CALL                             R0 -1 0
        7 GETUPVAL                         R0 0
        8 GETUPVAL                         R2 3
        9 GETUPVAL                         R3 2
       10 CALL                             R2 1 -1
       11 NAMECALL                         R0 R0 K0 ["dispatch"]
       13 CALL                             R0 -1 0
       14 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+6]
        2 GETUPVAL                         R0 0
        3 NAMECALL                         R0 R0 K0 ["Disconnect"]
        5 CALL                             R0 1 0
        6 LOADNIL                          R0
        7 SETUPVAL                         R0 0
        8 GETUPVAL                         R0 1
        9 JUMPIFNOT                        R0 ; [+6]
       10 GETUPVAL                         R0 1
       11 NAMECALL                         R0 R0 K0 ["Disconnect"]
       13 CALL                             R0 1 0
       14 LOADNIL                          R0
       15 SETUPVAL                         R0 1
       16 GETUPVAL                         R0 2
       17 JUMPIFNOT                        R0 ; [+7]
       18 GETUPVAL                         R0 3
       19 GETTABLEKS                       R0 R0 K1 ["unmount"]
       21 GETUPVAL                         R1 2
       22 CALL                             R0 1 0
       23 LOADNIL                          R0
       24 SETUPVAL                         R0 2
       25 RETURN                           R0 0

PROTO_3:
        0 GETIMPORT                        R8 K1 [require]
        2 GETUPVAL                         R9 0
        3 GETTABLEKS                       R9 R9 K2 ["Packages"]
        5 GETTABLEKS                       R9 R9 K3 ["Roact"]
        7 CALL                             R8 1 1
        8 GETIMPORT                        R9 K1 [require]
       10 GETUPVAL                         R10 0
       11 GETTABLEKS                       R10 R10 K4 ["Src"]
       13 GETTABLEKS                       R10 R10 K5 ["Components"]
       15 GETTABLEKS                       R10 R10 K6 ["ManagementApp"]
       17 CALL                             R9 1 1
       18 GETIMPORT                        R10 K1 [require]
       20 GETUPVAL                         R11 0
       21 GETTABLEKS                       R11 R11 K4 ["Src"]
       23 GETTABLEKS                       R11 R11 K7 ["Thunks"]
       25 GETTABLEKS                       R11 R11 K8 ["RefreshPlugins"]
       27 CALL                             R10 1 1
       28 LOADNIL                          R11
       29 GETTABLEKS                       R12 R6 K9 ["InstalledPluginsChanged"]
       31 NEWCLOSURE                       R14 P0
       32 CAPTURE                          VAL R1
       33 CAPTURE                          VAL R10
       34 CAPTURE                          VAL R6
       35 CAPTURE                          VAL R4
       36 NAMECALL                         R12 R12 K10 ["Connect"]
       38 CALL                             R12 2 1
       39 LOADNIL                          R13
       40 GETUPVAL                         R14 1
       41 CALL                             R14 0 1
       42 JUMPIFNOT                        R14 ; [+31]
       43 GETIMPORT                        R14 K1 [require]
       45 GETUPVAL                         R15 0
       46 GETTABLEKS                       R15 R15 K4 ["Src"]
       48 GETTABLEKS                       R15 R15 K7 ["Thunks"]
       50 GETTABLEKS                       R15 R15 K11 ["GetAllFileAccessGrants"]
       52 CALL                             R14 1 1
       53 GETIMPORT                        R15 K1 [require]
       55 GETUPVAL                         R16 0
       56 GETTABLEKS                       R16 R16 K4 ["Src"]
       58 GETTABLEKS                       R16 R16 K7 ["Thunks"]
       60 GETTABLEKS                       R16 R16 K12 ["GetAllPluginPermissions"]
       62 CALL                             R15 1 1
       63 GETTABLEKS                       R16 R6 K13 ["PermissionsChanged"]
       65 NEWCLOSURE                       R18 P1
       66 CAPTURE                          VAL R1
       67 CAPTURE                          VAL R15
       68 CAPTURE                          VAL R6
       69 CAPTURE                          VAL R14
       70 NAMECALL                         R16 R16 K10 ["Connect"]
       72 CALL                             R16 2 1
       73 MOVE                             R13 R16
       74 GETTABLEKS                       R14 R0 K14 ["Unloading"]
       76 NEWCLOSURE                       R16 P2
       77 CAPTURE                          REF R12
       78 CAPTURE                          REF R13
       79 CAPTURE                          REF R11
       80 CAPTURE                          VAL R8
       81 NAMECALL                         R14 R14 K10 ["Connect"]
       83 CALL                             R14 2 0
       84 GETTABLEKS                       R14 R8 K15 ["createElement"]
       86 MOVE                             R15 R9
       87 DUPTABLE                         R16 K24 [{"plugin", "store", "theme", "localization", "api", "analytics", "pluginManagementApi", "PluginLoaderContext"}]
       88 SETTABLEKS                       R0 R16 K16 ["plugin"]
       90 SETTABLEKS                       R1 R16 K17 ["store"]
       92 SETTABLEKS                       R2 R16 K18 ["theme"]
       94 SETTABLEKS                       R3 R16 K19 ["localization"]
       96 SETTABLEKS                       R4 R16 K20 ["api"]
       98 SETTABLEKS                       R5 R16 K21 ["analytics"]
      100 SETTABLEKS                       R6 R16 K22 ["pluginManagementApi"]
      102 SETTABLEKS                       R7 R16 K23 ["PluginLoaderContext"]
      104 CALL                             R14 2 1
      105 GETTABLEKS                       R15 R8 K25 ["mount"]
      107 MOVE                             R16 R14
      108 CALL                             R15 1 1
      109 MOVE                             R11 R15
      110 CLOSEUPVALS                      R11
      111 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["PluginManagement"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Src"]
       11 GETTABLEKS                       R2 R2 K7 ["Flags"]
       13 GETTABLEKS                       R2 R2 K8 ["getFFlagVirtualFileSystem"]
       15 CALL                             R1 1 1
       16 DUPCLOSURE                       R2 K9 [PROTO_3]
       17 CAPTURE                          VAL R0
       18 CAPTURE                          VAL R1
       19 RETURN                           R2 1
