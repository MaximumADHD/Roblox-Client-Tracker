PROTO_0:
        0 GETTABLEKS                       R1 R0 K0 ["responseCode"]
        2 JUMPIFEQKN                       R1 K1 [200] ; [+7]
        4 GETUPVAL                         R1 0
        5 GETTABLEKS                       R1 R1 K2 ["reject"]
        7 MOVE                             R2 R0
        8 CALL                             R1 1 -1
        9 RETURN                           R1 -1
       10 DUPTABLE                         R1 K8 [{["FetchedAssetCount"] = 0, ["Items"], ["Creators"], ["NextPageToken"]}]
       11 NEWTABLE                         R2 0 0
       13 SETTABLEKS                       R2 R1 K5 ["Items"]
       15 NEWTABLE                         R2 0 0
       17 SETTABLEKS                       R2 R1 K6 ["Creators"]
       19 GETTABLEKS                       R2 R0 K9 ["responseBody"]
       21 GETTABLEKS                       R2 R2 K10 ["nextPageToken"]
       23 SETTABLEKS                       R2 R1 K7 ["NextPageToken"]
       25 GETTABLEKS                       R2 R0 K9 ["responseBody"]
       27 GETTABLEKS                       R2 R2 K11 ["items"]
       29 JUMPIF                           R2 ; [+2]
       30 NEWTABLE                         R2 0 0
       32 MOVE                             R3 R2
       33 LOADNIL                          R4
       34 LOADNIL                          R5
       35 FORGPREP                         R3
       36 GETTABLEKS                       R8 R7 K12 ["folderItem"]
       38 JUMPIF                           R8 ; [+31]
       39 GETTABLEKS                       R8 R1 K3 ["FetchedAssetCount"]
       41 ADDK                             R8 R8 K13 [1]
       42 SETTABLEKS                       R8 R1 K3 ["FetchedAssetCount"]
       44 GETUPVAL                         R8 1
       45 MOVE                             R9 R7
       46 GETUPVAL                         R10 2
       47 GETTABLEKS                       R10 R10 K14 ["RootScope"]
       49 GETTABLEKS                       R11 R1 K3 ["FetchedAssetCount"]
       51 CALL                             R8 3 1
       52 JUMPIFNOT                        R8 ; [+17]
       53 GETTABLEKS                       R10 R1 K5 ["Items"]
       55 FASTCALL2                        TABLE_INSERT R10 R8 ; [+4]
       57 MOVE                             R11 R8
       58 GETIMPORT                        R9 K17 [table.insert]
       60 CALL                             R9 2 0
       61 GETTABLEKS                       R9 R1 K6 ["Creators"]
       63 GETTABLEKS                       R10 R8 K18 ["Creator"]
       65 GETTABLEKS                       R10 R10 K19 ["Name"]
       67 GETTABLEKS                       R11 R8 K18 ["Creator"]
       69 SETTABLE                         R11 R9 R10
       70 FORGLOOP                         R3 2 ; [-35]
       72 RETURN                           R1 1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["CreateSearchAssetsRequest"]
        3 LOADK                            R2 K1 [""]
        4 LOADNIL                          R3
        5 DUPTABLE                         R4 K4 [{"Type", "Id"}]
        6 GETTABLEKS                       R5 R0 K5 ["RootScope"]
        8 GETTABLEKS                       R5 R5 K2 ["Type"]
       10 SETTABLEKS                       R5 R4 K2 ["Type"]
       12 GETTABLEKS                       R5 R0 K5 ["RootScope"]
       14 GETTABLEKS                       R5 R5 K3 ["Id"]
       16 SETTABLEKS                       R5 R4 K3 ["Id"]
       18 GETTABLEKS                       R5 R0 K6 ["MaxPageSize"]
       20 GETTABLEKS                       R7 R0 K7 ["PageToken"]
       22 ORK                              R6 R7 K1 [""]
       23 LOADNIL                          R7
       24 LOADNIL                          R8
       25 DUPTABLE                         R9 K10 [{"ParentFolderIds", "OrderBy"}]
       26 NEWTABLE                         R10 0 1
       28 GETTABLEKS                       R12 R0 K11 ["ScopeInfo"]
       30 GETTABLEKS                       R12 R12 K2 ["Type"]
       32 GETUPVAL                         R13 1
       33 GETTABLEKS                       R13 R13 K12 ["ScopeType"]
       35 GETTABLEKS                       R13 R13 K13 ["Folder"]
       37 JUMPIFNOTEQ                      R12 R13 ; [+10]
       39 GETTABLEKS                       R12 R0 K11 ["ScopeInfo"]
       41 GETTABLEKS                       R12 R12 K3 ["Id"]
       43 FASTCALL1                        TOSTRING R12 ; [+2]
       44 GETIMPORT                        R11 K15 [tostring]
       46 CALL                             R11 1 1
       47 JUMP                             ; [+1]
       48 LOADK                            R11 K16 ["root"]
       49 SETLIST                          R10 R11 1 [1]
       51 SETTABLEKS                       R10 R9 K8 ["ParentFolderIds"]
       53 GETTABLEKS                       R11 R0 K9 ["OrderBy"]
       55 ORK                              R10 R11 K17 ["updateTime desc"]
       56 SETTABLEKS                       R10 R9 K9 ["OrderBy"]
       58 CALL                             R1 8 1
       59 NAMECALL                         R1 R1 K18 ["makeRequest"]
       61 CALL                             R1 1 1
       62 NEWCLOSURE                       R3 P0
       63 CAPTURE                          UPVAL U2
       64 CAPTURE                          UPVAL U3
       65 CAPTURE                          VAL R0
       66 GETUPVAL                         R4 2
       67 GETTABLEKS                       R4 R4 K19 ["reject"]
       69 NAMECALL                         R1 R1 K20 ["andThen"]
       71 CALL                             R1 3 -1
       72 RETURN                           R1 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssetManagement"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Enums"]
       11 CALL                             R1 1 1
       12 GETIMPORT                        R2 K5 [require]
       14 GETTABLEKS                       R3 R0 K7 ["Networking"]
       16 GETTABLEKS                       R3 R3 K8 ["Types"]
       18 CALL                             R2 1 1
       19 GETIMPORT                        R3 K5 [require]
       21 GETTABLEKS                       R4 R0 K7 ["Networking"]
       23 GETTABLEKS                       R4 R4 K9 ["Shared"]
       25 CALL                             R3 1 1
       26 GETIMPORT                        R4 K5 [require]
       28 GETTABLEKS                       R5 R0 K8 ["Types"]
       30 CALL                             R4 1 1
       31 GETIMPORT                        R5 K5 [require]
       33 GETTABLEKS                       R6 R0 K7 ["Networking"]
       35 GETTABLEKS                       R6 R6 K10 ["Urls"]
       37 CALL                             R5 1 1
       38 GETIMPORT                        R6 K5 [require]
       40 GETTABLEKS                       R7 R0 K11 ["Utils"]
       42 GETTABLEKS                       R7 R7 K12 ["convertAssetResponseToItem"]
       44 CALL                             R6 1 1
       45 DUPCLOSURE                       R7 K13 [PROTO_1]
       46 CAPTURE                          VAL R5
       47 CAPTURE                          VAL R1
       48 CAPTURE                          VAL R3
       49 CAPTURE                          VAL R6
       50 RETURN                           R7 1
