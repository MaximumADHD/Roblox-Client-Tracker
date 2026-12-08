PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 GETUPVAL                         R3 2
        3 CALL                             R2 1 -1
        4 NAMECALL                         R0 R0 K0 ["dispatch"]
        6 CALL                             R0 -1 0
        7 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R1 0
        1 NAMECALL                         R1 R1 K0 ["GetInstalledPlugins"]
        3 CALL                             R1 1 1
        4 GETUPVAL                         R2 0
        5 NAMECALL                         R2 R2 K1 ["GetInstalledPluginIds"]
        7 CALL                             R2 1 1
        8 LENGTH                           R3 R2
        9 LOADN                            R4 0
       10 JUMPIFNOTLT                      R4 R3 ; [+20]
       12 GETUPVAL                         R5 1
       13 GETUPVAL                         R6 0
       14 GETUPVAL                         R7 2
       15 GETIMPORT                        R8 K4 [table.clone]
       17 MOVE                             R9 R2
       18 CALL                             R8 1 1
       19 MOVE                             R9 R1
       20 CALL                             R5 4 -1
       21 NAMECALL                         R3 R0 K5 ["dispatch"]
       23 CALL                             R3 -1 0
       24 GETUPVAL                         R5 3
       25 GETUPVAL                         R6 0
       26 CALL                             R5 1 -1
       27 NAMECALL                         R3 R0 K5 ["dispatch"]
       29 CALL                             R3 -1 0
       30 JUMP                             ; [+7]
       31 GETUPVAL                         R5 4
       32 NEWTABLE                         R6 0 0
       34 CALL                             R5 1 -1
       35 NAMECALL                         R3 R0 K5 ["dispatch"]
       37 CALL                             R3 -1 0
       38 GETUPVAL                         R3 5
       39 CALL                             R3 0 1
       40 JUMPIFNOT                        R3 ; [+17]
       41 GETIMPORT                        R3 K7 [require]
       43 GETUPVAL                         R4 6
       44 GETTABLEKS                       R4 R4 K8 ["Src"]
       46 GETTABLEKS                       R4 R4 K9 ["Thunks"]
       48 GETTABLEKS                       R4 R4 K10 ["GetAllFileAccessGrants"]
       50 CALL                             R3 1 1
       51 GETIMPORT                        R4 K13 [task.spawn]
       53 NEWCLOSURE                       R5 P0
       54 CAPTURE                          VAL R0
       55 CAPTURE                          VAL R3
       56 CAPTURE                          UPVAL U0
       57 CALL                             R4 1 0
       58 RETURN                           R0 0

PROTO_2:
        0 NEWCLOSURE                       R2 P0
        1 CAPTURE                          VAL R0
        2 CAPTURE                          UPVAL U0
        3 CAPTURE                          VAL R1
        4 CAPTURE                          UPVAL U1
        5 CAPTURE                          UPVAL U2
        6 CAPTURE                          UPVAL U3
        7 CAPTURE                          UPVAL U4
        8 RETURN                           R2 1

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
       16 GETIMPORT                        R2 K5 [require]
       18 GETTABLEKS                       R3 R0 K6 ["Src"]
       20 GETTABLEKS                       R3 R3 K9 ["Thunks"]
       22 GETTABLEKS                       R3 R3 K10 ["GetAllPluginPermissions"]
       24 CALL                             R2 1 1
       25 GETIMPORT                        R3 K5 [require]
       27 GETTABLEKS                       R4 R0 K6 ["Src"]
       29 GETTABLEKS                       R4 R4 K9 ["Thunks"]
       31 GETTABLEKS                       R4 R4 K11 ["MultiGetPluginInfoRequest"]
       33 CALL                             R3 1 1
       34 GETIMPORT                        R4 K5 [require]
       36 GETTABLEKS                       R5 R0 K6 ["Src"]
       38 GETTABLEKS                       R5 R5 K12 ["Actions"]
       40 GETTABLEKS                       R5 R5 K13 ["SetLoadedPluginData"]
       42 CALL                             R4 1 1
       43 DUPCLOSURE                       R5 K14 [PROTO_2]
       44 CAPTURE                          VAL R3
       45 CAPTURE                          VAL R2
       46 CAPTURE                          VAL R4
       47 CAPTURE                          VAL R1
       48 CAPTURE                          VAL R0
       49 RETURN                           R5 1
