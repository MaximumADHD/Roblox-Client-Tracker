PROTO_0:
        0 DUPTABLE                         R0 K8 [{[1], ["NextPageToken"] = "", ["FetchProgress"] = 0, ["Loading"] = False, ["PendingRequestChains"] = 0}]
        1 NEWTABLE                         R1 0 0
        3 SETTABLEKS                       R1 R0 K0 ["PathIndexMap"]
        5 RETURN                           R0 1

PROTO_1:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["AssetType"]
        3 GETTABLEKS                       R2 R2 K1 ["Folder"]
        5 JUMPIFNOTEQ                      R0 R2 ; [+3]
        7 LOADB                            R2 0
        8 RETURN                           R2 1
        9 GETUPVAL                         R2 0
       10 GETTABLEKS                       R2 R2 K0 ["AssetType"]
       12 GETTABLEKS                       R2 R2 K2 ["Place"]
       14 JUMPIFNOTEQ                      R0 R2 ; [+12]
       16 GETUPVAL                         R4 0
       17 GETTABLEKS                       R4 R4 K0 ["AssetType"]
       19 GETTABLEKS                       R4 R4 K2 ["Place"]
       21 GETTABLE                         R3 R1 R4
       22 JUMPIFEQKB                       R3 TRUE ; [+2]
       24 LOADB                            R2 0 +1
       25 LOADB                            R2 1
       26 RETURN                           R2 1
       27 LOADB                            R2 1
       28 GETIMPORT                        R3 K4 [next]
       30 MOVE                             R4 R1
       31 CALL                             R3 1 1
       32 JUMPIFEQKNIL                     R3 ; [+6]
       34 GETTABLE                         R3 R1 R0
       35 JUMPIFEQKB                       R3 TRUE ; [+2]
       37 LOADB                            R2 0 +1
       38 LOADB                            R2 1
       39 RETURN                           R2 1

PROTO_2:
        0 JUMPIFNOTEQKNIL                  R0 ; [+5]
        2 GETUPVAL                         R2 0
        3 GETTABLEKS                       R2 R2 K0 ["None"]
        5 JUMP                             ; [+1]
        6 MOVE                             R2 R0
        7 JUMPIFNOTEQKNIL                  R1 ; [+5]
        9 GETUPVAL                         R3 0
       10 GETTABLEKS                       R3 R3 K0 ["None"]
       12 JUMP                             ; [+1]
       13 MOVE                             R3 R1
       14 GETUPVAL                         R4 0
       15 GETTABLEKS                       R4 R4 K1 ["shallowEqual"]
       17 MOVE                             R5 R2
       18 MOVE                             R6 R3
       19 CALL                             R4 2 -1
       20 RETURN                           R4 -1

PROTO_3:
        0 NEWTABLE                         R3 8 0
        2 GETUPVAL                         R4 0
        3 FASTCALL2                        SETMETATABLE R3 R4 ; [+3]
        5 GETIMPORT                        R2 K1 [setmetatable]
        7 CALL                             R2 2 1
        8 ORK                              R3 R0 K2 [100]
        9 SETTABLEKS                       R3 R2 K3 ["_maxScopesCached"]
       11 MOVE                             R3 R1
       12 JUMPIF                           R3 ; [+3]
       13 GETUPVAL                         R3 1
       14 GETTABLEKS                       R3 R3 K4 ["ItemFetchMax"]
       16 SETTABLEKS                       R3 R2 K5 ["_maxItems"]
       18 NEWTABLE                         R3 0 0
       20 SETTABLEKS                       R3 R2 K6 ["_indexMap"]
       22 NEWTABLE                         R3 0 0
       24 SETTABLEKS                       R3 R2 K7 ["_scopeQueue"]
       26 GETTABLEKS                       R3 R2 K6 ["_indexMap"]
       28 GETUPVAL                         R4 1
       29 GETTABLEKS                       R4 R4 K8 ["RecentUploads"]
       31 GETTABLEKS                       R4 R4 K9 ["Uid"]
       33 DUPTABLE                         R5 K18 [{["PathIndexMap"], ["NextPageToken"] = "", ["FetchProgress"] = 0, ["Loading"] = False, ["PendingRequestChains"] = 0}]
       34 NEWTABLE                         R6 0 0
       36 SETTABLEKS                       R6 R5 K10 ["PathIndexMap"]
       38 SETTABLE                         R5 R3 R4
       39 NEWTABLE                         R3 0 0
       41 SETTABLEKS                       R3 R2 K19 ["_recentHistory"]
       43 NEWTABLE                         R3 0 0
       45 GETUPVAL                         R4 2
       46 GETTABLEKS                       R4 R4 K20 ["asList"]
       48 GETUPVAL                         R5 2
       49 GETTABLEKS                       R5 R5 K21 ["AssetInfoField"]
       51 CALL                             R4 1 3
       52 FORGPREP                         R4
       53 NEWTABLE                         R9 0 0
       55 SETTABLE                         R9 R3 R8
       56 FORGLOOP                         R4 2 ; [-4]
       58 SETTABLEKS                       R3 R2 K22 ["_dataArrays"]
       60 GETUPVAL                         R4 3
       61 GETTABLEKS                       R4 R4 K23 ["new"]
       63 CALL                             R4 0 1
       64 SETTABLEKS                       R4 R2 K24 ["OnItemChanged"]
       66 RETURN                           R2 1

PROTO_4:
        0 GETTABLEKS                       R2 R0 K0 ["_indexMap"]
        2 GETUPVAL                         R3 0
        3 GETTABLEKS                       R3 R3 K1 ["RecentUploads"]
        5 GETTABLEKS                       R3 R3 K2 ["Uid"]
        7 GETTABLE                         R1 R2 R3
        8 NEWTABLE                         R2 0 0
       10 SETTABLEKS                       R2 R0 K0 ["_indexMap"]
       12 GETTABLEKS                       R2 R0 K0 ["_indexMap"]
       14 GETUPVAL                         R3 0
       15 GETTABLEKS                       R3 R3 K1 ["RecentUploads"]
       17 GETTABLEKS                       R3 R3 K2 ["Uid"]
       19 SETTABLE                         R1 R2 R3
       20 NEWTABLE                         R2 0 0
       22 GETUPVAL                         R3 1
       23 GETTABLEKS                       R3 R3 K3 ["asList"]
       25 GETUPVAL                         R4 1
       26 GETTABLEKS                       R4 R4 K4 ["AssetInfoField"]
       28 CALL                             R3 1 3
       29 FORGPREP                         R3
       30 NEWTABLE                         R8 0 0
       32 SETTABLE                         R8 R2 R7
       33 FORGLOOP                         R3 2 ; [-4]
       35 GETTABLEKS                       R3 R1 K5 ["PathIndexMap"]
       37 LOADN                            R4 1
       38 MOVE                             R5 R3
       39 LOADNIL                          R6
       40 LOADNIL                          R7
       41 FORGPREP                         R5
       42 GETUPVAL                         R10 1
       43 GETTABLEKS                       R10 R10 K3 ["asList"]
       45 GETUPVAL                         R11 1
       46 GETTABLEKS                       R11 R11 K4 ["AssetInfoField"]
       48 CALL                             R10 1 3
       49 FORGPREP                         R10
       50 GETTABLE                         R16 R2 R14
       51 GETTABLEKS                       R19 R0 K6 ["_dataArrays"]
       53 GETTABLE                         R18 R19 R14
       54 GETTABLE                         R17 R18 R9
       55 FASTCALL2                        TABLE_INSERT R16 R17 ; [+3]
       57 GETIMPORT                        R15 K9 [table.insert]
       59 CALL                             R15 2 0
       60 FORGLOOP                         R10 2 ; [-11]
       62 SETTABLE                         R4 R3 R8
       63 ADDK                             R4 R4 K10 [1]
       64 FORGLOOP                         R5 2 ; [-23]
       66 NEWTABLE                         R5 0 0
       68 SETTABLEKS                       R5 R0 K11 ["_scopeQueue"]
       70 SETTABLEKS                       R2 R0 K6 ["_dataArrays"]
       72 RETURN                           R0 0

PROTO_5:
        0 MOVE                             R7 R1
        1 MOVE                             R8 R2
        2 NAMECALL                         R5 R0 K0 ["_getItemIndex"]
        4 CALL                             R5 3 1
        5 JUMPIF                           R5 ; [+1]
        6 RETURN                           R0 0
        7 GETUPVAL                         R6 0
        8 CALL                             R6 0 1
        9 GETTABLEKS                       R8 R0 K1 ["_dataArrays"]
       11 GETTABLE                         R7 R8 R3
       12 JUMPIFNOT                        R6 ; [+24]
       13 GETTABLE                         R9 R7 R5
       14 JUMPIFNOTEQKNIL                  R9 ; [+5]
       16 GETUPVAL                         R10 1
       17 GETTABLEKS                       R10 R10 K2 ["None"]
       19 JUMP                             ; [+1]
       20 MOVE                             R10 R9
       21 JUMPIFNOTEQKNIL                  R4 ; [+5]
       23 GETUPVAL                         R11 1
       24 GETTABLEKS                       R11 R11 K2 ["None"]
       26 JUMP                             ; [+1]
       27 MOVE                             R11 R4
       28 GETUPVAL                         R12 1
       29 GETTABLEKS                       R12 R12 K3 ["shallowEqual"]
       31 MOVE                             R13 R10
       32 MOVE                             R14 R11
       33 CALL                             R12 2 1
       34 MOVE                             R8 R12
       35 JUMPIFNOT                        R8 ; [+1]
       36 RETURN                           R0 0
       37 SETTABLE                         R4 R7 R5
       38 JUMPIFNOT                        R6 ; [+7]
       39 GETTABLEKS                       R8 R0 K4 ["OnItemChanged"]
       41 MOVE                             R10 R1
       42 MOVE                             R11 R2
       43 NAMECALL                         R8 R8 K5 ["Fire"]
       45 CALL                             R8 3 0
       46 RETURN                           R0 0

PROTO_6:
        0 GETTABLEKS                       R2 R0 K0 ["_dataArrays"]
        2 GETTABLEKS                       R2 R2 K1 ["AssetId"]
        4 LENGTH                           R1 R2
        5 RETURN                           R1 1

PROTO_7:
        0 GETTABLEKS                       R1 R0 K0 ["_maxItems"]
        2 RETURN                           R1 1

PROTO_8:
        0 GETTABLEKS                       R3 R0 K0 ["_indexMap"]
        2 GETTABLE                         R2 R3 R1
        3 JUMPIF                           R2 ; [+2]
        4 LOADN                            R3 0
        5 RETURN                           R3 1
        6 GETUPVAL                         R3 0
        7 GETTABLEKS                       R3 R3 K1 ["count"]
        9 GETTABLEKS                       R4 R2 K2 ["PathIndexMap"]
       11 CALL                             R3 1 -1
       12 RETURN                           R3 -1

PROTO_9:
        0 GETTABLEKS                       R5 R0 K0 ["_indexMap"]
        2 GETTABLE                         R4 R5 R1
        3 JUMPIF                           R4 ; [+2]
        4 LOADB                            R5 0
        5 RETURN                           R5 1
        6 GETTABLEKS                       R6 R0 K1 ["_dataArrays"]
        8 GETTABLE                         R5 R6 R2
        9 GETTABLEKS                       R6 R4 K2 ["PathIndexMap"]
       11 LOADNIL                          R7
       12 LOADNIL                          R8
       13 FORGPREP                         R6
       14 GETTABLE                         R11 R5 R10
       15 JUMPIFNOTEQ                      R11 R3 ; [+3]
       17 LOADB                            R11 1
       18 RETURN                           R11 1
       19 FORGLOOP                         R6 2 ; [-6]
       21 LOADB                            R6 0
       22 RETURN                           R6 1

PROTO_10:
        0 MOVE                             R4 R1
        1 NAMECALL                         R2 R0 K0 ["getScopeItemCount"]
        3 CALL                             R2 2 1
        4 GETTABLEKS                       R5 R0 K1 ["_maxItems"]
        6 GETUPVAL                         R6 0
        7 GETTABLEKS                       R6 R6 K2 ["InitialScopeFetchLimit"]
        9 FASTCALL2                        MATH_MIN R5 R6 ; [+3]
       11 GETIMPORT                        R4 K5 [math.min]
       13 CALL                             R4 2 1
       14 DIV                              R3 R2 R4
       15 RETURN                           R3 1

PROTO_11:
        0 GETTABLEKS                       R4 R0 K0 ["_dataArrays"]
        2 GETTABLE                         R3 R4 R1
        3 NEWTABLE                         R4 0 0
        5 GETTABLEKS                       R5 R0 K1 ["_indexMap"]
        7 LOADNIL                          R6
        8 LOADNIL                          R7
        9 FORGPREP                         R5
       10 GETTABLEKS                       R10 R9 K2 ["PathIndexMap"]
       12 LOADNIL                          R11
       13 LOADNIL                          R12
       14 FORGPREP                         R10
       15 GETTABLE                         R15 R3 R14
       16 JUMPIFNOTEQ                      R15 R2 ; [+13]
       18 GETTABLE                         R15 R4 R8
       19 JUMPIF                           R15 ; [+3]
       20 NEWTABLE                         R15 0 0
       22 SETTABLE                         R15 R4 R8
       23 FASTCALL2                        TABLE_INSERT R15 R13 ; [+5]
       25 MOVE                             R17 R15
       26 MOVE                             R18 R13
       27 GETIMPORT                        R16 K5 [table.insert]
       29 CALL                             R16 2 0
       30 FORGLOOP                         R10 2 ; [-16]
       32 FORGLOOP                         R5 2 ; [-23]
       34 RETURN                           R4 1

PROTO_12:
        0 GETTABLEKS                       R5 R0 K0 ["_indexMap"]
        2 GETTABLE                         R4 R5 R1
        3 JUMPIF                           R4 ; [+2]
        4 LOADNIL                          R5
        5 RETURN                           R5 1
        6 GETTABLEKS                       R5 R4 K1 ["PathIndexMap"]
        8 GETTABLE                         R6 R5 R2
        9 GETTABLEKS                       R9 R0 K2 ["_dataArrays"]
       11 GETTABLE                         R8 R9 R3
       12 GETTABLE                         R7 R8 R6
       13 GETUPVAL                         R8 0
       14 GETTABLEKS                       R8 R8 K3 ["None"]
       16 JUMPIFNOTEQ                      R7 R8 ; [+3]
       18 LOADNIL                          R8
       19 RETURN                           R8 1
       20 RETURN                           R7 1

PROTO_13:
        0 GETTABLEKS                       R5 R0 K0 ["_indexMap"]
        2 GETTABLE                         R4 R5 R2
        3 GETTABLEKS                       R6 R0 K0 ["_indexMap"]
        5 GETTABLE                         R5 R6 R1
        6 JUMPIF                           R5 ; [+1]
        7 RETURN                           R0 0
        8 GETTABLEKS                       R7 R5 K1 ["PathIndexMap"]
       10 GETTABLE                         R6 R7 R3
       11 GETTABLEKS                       R7 R5 K1 ["PathIndexMap"]
       13 LOADNIL                          R8
       14 SETTABLE                         R8 R7 R3
       15 JUMPIFNOT                        R4 ; [+3]
       16 GETTABLEKS                       R7 R4 K1 ["PathIndexMap"]
       18 SETTABLE                         R6 R7 R3
       19 RETURN                           R0 0

PROTO_14:
        0 NEWTABLE                         R2 0 0
        2 GETUPVAL                         R3 0
        3 GETTABLEKS                       R3 R3 K0 ["asList"]
        5 GETUPVAL                         R4 0
        6 GETTABLEKS                       R4 R4 K1 ["AssetInfoField"]
        8 CALL                             R3 1 3
        9 FORGPREP                         R3
       10 GETTABLEKS                       R10 R0 K2 ["_dataArrays"]
       12 GETTABLE                         R9 R10 R7
       13 GETTABLE                         R8 R9 R1
       14 GETUPVAL                         R9 1
       15 GETTABLEKS                       R9 R9 K3 ["None"]
       17 JUMPIFNOTEQ                      R8 R9 ; [+2]
       19 LOADNIL                          R8
       20 SETTABLE                         R8 R2 R7
       21 FORGLOOP                         R3 2 ; [-12]
       23 RETURN                           R2 1

PROTO_15:
        0 GETTABLEKS                       R4 R0 K0 ["_indexMap"]
        2 GETTABLE                         R3 R4 R2
        3 LOADB                            R4 0
        4 JUMPIFEQKNIL                     R3 ; [+8]
        6 GETTABLEKS                       R6 R3 K1 ["PathIndexMap"]
        8 GETTABLE                         R5 R6 R1
        9 JUMPIFNOTEQKNIL                  R5 ; [+2]
       11 LOADB                            R4 0 +1
       12 LOADB                            R4 1
       13 RETURN                           R4 1

PROTO_16:
        0 GETTABLEKS                       R5 R0 K0 ["_indexMap"]
        2 GETTABLE                         R4 R5 R1
        3 JUMPIF                           R4 ; [+3]
        4 NEWTABLE                         R5 0 0
        6 RETURN                           R5 1
        7 GETTABLEKS                       R5 R4 K1 ["PathIndexMap"]
        9 NEWTABLE                         R6 0 0
       11 MOVE                             R7 R2
       12 LOADNIL                          R8
       13 LOADNIL                          R9
       14 FORGPREP                         R7
       15 GETTABLE                         R12 R5 R11
       16 GETTABLEKS                       R15 R0 K2 ["_dataArrays"]
       18 GETTABLE                         R14 R15 R3
       19 GETTABLE                         R13 R14 R12
       20 FASTCALL2                        TABLE_INSERT R6 R13 ; [+5]
       22 MOVE                             R15 R6
       23 MOVE                             R16 R13
       24 GETIMPORT                        R14 K5 [table.insert]
       26 CALL                             R14 2 0
       27 FORGLOOP                         R7 2 ; [-13]
       29 RETURN                           R6 1

PROTO_17:
        0 GETTABLEKS                       R4 R0 K0 ["_indexMap"]
        2 GETTABLE                         R3 R4 R1
        3 JUMPIF                           R3 ; [+2]
        4 LOADNIL                          R4
        5 RETURN                           R4 1
        6 GETTABLEKS                       R4 R3 K1 ["PathIndexMap"]
        8 GETTABLE                         R5 R4 R2
        9 RETURN                           R5 1

PROTO_18:
        0 MOVE                             R5 R1
        1 MOVE                             R6 R2
        2 NAMECALL                         R3 R0 K0 ["_getItemIndex"]
        4 CALL                             R3 3 1
        5 JUMPIF                           R3 ; [+2]
        6 LOADNIL                          R4
        7 RETURN                           R4 1
        8 MOVE                             R6 R3
        9 NAMECALL                         R4 R0 K1 ["_getItemAtIndex"]
       11 CALL                             R4 2 -1
       12 RETURN                           R4 -1

PROTO_19:
        0 GETUPVAL                         R4 0
        1 CALL                             R4 0 1
        2 LOADB                            R5 0
        3 GETUPVAL                         R6 1
        4 GETTABLEKS                       R6 R6 K0 ["asList"]
        6 GETUPVAL                         R7 1
        7 GETTABLEKS                       R7 R7 K1 ["AssetInfoField"]
        9 CALL                             R6 1 3
       10 FORGPREP                         R6
       11 GETTABLE                         R12 R2 R10
       12 JUMPIFEQKNIL                     R12 ; [+3]
       14 GETTABLE                         R11 R2 R10
       15 JUMP                             ; [+3]
       16 GETUPVAL                         R11 2
       17 GETTABLEKS                       R11 R11 K2 ["None"]
       19 GETTABLEKS                       R13 R0 K3 ["_dataArrays"]
       21 GETTABLE                         R12 R13 R10
       22 JUMPIFNOT                        R4 ; [+24]
       23 JUMPIF                           R5 ; [+23]
       24 GETTABLE                         R14 R12 R1
       25 JUMPIFNOTEQKNIL                  R14 ; [+5]
       27 GETUPVAL                         R15 2
       28 GETTABLEKS                       R15 R15 K2 ["None"]
       30 JUMP                             ; [+1]
       31 MOVE                             R15 R14
       32 JUMPIFNOTEQKNIL                  R11 ; [+5]
       34 GETUPVAL                         R16 2
       35 GETTABLEKS                       R16 R16 K2 ["None"]
       37 JUMP                             ; [+1]
       38 MOVE                             R16 R11
       39 GETUPVAL                         R17 2
       40 GETTABLEKS                       R17 R17 K4 ["shallowEqual"]
       42 MOVE                             R18 R15
       43 MOVE                             R19 R16
       44 CALL                             R17 2 1
       45 MOVE                             R13 R17
       46 NOT                              R5 R13
       47 SETTABLE                         R11 R12 R1
       48 FORGLOOP                         R6 2 ; [-38]
       50 JUMPIFNOT                        R5 ; [+8]
       51 GETTABLEKS                       R6 R0 K5 ["OnItemChanged"]
       53 MOVE                             R8 R3
       54 GETTABLEKS                       R9 R2 K6 ["Path"]
       56 NAMECALL                         R6 R6 K7 ["Fire"]
       58 CALL                             R6 3 0
       59 RETURN                           R0 0

PROTO_20:
        0 GETTABLEKS                       R4 R0 K0 ["_indexMap"]
        2 GETTABLE                         R3 R4 R2
        3 JUMPIFNOTEQKNIL                  R3 ; [+9]
        5 GETIMPORT                        R3 K2 [error]
        7 LOADK                            R4 K3 ["ItemsCache:addItem called for scopeUid %* which is not in cache. Please add the scope first."]
        8 MOVE                             R6 R2
        9 NAMECALL                         R4 R4 K4 ["format"]
       11 CALL                             R4 2 1
       12 CALL                             R3 1 0
       13 MOVE                             R5 R2
       14 GETTABLEKS                       R6 R1 K5 ["Path"]
       16 NAMECALL                         R3 R0 K6 ["_getItemIndex"]
       18 CALL                             R3 3 1
       19 JUMPIFNOT                        R3 ; [+7]
       20 MOVE                             R6 R3
       21 MOVE                             R7 R1
       22 MOVE                             R8 R2
       23 NAMECALL                         R4 R0 K7 ["_updateItem"]
       25 CALL                             R4 4 0
       26 RETURN                           R0 0
       27 GETTABLEKS                       R5 R0 K0 ["_indexMap"]
       29 GETTABLE                         R4 R5 R2
       30 GETTABLEKS                       R4 R4 K8 ["PathIndexMap"]
       32 GETTABLEKS                       R5 R1 K5 ["Path"]
       34 MOVE                             R8 R5
       35 MOVE                             R9 R2
       36 NAMECALL                         R6 R0 K9 ["_hasItem"]
       38 CALL                             R6 3 1
       39 JUMPIFNOT                        R6 ; [+8]
       40 GETUPVAL                         R6 0
       41 LOADK                            R7 K10 ["ItemsCache - duplicate asset detected, overwriting with new data"]
       42 CALL                             R6 1 0
       43 MOVE                             R8 R5
       44 MOVE                             R9 R2
       45 NAMECALL                         R6 R0 K11 ["removeItem"]
       47 CALL                             R6 3 0
       48 NAMECALL                         R6 R0 K12 ["getTotalItemCount"]
       50 CALL                             R6 1 1
       51 ADDK                             R7 R6 K13 [1]
       52 SETTABLE                         R7 R4 R5
       53 GETTABLEKS                       R8 R0 K14 ["_dataArrays"]
       55 GETTABLEKS                       R8 R8 K5 ["Path"]
       57 FASTCALL2                        TABLE_INSERT R8 R5 ; [+4]
       59 MOVE                             R9 R5
       60 GETIMPORT                        R7 K17 [table.insert]
       62 CALL                             R7 2 0
       63 GETTABLEKS                       R8 R0 K14 ["_dataArrays"]
       65 GETTABLEKS                       R8 R8 K18 ["AssetId"]
       67 GETTABLEKS                       R9 R1 K18 ["AssetId"]
       69 FASTCALL2                        TABLE_INSERT R8 R9 ; [+3]
       71 GETIMPORT                        R7 K17 [table.insert]
       73 CALL                             R7 2 0
       74 GETTABLEKS                       R8 R0 K14 ["_dataArrays"]
       76 GETTABLEKS                       R8 R8 K19 ["AssetType"]
       78 GETTABLEKS                       R9 R1 K19 ["AssetType"]
       80 FASTCALL2                        TABLE_INSERT R8 R9 ; [+3]
       82 GETIMPORT                        R7 K17 [table.insert]
       84 CALL                             R7 2 0
       85 GETTABLEKS                       R8 R0 K14 ["_dataArrays"]
       87 GETTABLEKS                       R8 R8 K20 ["DisplayName"]
       89 GETTABLEKS                       R9 R1 K20 ["DisplayName"]
       91 FASTCALL2                        TABLE_INSERT R8 R9 ; [+3]
       93 GETIMPORT                        R7 K17 [table.insert]
       95 CALL                             R7 2 0
       96 GETTABLEKS                       R8 R0 K14 ["_dataArrays"]
       98 GETTABLEKS                       R8 R8 K21 ["VersionNumber"]
      100 GETTABLEKS                       R10 R1 K21 ["VersionNumber"]
      102 JUMPIFEQKNIL                     R10 ; [+4]
      104 GETTABLEKS                       R9 R1 K21 ["VersionNumber"]
      106 JUMP                             ; [+3]
      107 GETUPVAL                         R9 1
      108 GETTABLEKS                       R9 R9 K22 ["None"]
      110 FASTCALL2                        TABLE_INSERT R8 R9 ; [+3]
      112 GETIMPORT                        R7 K17 [table.insert]
      114 CALL                             R7 2 0
      115 GETTABLEKS                       R8 R0 K14 ["_dataArrays"]
      117 GETTABLEKS                       R8 R8 K23 ["Created"]
      119 GETTABLEKS                       R9 R1 K23 ["Created"]
      121 FASTCALL2                        TABLE_INSERT R8 R9 ; [+3]
      123 GETIMPORT                        R7 K17 [table.insert]
      125 CALL                             R7 2 0
      126 GETTABLEKS                       R8 R0 K14 ["_dataArrays"]
      128 GETTABLEKS                       R8 R8 K24 ["Modified"]
      130 GETTABLEKS                       R9 R1 K24 ["Modified"]
      132 FASTCALL2                        TABLE_INSERT R8 R9 ; [+3]
      134 GETIMPORT                        R7 K17 [table.insert]
      136 CALL                             R7 2 0
      137 GETTABLEKS                       R8 R0 K14 ["_dataArrays"]
      139 GETTABLEKS                       R8 R8 K25 ["ModerationStatus"]
      141 GETTABLEKS                       R9 R1 K25 ["ModerationStatus"]
      143 FASTCALL2                        TABLE_INSERT R8 R9 ; [+3]
      145 GETIMPORT                        R7 K17 [table.insert]
      147 CALL                             R7 2 0
      148 GETUPVAL                         R7 2
      149 CALL                             R7 0 1
      150 JUMPIFNOT                        R7 ; [+19]
      151 GETTABLEKS                       R8 R0 K14 ["_dataArrays"]
      153 GETTABLEKS                       R8 R8 K26 ["DraftStatus"]
      155 GETTABLEKS                       R10 R1 K26 ["DraftStatus"]
      157 JUMPIFEQKNIL                     R10 ; [+4]
      159 GETTABLEKS                       R9 R1 K26 ["DraftStatus"]
      161 JUMP                             ; [+3]
      162 GETUPVAL                         R9 1
      163 GETTABLEKS                       R9 R9 K22 ["None"]
      165 FASTCALL2                        TABLE_INSERT R8 R9 ; [+3]
      167 GETIMPORT                        R7 K17 [table.insert]
      169 CALL                             R7 2 0
      170 GETTABLEKS                       R8 R0 K14 ["_dataArrays"]
      172 GETTABLEKS                       R8 R8 K27 ["Creator"]
      174 GETTABLEKS                       R9 R1 K27 ["Creator"]
      176 FASTCALL2                        TABLE_INSERT R8 R9 ; [+3]
      178 GETIMPORT                        R7 K17 [table.insert]
      180 CALL                             R7 2 0
      181 GETTABLEKS                       R8 R0 K14 ["_dataArrays"]
      183 GETTABLEKS                       R8 R8 K28 ["SearchRank"]
      185 GETTABLEKS                       R10 R1 K28 ["SearchRank"]
      187 JUMPIFEQKNIL                     R10 ; [+4]
      189 GETTABLEKS                       R9 R1 K28 ["SearchRank"]
      191 JUMP                             ; [+3]
      192 GETUPVAL                         R9 1
      193 GETTABLEKS                       R9 R9 K22 ["None"]
      195 FASTCALL2                        TABLE_INSERT R8 R9 ; [+3]
      197 GETIMPORT                        R7 K17 [table.insert]
      199 CALL                             R7 2 0
      200 GETTABLEKS                       R8 R0 K14 ["_dataArrays"]
      202 GETTABLEKS                       R8 R8 K29 ["Source"]
      204 GETTABLEKS                       R10 R1 K29 ["Source"]
      206 JUMPIFEQKNIL                     R10 ; [+4]
      208 GETTABLEKS                       R9 R1 K29 ["Source"]
      210 JUMP                             ; [+3]
      211 GETUPVAL                         R9 1
      212 GETTABLEKS                       R9 R9 K22 ["None"]
      214 FASTCALL2                        TABLE_INSERT R8 R9 ; [+3]
      216 GETIMPORT                        R7 K17 [table.insert]
      218 CALL                             R7 2 0
      219 GETTABLEKS                       R8 R0 K14 ["_dataArrays"]
      221 GETTABLEKS                       R8 R8 K30 ["Archived"]
      223 GETTABLEKS                       R9 R1 K30 ["Archived"]
      225 FASTCALL2                        TABLE_INSERT R8 R9 ; [+3]
      227 GETIMPORT                        R7 K17 [table.insert]
      229 CALL                             R7 2 0
      230 GETTABLEKS                       R8 R0 K14 ["_dataArrays"]
      232 GETTABLEKS                       R8 R8 K31 ["IsPackage"]
      234 GETTABLEKS                       R10 R1 K31 ["IsPackage"]
      236 JUMPIFEQKNIL                     R10 ; [+4]
      238 GETTABLEKS                       R9 R1 K31 ["IsPackage"]
      240 JUMP                             ; [+3]
      241 GETUPVAL                         R9 1
      242 GETTABLEKS                       R9 R9 K22 ["None"]
      244 FASTCALL2                        TABLE_INSERT R8 R9 ; [+3]
      246 GETIMPORT                        R7 K17 [table.insert]
      248 CALL                             R7 2 0
      249 GETTABLEKS                       R8 R0 K14 ["_dataArrays"]
      251 GETTABLEKS                       R8 R8 K32 ["BranchSourcePlaceId"]
      253 GETTABLEKS                       R10 R1 K32 ["BranchSourcePlaceId"]
      255 JUMPIFEQKNIL                     R10 ; [+4]
      257 GETTABLEKS                       R9 R1 K32 ["BranchSourcePlaceId"]
      259 JUMP                             ; [+3]
      260 GETUPVAL                         R9 1
      261 GETTABLEKS                       R9 R9 K22 ["None"]
      263 FASTCALL2                        TABLE_INSERT R8 R9 ; [+3]
      265 GETIMPORT                        R7 K17 [table.insert]
      267 CALL                             R7 2 0
      268 NAMECALL                         R7 R0 K12 ["getTotalItemCount"]
      270 CALL                             R7 1 1
      271 GETTABLEKS                       R8 R0 K33 ["_maxItems"]
      273 JUMPIFNOTLT                      R8 R7 ; [+33]
      275 GETTABLEKS                       R8 R0 K34 ["_scopeQueue"]
      277 LENGTH                           R7 R8
      278 LOADN                            R8 1
      279 JUMPIFLE                         R7 R8 ; [+6]
      281 GETTABLEKS                       R8 R0 K34 ["_scopeQueue"]
      283 GETTABLEN                        R7 R8 1
      284 JUMPIFNOTEQ                      R7 R2 ; [+11]
      286 GETUPVAL                         R7 0
      287 LOADK                            R8 K35 ["ItemsCache: Max items exceeded but cannot evict scope %* because it's the only scope in cache or it's the current scope."]
      288 GETTABLEKS                       R11 R0 K34 ["_scopeQueue"]
      290 GETTABLEN                        R10 R11 1
      291 NAMECALL                         R8 R8 K4 ["format"]
      293 CALL                             R8 2 1
      294 CALL                             R7 1 0
      295 JUMP                             ; [+11]
      296 GETIMPORT                        R7 K37 [table.remove]
      298 GETTABLEKS                       R8 R0 K34 ["_scopeQueue"]
      300 LOADN                            R9 1
      301 CALL                             R7 2 1
      302 MOVE                             R10 R7
      303 NAMECALL                         R8 R0 K38 ["removeScope"]
      305 CALL                             R8 2 0
      306 JUMPBACK                         ; [-39]
      307 GETUPVAL                         R7 3
      308 CALL                             R7 0 1
      309 JUMPIFNOT                        R7 ; [+7]
      310 GETTABLEKS                       R7 R0 K39 ["OnItemChanged"]
      312 MOVE                             R9 R2
      313 MOVE                             R10 R5
      314 NAMECALL                         R7 R7 K40 ["Fire"]
      316 CALL                             R7 3 0
      317 RETURN                           R0 0

PROTO_21:
        0 NAMECALL                         R2 R0 K0 ["getTotalItemCount"]
        2 CALL                             R2 1 1
        3 JUMPIFNOTEQ                      R1 R2 ; [+13]
        5 GETTABLEKS                       R3 R0 K1 ["_dataArrays"]
        7 LOADNIL                          R4
        8 LOADNIL                          R5
        9 FORGPREP                         R3
       10 GETIMPORT                        R8 K4 [table.remove]
       12 MOVE                             R9 R7
       13 CALL                             R8 1 0
       14 FORGLOOP                         R3 2 ; [-5]
       16 RETURN                           R0 0
       17 GETTABLEKS                       R4 R0 K1 ["_dataArrays"]
       19 GETTABLEKS                       R4 R4 K5 ["Path"]
       21 GETTABLE                         R3 R4 R2
       22 LOADB                            R4 0
       23 GETTABLEKS                       R5 R0 K6 ["_indexMap"]
       25 LOADNIL                          R6
       26 LOADNIL                          R7
       27 FORGPREP                         R5
       28 GETTABLEKS                       R11 R9 K7 ["PathIndexMap"]
       30 GETTABLE                         R10 R11 R3
       31 JUMPIFNOTEQ                      R10 R2 ; [+6]
       33 GETTABLEKS                       R10 R9 K7 ["PathIndexMap"]
       35 SETTABLE                         R1 R10 R3
       36 LOADB                            R4 1
       37 JUMP                             ; [+2]
       38 FORGLOOP                         R5 2 ; [-11]
       40 JUMPIF                           R4 ; [+8]
       41 GETUPVAL                         R5 0
       42 LOADK                            R6 K8 ["ItemsCache: Could not find scope owner for item at index %* with path %*"]
       43 MOVE                             R8 R2
       44 MOVE                             R9 R3
       45 NAMECALL                         R6 R6 K9 ["format"]
       47 CALL                             R6 3 1
       48 CALL                             R5 1 0
       49 GETTABLEKS                       R5 R0 K1 ["_dataArrays"]
       51 LOADNIL                          R6
       52 LOADNIL                          R7
       53 FORGPREP                         R5
       54 GETIMPORT                        R10 K4 [table.remove]
       56 MOVE                             R11 R9
       57 CALL                             R10 1 1
       58 SETTABLE                         R10 R9 R1
       59 FORGLOOP                         R5 2 ; [-6]
       61 RETURN                           R0 0

PROTO_22:
        0 GETTABLEKS                       R4 R0 K0 ["_indexMap"]
        2 GETTABLE                         R3 R4 R2
        3 JUMPIF                           R3 ; [+9]
        4 GETUPVAL                         R4 0
        5 LOADK                            R5 K1 ["ItemsCache: No scope cache found for scopeUid %* when trying to remove item"]
        6 MOVE                             R7 R2
        7 NAMECALL                         R5 R5 K2 ["format"]
        9 CALL                             R5 2 1
       10 LOADK                            R6 K3 ["WARN"]
       11 CALL                             R4 2 0
       12 RETURN                           R0 0
       13 GETTABLEKS                       R4 R3 K4 ["PathIndexMap"]
       15 GETTABLE                         R5 R4 R1
       16 JUMPIF                           R5 ; [+9]
       17 GETUPVAL                         R6 0
       18 LOADK                            R7 K5 ["ItemsCache: No item found at path \"%*\" when trying to remove item"]
       19 MOVE                             R9 R1
       20 NAMECALL                         R7 R7 K2 ["format"]
       22 CALL                             R7 2 1
       23 LOADK                            R8 K3 ["WARN"]
       24 CALL                             R6 2 0
       25 RETURN                           R0 0
       26 MOVE                             R8 R5
       27 NAMECALL                         R6 R0 K6 ["_swapAndPop"]
       29 CALL                             R6 2 0
       30 LOADNIL                          R6
       31 SETTABLE                         R6 R4 R1
       32 RETURN                           R0 0

PROTO_23:
        0 GETTABLEKS                       R4 R0 K0 ["_indexMap"]
        2 GETTABLE                         R3 R4 R1
        3 JUMPIFNOTEQKNIL                  R3 ; [+2]
        5 LOADB                            R2 0 +1
        6 LOADB                            R2 1
        7 RETURN                           R2 1

PROTO_24:
        0 GETTABLEKS                       R3 R0 K0 ["_indexMap"]
        2 GETTABLE                         R2 R3 R1
        3 RETURN                           R2 1

PROTO_25:
        0 GETTABLEKS                       R4 R1 K0 ["Path"]
        2 GETUPVAL                         R5 0
        3 GETTABLEKS                       R5 R5 K1 ["RecentUploads"]
        5 GETTABLEKS                       R5 R5 K2 ["Uid"]
        7 NAMECALL                         R2 R0 K3 ["_hasItem"]
        9 CALL                             R2 3 1
       10 JUMPIFNOT                        R2 ; [+4]
       11 GETUPVAL                         R2 1
       12 LOADK                            R3 K4 ["ItemsCache - attempting adding recent item that already exists"]
       13 CALL                             R2 1 0
       14 RETURN                           R0 0
       15 GETUPVAL                         R4 0
       16 GETTABLEKS                       R4 R4 K1 ["RecentUploads"]
       18 GETTABLEKS                       R4 R4 K2 ["Uid"]
       20 NAMECALL                         R2 R0 K5 ["getScopeItemCount"]
       22 CALL                             R2 2 1
       23 GETUPVAL                         R3 0
       24 GETTABLEKS                       R3 R3 K6 ["RecentMax"]
       26 JUMPIFNOTLE                      R3 R2 ; [+30]
       28 GETUPVAL                         R4 0
       29 GETTABLEKS                       R4 R4 K1 ["RecentUploads"]
       31 GETTABLEKS                       R4 R4 K2 ["Uid"]
       33 NAMECALL                         R2 R0 K5 ["getScopeItemCount"]
       35 CALL                             R2 2 1
       36 GETUPVAL                         R3 0
       37 GETTABLEKS                       R3 R3 K6 ["RecentMax"]
       39 JUMPIFNOTLE                      R3 R2 ; [+17]
       41 GETIMPORT                        R2 K9 [table.remove]
       43 GETTABLEKS                       R3 R0 K10 ["_recentHistory"]
       45 LOADN                            R4 1
       46 CALL                             R2 2 1
       47 MOVE                             R5 R2
       48 GETUPVAL                         R6 0
       49 GETTABLEKS                       R6 R6 K1 ["RecentUploads"]
       51 GETTABLEKS                       R6 R6 K2 ["Uid"]
       53 NAMECALL                         R3 R0 K11 ["removeItem"]
       55 CALL                             R3 3 0
       56 JUMPBACK                         ; [-29]
       57 GETTABLEKS                       R3 R0 K10 ["_recentHistory"]
       59 GETTABLEKS                       R4 R1 K0 ["Path"]
       61 FASTCALL2                        TABLE_INSERT R3 R4 ; [+3]
       63 GETIMPORT                        R2 K13 [table.insert]
       65 CALL                             R2 2 0
       66 MOVE                             R4 R1
       67 GETUPVAL                         R5 0
       68 GETTABLEKS                       R5 R5 K1 ["RecentUploads"]
       70 GETTABLEKS                       R5 R5 K2 ["Uid"]
       72 NAMECALL                         R2 R0 K14 ["addItem"]
       74 CALL                             R2 3 0
       75 RETURN                           R0 0

PROTO_26:
        0 GETTABLEKS                       R1 R0 K0 ["_recentHistory"]
        2 LOADNIL                          R2
        3 LOADNIL                          R3
        4 FORGPREP                         R1
        5 MOVE                             R8 R5
        6 GETUPVAL                         R9 0
        7 GETTABLEKS                       R9 R9 K1 ["RecentUploads"]
        9 GETTABLEKS                       R9 R9 K2 ["Uid"]
       11 NAMECALL                         R6 R0 K3 ["removeItem"]
       13 CALL                             R6 3 0
       14 FORGLOOP                         R1 2 ; [-10]
       16 NEWTABLE                         R1 0 0
       18 SETTABLEKS                       R1 R0 K0 ["_recentHistory"]
       20 RETURN                           R0 0

PROTO_27:
        0 GETIMPORT                        R2 K2 [table.find]
        2 GETTABLEKS                       R3 R0 K3 ["_scopeQueue"]
        4 MOVE                             R4 R1
        5 CALL                             R2 2 1
        6 JUMPIFNOT                        R2 ; [+6]
        7 GETIMPORT                        R3 K5 [table.remove]
        9 GETTABLEKS                       R4 R0 K3 ["_scopeQueue"]
       11 MOVE                             R5 R2
       12 CALL                             R3 2 0
       13 GETTABLEKS                       R3 R0 K6 ["_indexMap"]
       15 DUPTABLE                         R4 K15 [{["PathIndexMap"], ["NextPageToken"] = "", ["FetchProgress"] = 0, ["Loading"] = False, ["PendingRequestChains"] = 0}]
       16 NEWTABLE                         R5 0 0
       18 SETTABLEKS                       R5 R4 K7 ["PathIndexMap"]
       20 SETTABLE                         R4 R3 R1
       21 GETTABLEKS                       R4 R0 K3 ["_scopeQueue"]
       23 FASTCALL2                        TABLE_INSERT R4 R1 ; [+4]
       25 MOVE                             R5 R1
       26 GETIMPORT                        R3 K17 [table.insert]
       28 CALL                             R3 2 0
       29 GETTABLEKS                       R4 R0 K3 ["_scopeQueue"]
       31 LENGTH                           R3 R4
       32 GETTABLEKS                       R4 R0 K18 ["_maxScopesCached"]
       34 JUMPIFNOTLT                      R4 R3 ; [+11]
       36 GETIMPORT                        R3 K5 [table.remove]
       38 GETTABLEKS                       R4 R0 K3 ["_scopeQueue"]
       40 LOADN                            R5 1
       41 CALL                             R3 2 1
       42 MOVE                             R6 R3
       43 NAMECALL                         R4 R0 K19 ["removeScope"]
       45 CALL                             R4 2 0
       46 GETTABLEKS                       R4 R0 K6 ["_indexMap"]
       48 GETTABLE                         R3 R4 R1
       49 RETURN                           R3 1

PROTO_28:
        0 GETTABLEKS                       R3 R0 K0 ["_indexMap"]
        2 GETTABLE                         R2 R3 R1
        3 JUMPIF                           R2 ; [+1]
        4 RETURN                           R0 0
        5 GETTABLEKS                       R3 R2 K1 ["PathIndexMap"]
        7 MOVE                             R4 R3
        8 LOADNIL                          R5
        9 LOADNIL                          R6
       10 FORGPREP                         R4
       11 MOVE                             R11 R7
       12 MOVE                             R12 R1
       13 NAMECALL                         R9 R0 K2 ["removeItem"]
       15 CALL                             R9 3 0
       16 FORGLOOP                         R4 2 ; [-6]
       18 GETTABLEKS                       R4 R0 K0 ["_indexMap"]
       20 LOADNIL                          R5
       21 SETTABLE                         R5 R4 R1
       22 GETIMPORT                        R4 K5 [table.find]
       24 GETTABLEKS                       R5 R0 K6 ["_scopeQueue"]
       26 MOVE                             R6 R1
       27 CALL                             R4 2 1
       28 JUMPIFNOT                        R4 ; [+6]
       29 GETIMPORT                        R5 K8 [table.remove]
       31 GETTABLEKS                       R6 R0 K6 ["_scopeQueue"]
       33 MOVE                             R7 R4
       34 CALL                             R5 2 0
       35 RETURN                           R0 0

PROTO_29:
        0 MOVE                             R3 R2
        1 LOADNIL                          R4
        2 LOADNIL                          R5
        3 FORGPREP                         R3
        4 GETUPVAL                         R9 0
        5 GETTABLE                         R8 R9 R6
        6 GETTABLEKS                       R11 R0 K0 ["_dataArrays"]
        8 GETTABLE                         R10 R11 R6
        9 GETTABLE                         R9 R10 R1
       10 MOVE                             R10 R7
       11 CALL                             R8 2 1
       12 JUMPIF                           R8 ; [+2]
       13 LOADB                            R8 0
       14 RETURN                           R8 1
       15 FORGLOOP                         R3 2 ; [-12]
       17 LOADB                            R3 1
       18 RETURN                           R3 1

PROTO_30:
        0 MOVE                             R7 R3
        1 MOVE                             R8 R1
        2 NAMECALL                         R5 R0 K0 ["_getItemIndex"]
        4 CALL                             R5 3 1
        5 MOVE                             R8 R3
        6 MOVE                             R9 R2
        7 NAMECALL                         R6 R0 K0 ["_getItemIndex"]
        9 CALL                             R6 3 1
       10 GETTABLEKS                       R8 R0 K1 ["_dataArrays"]
       12 GETTABLEKS                       R8 R8 K2 ["SearchRank"]
       14 GETTABLE                         R7 R8 R5
       15 GETTABLEKS                       R9 R0 K1 ["_dataArrays"]
       17 GETTABLEKS                       R9 R9 K2 ["SearchRank"]
       19 GETTABLE                         R8 R9 R6
       20 LENGTH                           R9 R4
       21 JUMPIFNOTEQKN                    R9 K3 [0] ; [+18]
       23 GETUPVAL                         R9 0
       24 GETTABLEKS                       R9 R9 K4 ["None"]
       26 JUMPIFEQ                         R7 R9 ; [+13]
       28 GETUPVAL                         R9 0
       29 GETTABLEKS                       R9 R9 K4 ["None"]
       31 JUMPIFEQ                         R8 R9 ; [+8]
       33 JUMPIFEQ                         R7 R8 ; [+6]
       35 JUMPIFLT                         R7 R8 ; [+2]
       37 LOADB                            R9 0 +1
       38 LOADB                            R9 1
       39 RETURN                           R9 1
       40 MOVE                             R9 R4
       41 LOADNIL                          R10
       42 LOADNIL                          R11
       43 FORGPREP                         R9
       44 GETTABLEKS                       R16 R0 K1 ["_dataArrays"]
       46 GETTABLEKS                       R17 R13 K5 ["Key"]
       48 GETTABLE                         R15 R16 R17
       49 GETTABLE                         R14 R15 R5
       50 GETTABLEKS                       R17 R0 K1 ["_dataArrays"]
       52 GETTABLEKS                       R18 R13 K5 ["Key"]
       54 GETTABLE                         R16 R17 R18
       55 GETTABLE                         R15 R16 R6
       56 GETUPVAL                         R17 1
       57 GETTABLEKS                       R18 R13 K5 ["Key"]
       59 GETTABLE                         R16 R17 R18
       60 MOVE                             R17 R14
       61 MOVE                             R18 R15
       62 GETTABLEKS                       R19 R13 K6 ["IsAscending"]
       64 CALL                             R16 3 1
       65 JUMPIFEQKN                       R16 K3 [0] ; [+6]
       67 JUMPIFEQKN                       R16 K7 [1] ; [+2]
       69 LOADB                            R17 0 +1
       70 LOADB                            R17 1
       71 RETURN                           R17 1
       72 FORGLOOP                         R9 2 ; [-29]
       74 LOADB                            R9 0
       75 RETURN                           R9 1

PROTO_31:
        0 GETUPVAL                         R2 0
        1 MOVE                             R4 R0
        2 MOVE                             R5 R1
        3 GETUPVAL                         R6 1
        4 GETUPVAL                         R7 2
        5 NAMECALL                         R2 R2 K0 ["_compareItemPaths"]
        7 CALL                             R2 5 -1
        8 RETURN                           R2 -1

PROTO_32:
        0 GETTABLEKS                       R5 R0 K0 ["_indexMap"]
        2 GETTABLE                         R4 R5 R1
        3 JUMPIF                           R4 ; [+3]
        4 NEWTABLE                         R5 0 0
        6 RETURN                           R5 1
        7 NEWTABLE                         R5 0 0
        9 GETTABLEKS                       R6 R4 K1 ["PathIndexMap"]
       11 GETIMPORT                        R7 K3 [next]
       13 MOVE                             R8 R2
       14 CALL                             R7 1 1
       15 JUMPIFEQKNIL                     R7 ; [+23]
       17 MOVE                             R7 R6
       18 LOADNIL                          R8
       19 LOADNIL                          R9
       20 FORGPREP                         R7
       21 JUMPIFEQKS                       R10 K4 [""] ; [+7]
       23 MOVE                             R14 R11
       24 MOVE                             R15 R2
       25 NAMECALL                         R12 R0 K5 ["_passesFilters"]
       27 CALL                             R12 3 1
       28 JUMPIFNOT                        R12 ; [+7]
       29 FASTCALL2                        TABLE_INSERT R5 R10 ; [+5]
       31 MOVE                             R13 R5
       32 MOVE                             R14 R10
       33 GETIMPORT                        R12 K8 [table.insert]
       35 CALL                             R12 2 0
       36 FORGLOOP                         R7 2 ; [-16]
       38 JUMP                             ; [+6]
       39 GETUPVAL                         R7 0
       40 GETTABLEKS                       R7 R7 K9 ["keys"]
       42 MOVE                             R8 R6
       43 CALL                             R7 1 1
       44 MOVE                             R5 R7
       45 GETIMPORT                        R7 K11 [table.sort]
       47 MOVE                             R8 R5
       48 NEWCLOSURE                       R9 P0
       49 CAPTURE                          VAL R0
       50 CAPTURE                          VAL R1
       51 CAPTURE                          VAL R3
       52 CALL                             R7 2 0
       53 RETURN                           R5 1

PROTO_33:
        0 GETUPVAL                         R2 0
        1 MOVE                             R4 R0
        2 MOVE                             R5 R1
        3 GETUPVAL                         R6 1
        4 NEWTABLE                         R7 0 0
        6 NAMECALL                         R2 R2 K0 ["_compareItemPaths"]
        8 CALL                             R2 5 -1
        9 RETURN                           R2 -1

PROTO_34:
        0 GETUPVAL                         R2 0
        1 MOVE                             R4 R0
        2 MOVE                             R5 R1
        3 GETUPVAL                         R6 1
        4 GETUPVAL                         R7 2
        5 NAMECALL                         R2 R2 K0 ["_compareItemPaths"]
        7 CALL                             R2 5 -1
        8 RETURN                           R2 -1

PROTO_35:
        0 GETUPVAL                         R2 0
        1 MOVE                             R4 R0
        2 MOVE                             R5 R1
        3 GETUPVAL                         R6 1
        4 GETUPVAL                         R7 2
        5 NAMECALL                         R2 R2 K0 ["_compareItemPaths"]
        7 CALL                             R2 5 -1
        8 RETURN                           R2 -1

PROTO_36:
        0 GETTABLEKS                       R6 R0 K0 ["_indexMap"]
        2 GETTABLE                         R5 R6 R1
        3 JUMPIF                           R5 ; [+4]
        4 NEWTABLE                         R6 0 0
        6 LOADN                            R7 0
        7 RETURN                           R6 2
        8 NEWTABLE                         R6 0 0
       10 GETTABLEKS                       R7 R5 K1 ["PathIndexMap"]
       12 GETTABLEKS                       R9 R0 K2 ["_dataArrays"]
       14 GETUPVAL                         R10 0
       15 GETTABLEKS                       R10 R10 K3 ["AssetInfoField"]
       17 GETTABLEKS                       R10 R10 K4 ["AssetType"]
       19 GETTABLE                         R8 R9 R10
       20 GETTABLEKS                       R10 R0 K2 ["_dataArrays"]
       22 GETUPVAL                         R11 0
       23 GETTABLEKS                       R11 R11 K3 ["AssetInfoField"]
       25 GETTABLEKS                       R11 R11 K5 ["DisplayName"]
       27 GETTABLE                         R9 R10 R11
       28 NEWTABLE                         R10 0 0
       30 MOVE                             R11 R7
       31 LOADNIL                          R12
       32 LOADNIL                          R13
       33 FORGPREP                         R11
       34 GETTABLE                         R16 R8 R15
       35 GETUPVAL                         R17 0
       36 GETTABLEKS                       R17 R17 K4 ["AssetType"]
       38 GETTABLEKS                       R17 R17 K6 ["Folder"]
       40 JUMPIFNOTEQ                      R16 R17 ; [+14]
       42 MOVE                             R18 R15
       43 MOVE                             R19 R2
       44 NAMECALL                         R16 R0 K7 ["_passesFilters"]
       46 CALL                             R16 3 1
       47 JUMPIFNOT                        R16 ; [+7]
       48 FASTCALL2                        TABLE_INSERT R10 R14 ; [+5]
       50 MOVE                             R17 R10
       51 MOVE                             R18 R14
       52 GETIMPORT                        R16 K10 [table.insert]
       54 CALL                             R16 2 0
       55 FORGLOOP                         R11 2 ; [-22]
       57 GETIMPORT                        R11 K12 [table.sort]
       59 MOVE                             R12 R10
       60 NEWCLOSURE                       R13 P0
       61 CAPTURE                          VAL R0
       62 CAPTURE                          VAL R1
       63 CALL                             R11 2 0
       64 GETTABLEKS                       R12 R4 K13 ["FolderCount"]
       66 JUMPIFNOT                        R12 ; [+9]
       67 GETTABLEKS                       R12 R4 K13 ["FolderCount"]
       69 LENGTH                           R13 R10
       70 FASTCALL2                        MATH_MIN R12 R13 ; [+3]
       72 GETIMPORT                        R11 K16 [math.min]
       74 CALL                             R11 2 1
       75 JUMP                             ; [+1]
       76 LENGTH                           R11 R10
       77 LOADN                            R12 0
       78 JUMPIFNOTLT                      R12 R11 ; [+35]
       80 NEWTABLE                         R12 0 0
       82 LOADN                            R15 1
       83 MOVE                             R13 R11
       84 LOADN                            R14 1
       85 FORNPREP                         R13
       86 GETTABLE                         R18 R10 R15
       87 FASTCALL2                        TABLE_INSERT R12 R18 ; [+4]
       89 MOVE                             R17 R12
       90 GETIMPORT                        R16 K10 [table.insert]
       92 CALL                             R16 2 0
       93 FORNLOOP                         R13
       94 GETIMPORT                        R13 K18 [next]
       96 MOVE                             R14 R3
       97 CALL                             R13 1 1
       98 JUMPIFEQKNIL                     R13 ; [+9]
      100 GETIMPORT                        R13 K12 [table.sort]
      102 MOVE                             R14 R12
      103 NEWCLOSURE                       R15 P1
      104 CAPTURE                          VAL R0
      105 CAPTURE                          VAL R1
      106 CAPTURE                          VAL R3
      107 CALL                             R13 2 0
      108 GETUPVAL                         R13 1
      109 GETTABLEKS                       R13 R13 K19 ["append"]
      111 MOVE                             R14 R6
      112 MOVE                             R15 R12
      113 CALL                             R13 2 0
      114 NEWTABLE                         R12 0 0
      116 GETTABLEKS                       R13 R4 K20 ["AssetTypes"]
      118 LOADNIL                          R14
      119 LOADNIL                          R15
      120 FORGPREP                         R13
      121 LOADB                            R18 1
      122 SETTABLE                         R18 R12 R17
      123 FORGLOOP                         R13 2 ; [-3]
      125 GETUPVAL                         R15 0
      126 GETTABLEKS                       R15 R15 K4 ["AssetType"]
      128 GETTABLEKS                       R15 R15 K21 ["Place"]
      130 GETTABLE                         R14 R12 R15
      131 JUMPIFNOTEQKB                    R14 TRUE ; [+12]
      133 GETTABLEKS                       R14 R4 K22 ["SearchTerm"]
      135 JUMPIFEQKNIL                     R14 ; [+8]
      137 GETTABLEKS                       R14 R4 K22 ["SearchTerm"]
      139 JUMPIFEQKS                       R14 K23 [""] ; [+4]
      141 GETTABLEKS                       R13 R4 K22 ["SearchTerm"]
      143 JUMP                             ; [+1]
      144 LOADNIL                          R13
      145 NEWTABLE                         R14 0 0
      147 MOVE                             R15 R7
      148 LOADNIL                          R16
      149 LOADNIL                          R17
      150 FORGPREP                         R15
      151 GETTABLE                         R20 R8 R19
      152 GETUPVAL                         R22 0
      153 GETTABLEKS                       R22 R22 K4 ["AssetType"]
      155 GETTABLEKS                       R22 R22 K6 ["Folder"]
      157 JUMPIFNOTEQ                      R20 R22 ; [+3]
      159 LOADB                            R21 0
      160 JUMP                             ; [+30]
      161 GETUPVAL                         R22 0
      162 GETTABLEKS                       R22 R22 K4 ["AssetType"]
      164 GETTABLEKS                       R22 R22 K21 ["Place"]
      166 JUMPIFNOTEQ                      R20 R22 ; [+12]
      168 GETUPVAL                         R23 0
      169 GETTABLEKS                       R23 R23 K4 ["AssetType"]
      171 GETTABLEKS                       R23 R23 K21 ["Place"]
      173 GETTABLE                         R22 R12 R23
      174 JUMPIFEQKB                       R22 TRUE ; [+2]
      176 LOADB                            R21 0 +1
      177 LOADB                            R21 1
      178 JUMP                             ; [+12]
      179 LOADB                            R21 1
      180 GETIMPORT                        R22 K18 [next]
      182 MOVE                             R23 R12
      183 CALL                             R22 1 1
      184 JUMPIFEQKNIL                     R22 ; [+6]
      186 GETTABLE                         R22 R12 R20
      187 JUMPIFEQKB                       R22 TRUE ; [+2]
      189 LOADB                            R21 0 +1
      190 LOADB                            R21 1
      191 JUMPIFNOT                        R21 ; [+38]
      192 MOVE                             R23 R19
      193 MOVE                             R24 R2
      194 NAMECALL                         R21 R0 K7 ["_passesFilters"]
      196 CALL                             R21 3 1
      197 JUMPIFNOT                        R21 ; [+32]
      198 GETUPVAL                         R21 0
      199 GETTABLEKS                       R21 R21 K4 ["AssetType"]
      201 GETTABLEKS                       R21 R21 K21 ["Place"]
      203 JUMPIFNOTEQ                      R20 R21 ; [+19]
      205 JUMPIFNOT                        R13 ; [+17]
      206 GETTABLE                         R21 R9 R19
      207 FASTCALL1                        TYPE R21 ; [+3]
      208 MOVE                             R23 R21
      209 GETIMPORT                        R22 K25 [type]
      211 CALL                             R22 1 1
      212 JUMPIFNOTEQKS                    R22 K26 ["string"] ; [+17]
      214 GETUPVAL                         R22 2
      215 MOVE                             R23 R21
      216 NEWTABLE                         R24 0 1
      218 MOVE                             R25 R13
      219 SETLIST                          R24 R25 1 [1]
      221 CALL                             R22 2 1
      222 JUMPIFNOT                        R22 ; [+7]
      223 FASTCALL2                        TABLE_INSERT R14 R18 ; [+5]
      225 MOVE                             R22 R14
      226 MOVE                             R23 R18
      227 GETIMPORT                        R21 K10 [table.insert]
      229 CALL                             R21 2 0
      230 FORGLOOP                         R15 2 ; [-80]
      232 GETIMPORT                        R15 K12 [table.sort]
      234 MOVE                             R16 R14
      235 NEWCLOSURE                       R17 P2
      236 CAPTURE                          VAL R0
      237 CAPTURE                          VAL R1
      238 CAPTURE                          VAL R3
      239 CALL                             R15 2 0
      240 GETUPVAL                         R15 1
      241 GETTABLEKS                       R15 R15 K19 ["append"]
      243 MOVE                             R16 R6
      244 MOVE                             R17 R14
      245 CALL                             R15 2 0
      246 MOVE                             R15 R6
      247 MOVE                             R16 R11
      248 RETURN                           R15 2

PROTO_37:
        0 GETUPVAL                         R2 0
        1 MOVE                             R4 R0
        2 MOVE                             R5 R1
        3 GETUPVAL                         R6 1
        4 GETUPVAL                         R7 2
        5 NAMECALL                         R2 R2 K0 ["_compareItemPaths"]
        7 CALL                             R2 5 -1
        8 RETURN                           R2 -1

PROTO_38:
        0 GETIMPORT                        R8 K1 [next]
        2 MOVE                             R9 R5
        3 CALL                             R8 1 1
        4 JUMPIFNOTEQKNIL                  R8 ; [+2]
        6 LOADB                            R7 0 +1
        7 LOADB                            R7 1
        8 NEWTABLE                         R8 0 0
       10 MOVE                             R9 R3
       11 LOADNIL                          R10
       12 LOADNIL                          R11
       13 FORGPREP                         R9
       14 LOADB                            R14 1
       15 SETTABLE                         R14 R8 R13
       16 FORGLOOP                         R9 2 ; [-3]
       18 MOVE                             R9 R1
       19 LOADNIL                          R10
       20 LOADNIL                          R11
       21 FORGPREP                         R9
       22 MOVE                             R16 R4
       23 MOVE                             R17 R13
       24 NAMECALL                         R14 R0 K2 ["_getItemIndex"]
       26 CALL                             R14 3 1
       27 JUMPIFNOT                        R14 ; [+19]
       28 JUMPIFNOT                        R7 ; [+6]
       29 MOVE                             R17 R14
       30 MOVE                             R18 R5
       31 NAMECALL                         R15 R0 K3 ["_passesFilters"]
       33 CALL                             R15 3 1
       34 JUMPIFNOT                        R15 ; [+12]
       35 GETTABLE                         R15 R8 R13
       36 JUMPIF                           R15 ; [+10]
       37 GETUPVAL                         R15 0
       38 MOVE                             R16 R3
       39 MOVE                             R17 R13
       40 NEWCLOSURE                       R18 P0
       41 CAPTURE                          VAL R0
       42 CAPTURE                          VAL R4
       43 CAPTURE                          VAL R6
       44 CALL                             R15 3 0
       45 LOADB                            R15 1
       46 SETTABLE                         R15 R8 R13
       47 FORGLOOP                         R9 2 ; [-26]
       49 LENGTH                           R9 R2
       50 LOADN                            R10 0
       51 JUMPIFNOTLT                      R10 R9 ; [+29]
       53 NEWTABLE                         R9 0 0
       55 MOVE                             R10 R2
       56 LOADNIL                          R11
       57 LOADNIL                          R12
       58 FORGPREP                         R10
       59 LOADB                            R15 1
       60 SETTABLE                         R15 R9 R14
       61 FORGLOOP                         R10 2 ; [-3]
       63 LOADN                            R10 1
       64 LOADN                            R13 1
       65 LENGTH                           R11 R3
       66 LOADN                            R12 1
       67 FORNPREP                         R11
       68 GETTABLE                         R14 R3 R13
       69 GETTABLE                         R15 R9 R14
       70 JUMPIF                           R15 ; [+2]
       71 SETTABLE                         R14 R3 R10
       72 ADDK                             R10 R10 K4 [1]
       73 FORNLOOP                         R11
       74 LENGTH                           R13 R3
       75 MOVE                             R11 R10
       76 LOADN                            R12 -1
       77 FORNPREP                         R11
       78 LOADNIL                          R14
       79 SETTABLE                         R14 R3 R13
       80 FORNLOOP                         R11
       81 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssetManager"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["AssetManagement"]
       13 CALL                             R1 1 1
       14 GETTABLEKS                       R2 R1 K8 ["Utils"]
       16 GETTABLEKS                       R2 R2 K9 ["hasMatchingTerm"]
       18 GETIMPORT                        R3 K5 [require]
       20 GETTABLEKS                       R4 R0 K6 ["Packages"]
       22 GETTABLEKS                       R4 R4 K10 ["Dash"]
       24 CALL                             R3 1 1
       25 GETIMPORT                        R4 K5 [require]
       27 GETTABLEKS                       R5 R0 K6 ["Packages"]
       29 GETTABLEKS                       R5 R5 K11 ["Framework"]
       31 CALL                             R4 1 1
       32 GETIMPORT                        R5 K5 [require]
       34 GETTABLEKS                       R6 R0 K12 ["Src"]
       36 GETTABLEKS                       R6 R6 K13 ["Types"]
       38 CALL                             R5 1 1
       39 GETIMPORT                        R6 K5 [require]
       41 GETTABLEKS                       R7 R0 K12 ["Src"]
       43 GETTABLEKS                       R7 R7 K14 ["Util"]
       45 GETTABLEKS                       R7 R7 K15 ["binaryInsert"]
       47 CALL                             R6 1 1
       48 GETIMPORT                        R7 K5 [require]
       50 GETTABLEKS                       R8 R0 K12 ["Src"]
       52 GETTABLEKS                       R8 R8 K14 ["Util"]
       54 GETTABLEKS                       R8 R8 K16 ["compareItemField"]
       56 CALL                             R7 1 1
       57 GETIMPORT                        R8 K5 [require]
       59 GETTABLEKS                       R9 R0 K12 ["Src"]
       61 GETTABLEKS                       R9 R9 K14 ["Util"]
       63 GETTABLEKS                       R9 R9 K17 ["filterItemField"]
       65 CALL                             R8 1 1
       66 GETIMPORT                        R9 K5 [require]
       68 GETTABLEKS                       R10 R0 K12 ["Src"]
       70 GETTABLEKS                       R10 R10 K14 ["Util"]
       72 GETTABLEKS                       R10 R10 K18 ["logIfDebug"]
       74 CALL                             R9 1 1
       75 GETTABLEKS                       R10 R4 K14 ["Util"]
       77 GETTABLEKS                       R11 R10 K19 ["Signal"]
       79 GETIMPORT                        R12 K5 [require]
       81 GETTABLEKS                       R13 R0 K12 ["Src"]
       83 GETTABLEKS                       R13 R13 K20 ["Resources"]
       85 GETTABLEKS                       R13 R13 K21 ["Constants"]
       87 CALL                             R12 1 1
       88 GETIMPORT                        R13 K5 [require]
       90 GETTABLEKS                       R14 R0 K12 ["Src"]
       92 GETTABLEKS                       R14 R14 K22 ["Flags"]
       94 GETTABLEKS                       R14 R14 K23 ["getFFlagAmrEnableDraftStatus"]
       96 CALL                             R13 1 1
       97 GETIMPORT                        R14 K5 [require]
       99 GETTABLEKS                       R15 R0 K12 ["Src"]
      101 GETTABLEKS                       R15 R15 K22 ["Flags"]
      103 GETTABLEKS                       R15 R15 K24 ["getFFlagAmrMemoizeBrowserItems"]
      105 CALL                             R14 1 1
      106 NEWTABLE                         R15 32 0
      108 SETTABLEKS                       R15 R15 K25 ["__index"]
      110 DUPCLOSURE                       R16 K26 [PROTO_0]
      111 DUPCLOSURE                       R17 K27 [PROTO_1]
      112 CAPTURE                          VAL R5
      113 DUPCLOSURE                       R18 K28 [PROTO_2]
      114 CAPTURE                          VAL R3
      115 DUPCLOSURE                       R19 K29 [PROTO_3]
      116 CAPTURE                          VAL R15
      117 CAPTURE                          VAL R12
      118 CAPTURE                          VAL R5
      119 CAPTURE                          VAL R11
      120 SETTABLEKS                       R19 R15 K30 ["new"]
      122 DUPCLOSURE                       R19 K31 [PROTO_4]
      123 CAPTURE                          VAL R12
      124 CAPTURE                          VAL R5
      125 SETTABLEKS                       R19 R15 K32 ["reset"]
      127 DUPCLOSURE                       R19 K33 [PROTO_5]
      128 CAPTURE                          VAL R14
      129 CAPTURE                          VAL R3
      130 SETTABLEKS                       R19 R15 K34 ["updateItemField"]
      132 DUPCLOSURE                       R19 K35 [PROTO_6]
      133 SETTABLEKS                       R19 R15 K36 ["getTotalItemCount"]
      135 DUPCLOSURE                       R19 K37 [PROTO_7]
      136 SETTABLEKS                       R19 R15 K38 ["getMaxItems"]
      138 DUPCLOSURE                       R19 K39 [PROTO_8]
      139 CAPTURE                          VAL R3
      140 SETTABLEKS                       R19 R15 K40 ["getScopeItemCount"]
      142 DUPCLOSURE                       R19 K41 [PROTO_9]
      143 SETTABLEKS                       R19 R15 K42 ["scopeHasFieldValue"]
      145 DUPCLOSURE                       R19 K43 [PROTO_10]
      146 CAPTURE                          VAL R12
      147 SETTABLEKS                       R19 R15 K44 ["getScopeCacheFetchProgress"]
      149 DUPCLOSURE                       R19 K45 [PROTO_11]
      150 SETTABLEKS                       R19 R15 K46 ["findPathsWithFieldValue"]
      152 DUPCLOSURE                       R19 K47 [PROTO_12]
      153 CAPTURE                          VAL R3
      154 SETTABLEKS                       R19 R15 K48 ["getItemField"]
      156 DUPCLOSURE                       R19 K49 [PROTO_13]
      157 SETTABLEKS                       R19 R15 K50 ["moveItem"]
      159 DUPCLOSURE                       R19 K51 [PROTO_14]
      160 CAPTURE                          VAL R5
      161 CAPTURE                          VAL R3
      162 SETTABLEKS                       R19 R15 K52 ["_getItemAtIndex"]
      164 DUPCLOSURE                       R19 K53 [PROTO_15]
      165 SETTABLEKS                       R19 R15 K54 ["_hasItem"]
      167 DUPCLOSURE                       R19 K55 [PROTO_16]
      168 SETTABLEKS                       R19 R15 K56 ["getData"]
      170 DUPCLOSURE                       R19 K57 [PROTO_17]
      171 SETTABLEKS                       R19 R15 K58 ["_getItemIndex"]
      173 DUPCLOSURE                       R19 K59 [PROTO_18]
      174 SETTABLEKS                       R19 R15 K60 ["getItem"]
      176 DUPCLOSURE                       R19 K61 [PROTO_19]
      177 CAPTURE                          VAL R14
      178 CAPTURE                          VAL R5
      179 CAPTURE                          VAL R3
      180 SETTABLEKS                       R19 R15 K62 ["_updateItem"]
      182 DUPCLOSURE                       R19 K63 [PROTO_20]
      183 CAPTURE                          VAL R9
      184 CAPTURE                          VAL R3
      185 CAPTURE                          VAL R13
      186 CAPTURE                          VAL R14
      187 SETTABLEKS                       R19 R15 K64 ["addItem"]
      189 DUPCLOSURE                       R19 K65 [PROTO_21]
      190 CAPTURE                          VAL R9
      191 SETTABLEKS                       R19 R15 K66 ["_swapAndPop"]
      193 DUPCLOSURE                       R19 K67 [PROTO_22]
      194 CAPTURE                          VAL R9
      195 SETTABLEKS                       R19 R15 K68 ["removeItem"]
      197 DUPCLOSURE                       R19 K69 [PROTO_23]
      198 SETTABLEKS                       R19 R15 K70 ["hasScope"]
      200 DUPCLOSURE                       R19 K71 [PROTO_24]
      201 SETTABLEKS                       R19 R15 K72 ["getScope"]
      203 DUPCLOSURE                       R19 K73 [PROTO_25]
      204 CAPTURE                          VAL R12
      205 CAPTURE                          VAL R9
      206 SETTABLEKS                       R19 R15 K74 ["addRecent"]
      208 DUPCLOSURE                       R19 K75 [PROTO_26]
      209 CAPTURE                          VAL R12
      210 SETTABLEKS                       R19 R15 K76 ["clearRecent"]
      212 DUPCLOSURE                       R19 K77 [PROTO_27]
      213 SETTABLEKS                       R19 R15 K78 ["addScope"]
      215 DUPCLOSURE                       R19 K79 [PROTO_28]
      216 SETTABLEKS                       R19 R15 K80 ["removeScope"]
      218 DUPCLOSURE                       R19 K81 [PROTO_29]
      219 CAPTURE                          VAL R8
      220 SETTABLEKS                       R19 R15 K82 ["_passesFilters"]
      222 DUPCLOSURE                       R19 K83 [PROTO_30]
      223 CAPTURE                          VAL R3
      224 CAPTURE                          VAL R7
      225 SETTABLEKS                       R19 R15 K84 ["_compareItemPaths"]
      227 DUPCLOSURE                       R19 K85 [PROTO_32]
      228 CAPTURE                          VAL R3
      229 SETTABLEKS                       R19 R15 K86 ["getSortedFilteredPaths"]
      231 DUPCLOSURE                       R19 K87 [PROTO_36]
      232 CAPTURE                          VAL R5
      233 CAPTURE                          VAL R3
      234 CAPTURE                          VAL R2
      235 SETTABLEKS                       R19 R15 K88 ["getSortedFilteredPathsForSearch"]
      237 DUPCLOSURE                       R19 K89 [PROTO_38]
      238 CAPTURE                          VAL R6
      239 SETTABLEKS                       R19 R15 K90 ["updateSortedFilteredPaths"]
      241 RETURN                           R15 1
