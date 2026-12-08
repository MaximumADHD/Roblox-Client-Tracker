PROTO_0:
        0 DUPTABLE                         R0 K3 [{"_fileAccessGrants", "_permissions", "PermissionsChanged"}]
        1 NEWTABLE                         R1 0 0
        3 SETTABLEKS                       R1 R0 K0 ["_fileAccessGrants"]
        5 NEWTABLE                         R1 0 0
        7 SETTABLEKS                       R1 R0 K1 ["_permissions"]
        9 GETUPVAL                         R1 0
       10 GETTABLEKS                       R1 R1 K4 ["new"]
       12 CALL                             R1 0 1
       13 SETTABLEKS                       R1 R0 K2 ["PermissionsChanged"]
       15 GETUPVAL                         R3 1
       16 FASTCALL2                        SETMETATABLE R0 R3 ; [+4]
       18 MOVE                             R2 R0
       19 GETIMPORT                        R1 K6 [setmetatable]
       21 CALL                             R1 2 1
       22 RETURN                           R1 1

PROTO_1:
        0 GETTABLEKS                       R1 R0 K0 ["PermissionsChanged"]
        2 NAMECALL                         R1 R1 K1 ["Destroy"]
        4 CALL                             R1 1 0
        5 RETURN                           R0 0

PROTO_2:
        0 GETTABLEKS                       R3 R0 K0 ["_permissions"]
        2 GETTABLE                         R2 R3 R1
        3 JUMPIF                           R2 ; [+2]
        4 NEWTABLE                         R2 0 0
        6 RETURN                           R2 1

PROTO_3:
        0 RETURN                           R0 0

PROTO_4:
        0 GETTABLEKS                       R1 R0 K0 ["_fileAccessGrants"]
        2 RETURN                           R1 1

PROTO_5:
        0 LOADB                            R3 0
        1 GETTABLEKS                       R7 R0 K0 ["_fileAccessGrants"]
        3 LENGTH                           R6 R7
        4 LOADN                            R4 1
        5 LOADN                            R5 -1
        6 FORNPREP                         R4
        7 GETTABLEKS                       R8 R0 K0 ["_fileAccessGrants"]
        9 GETTABLE                         R7 R8 R6
       10 GETTABLEKS                       R8 R7 K1 ["PluginId"]
       12 JUMPIFNOTEQ                      R8 R1 ; [+12]
       14 GETTABLEKS                       R8 R7 K2 ["Path"]
       16 JUMPIFNOTEQ                      R8 R2 ; [+8]
       18 GETIMPORT                        R8 K5 [table.remove]
       20 GETTABLEKS                       R9 R0 K0 ["_fileAccessGrants"]
       22 MOVE                             R10 R6
       23 CALL                             R8 2 0
       24 LOADB                            R3 1
       25 FORNLOOP                         R4
       26 RETURN                           R3 1

PROTO_6:
        0 GETTABLEKS                       R3 R0 K0 ["_permissions"]
        2 FASTCALL1                        TOSTRING R1 ; [+3]
        3 MOVE                             R5 R1
        4 GETIMPORT                        R4 K2 [tostring]
        6 CALL                             R4 1 1
        7 SETTABLE                         R2 R3 R4
        8 RETURN                           R0 0

PROTO_7:
        0 SETTABLEKS                       R1 R0 K0 ["_fileAccessGrants"]
        2 RETURN                           R0 0

PROTO_8:
        0 GETTABLEKS                       R1 R0 K0 ["PermissionsChanged"]
        2 NAMECALL                         R1 R1 K1 ["Fire"]
        4 CALL                             R1 1 0
        5 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETTABLEKS                       R0 R0 K2 ["Parent"]
       11 GETIMPORT                        R1 K4 [require]
       13 GETTABLEKS                       R2 R0 K5 ["Packages"]
       15 GETTABLEKS                       R2 R2 K6 ["Signal"]
       17 CALL                             R1 1 1
       18 GETIMPORT                        R2 K4 [require]
       20 GETTABLEKS                       R3 R0 K7 ["Src"]
       22 GETTABLEKS                       R3 R3 K8 ["Util"]
       24 GETTABLEKS                       R3 R3 K9 ["Types"]
       26 CALL                             R2 1 1
       27 NEWTABLE                         R3 16 0
       29 SETTABLEKS                       R3 R3 K10 ["__index"]
       31 DUPCLOSURE                       R4 K11 [PROTO_0]
       32 CAPTURE                          VAL R1
       33 CAPTURE                          VAL R3
       34 SETTABLEKS                       R4 R3 K12 ["new"]
       36 DUPCLOSURE                       R4 K13 [PROTO_1]
       37 SETTABLEKS                       R4 R3 K14 ["Destroy"]
       39 DUPCLOSURE                       R4 K15 [PROTO_2]
       40 SETTABLEKS                       R4 R3 K16 ["GetPermissions"]
       42 DUPCLOSURE                       R4 K17 [PROTO_3]
       43 SETTABLEKS                       R4 R3 K18 ["SetPermissions"]
       45 DUPCLOSURE                       R4 K19 [PROTO_4]
       46 SETTABLEKS                       R4 R3 K20 ["GetFileAccessGrantsAsync"]
       48 DUPCLOSURE                       R4 K21 [PROTO_5]
       49 SETTABLEKS                       R4 R3 K22 ["RemoveFileAccessGrantAsync"]
       51 DUPCLOSURE                       R4 K23 [PROTO_6]
       52 SETTABLEKS                       R4 R3 K24 ["setMockPermissions"]
       54 DUPCLOSURE                       R4 K25 [PROTO_7]
       55 SETTABLEKS                       R4 R3 K26 ["setMockFileAccessGrants"]
       57 DUPCLOSURE                       R4 K27 [PROTO_8]
       58 SETTABLEKS                       R4 R3 K28 ["firePermissionsChanged"]
       60 RETURN                           R3 1
