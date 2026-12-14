PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETUPVAL                         R2 2
        3 CALL                             R0 2 0
        4 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R2 R0 K0 ["responseBody"]
        3 GETTABLEKS                       R2 R2 K1 ["inventoryStatus"]
        5 CALL                             R1 1 1
        6 GETUPVAL                         R2 1
        7 GETTABLEKS                       R2 R2 K2 ["InventoryFolderStatus"]
        9 GETTABLEKS                       R2 R2 K3 ["FoldersReady"]
       11 JUMPIFNOTEQ                      R1 R2 ; [+9]
       13 GETUPVAL                         R2 2
       14 GETUPVAL                         R3 1
       15 GETTABLEKS                       R3 R3 K2 ["InventoryFolderStatus"]
       17 GETTABLEKS                       R3 R3 K3 ["FoldersReady"]
       19 CALL                             R2 1 0
       20 RETURN                           R0 0
       21 GETUPVAL                         R2 3
       22 GETUPVAL                         R3 4
       23 JUMPIFNOTLT                      R2 R3 ; [+31]
       25 GETUPVAL                         R3 3
       26 ADDK                             R2 R3 K4 [1]
       27 GETUPVAL                         R3 5
       28 LOADK                            R4 K5 ["Inventory status for %* is %*, retrying %*/%*..."]
       29 GETUPVAL                         R6 6
       30 GETTABLEKS                       R6 R6 K6 ["Uid"]
       32 MOVE                             R7 R1
       33 MOVE                             R8 R2
       34 GETUPVAL                         R9 4
       35 NAMECALL                         R4 R4 K7 ["format"]
       37 CALL                             R4 5 1
       38 CALL                             R3 1 0
       39 GETUPVAL                         R3 7
       40 GETTABLEKS                       R3 R3 K8 ["delay"]
       42 LOADN                            R5 2
       43 FASTCALL2                        MATH_POW R5 R2 ; [+4]
       45 MOVE                             R6 R2
       46 GETIMPORT                        R4 K11 [math.pow]
       48 CALL                             R4 2 1
       49 NEWCLOSURE                       R5 P0
       50 CAPTURE                          UPVAL U8
       51 CAPTURE                          UPVAL U2
       52 CAPTURE                          VAL R2
       53 CALL                             R3 2 0
       54 RETURN                           R0 0
       55 GETUPVAL                         R2 5
       56 LOADK                            R3 K12 ["Inventory status for %* is %*, not ready after %* retries"]
       57 GETUPVAL                         R5 6
       58 GETTABLEKS                       R5 R5 K6 ["Uid"]
       60 MOVE                             R6 R1
       61 GETUPVAL                         R7 4
       62 NAMECALL                         R3 R3 K7 ["format"]
       64 CALL                             R3 4 1
       65 CALL                             R2 1 0
       66 GETUPVAL                         R2 2
       67 GETUPVAL                         R3 1
       68 GETTABLEKS                       R3 R3 K2 ["InventoryFolderStatus"]
       70 GETTABLEKS                       R3 R3 K13 ["FoldersNotReady"]
       72 CALL                             R2 1 0
       73 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 LOADK                            R2 K0 ["Failed to fetch folder ready for %*: %*"]
        2 GETUPVAL                         R4 1
        3 GETTABLEKS                       R4 R4 K1 ["Uid"]
        5 GETUPVAL                         R6 2
        6 GETTABLEKS                       R6 R6 K2 ["toError"]
        8 MOVE                             R7 R0
        9 CALL                             R6 1 1
       10 GETTABLEKS                       R6 R6 K3 ["message"]
       12 FASTCALL1                        TOSTRING R6 ; [+2]
       13 GETIMPORT                        R5 K5 [tostring]
       15 CALL                             R5 1 1
       16 NAMECALL                         R2 R2 K6 ["format"]
       18 CALL                             R2 3 1
       19 CALL                             R1 1 0
       20 GETUPVAL                         R1 3
       21 GETUPVAL                         R2 4
       22 GETTABLEKS                       R2 R2 K7 ["InventoryFolderStatus"]
       24 GETTABLEKS                       R2 R2 K8 ["FoldersNotReady"]
       26 CALL                             R1 1 0
       27 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["CreateGetItemsRequest"]
        3 GETUPVAL                         R3 1
        4 GETTABLEKS                       R3 R3 K1 ["Id"]
        6 GETUPVAL                         R4 2
        7 LOADNIL                          R5
        8 GETUPVAL                         R6 3
        9 CALL                             R2 4 1
       10 NAMECALL                         R2 R2 K2 ["makeRequest"]
       12 CALL                             R2 1 1
       13 NEWCLOSURE                       R4 P0
       14 CAPTURE                          UPVAL U4
       15 CAPTURE                          UPVAL U5
       16 CAPTURE                          VAL R0
       17 CAPTURE                          VAL R1
       18 CAPTURE                          UPVAL U6
       19 CAPTURE                          UPVAL U7
       20 CAPTURE                          UPVAL U1
       21 CAPTURE                          UPVAL U8
       22 CAPTURE                          UPVAL U9
       23 NAMECALL                         R2 R2 K3 ["andThen"]
       25 CALL                             R2 2 1
       26 NEWCLOSURE                       R4 P1
       27 CAPTURE                          UPVAL U7
       28 CAPTURE                          UPVAL U1
       29 CAPTURE                          UPVAL U8
       30 CAPTURE                          VAL R0
       31 CAPTURE                          UPVAL U5
       32 NAMECALL                         R2 R2 K4 ["catch"]
       34 CALL                             R2 2 0
       35 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 LOADN                            R4 0
        3 CALL                             R2 2 0
        4 RETURN                           R0 0

PROTO_5:
        0 DUPTABLE                         R1 K2 [{[1] = 1}]
        1 GETUPVAL                         R2 0
        2 GETTABLEKS                       R2 R2 K3 ["convertScopeTypeToAccountType"]
        4 GETTABLEKS                       R3 R0 K4 ["Type"]
        6 CALL                             R2 1 1
        7 GETUPVAL                         R3 1
        8 CALL                             R3 0 1
        9 NEWCLOSURE                       R4 P0
       10 CAPTURE                          UPVAL U2
       11 CAPTURE                          VAL R0
       12 CAPTURE                          VAL R2
       13 CAPTURE                          VAL R1
       14 CAPTURE                          UPVAL U3
       15 CAPTURE                          UPVAL U4
       16 CAPTURE                          VAL R3
       17 CAPTURE                          UPVAL U5
       18 CAPTURE                          UPVAL U0
       19 CAPTURE                          VAL R4
       20 GETUPVAL                         R5 6
       21 GETTABLEKS                       R5 R5 K5 ["new"]
       23 NEWCLOSURE                       R6 P1
       24 CAPTURE                          VAL R4
       25 CALL                             R5 1 -1
       26 RETURN                           R5 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssetManagement"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETTABLEKS                       R1 R0 K4 ["Parent"]
        9 GETIMPORT                        R2 K6 [require]
       11 GETTABLEKS                       R3 R0 K7 ["Enums"]
       13 CALL                             R2 1 1
       14 GETIMPORT                        R3 K6 [require]
       16 GETTABLEKS                       R4 R0 K8 ["Networking"]
       18 GETTABLEKS                       R4 R4 K9 ["Types"]
       20 CALL                             R3 1 1
       21 GETIMPORT                        R4 K6 [require]
       23 GETTABLEKS                       R5 R1 K10 ["Promise"]
       25 CALL                             R4 1 1
       26 GETIMPORT                        R5 K6 [require]
       28 GETTABLEKS                       R6 R0 K8 ["Networking"]
       30 GETTABLEKS                       R6 R6 K11 ["Shared"]
       32 CALL                             R5 1 1
       33 GETIMPORT                        R6 K6 [require]
       35 GETTABLEKS                       R7 R0 K9 ["Types"]
       37 CALL                             R6 1 1
       38 GETIMPORT                        R7 K6 [require]
       40 GETTABLEKS                       R8 R0 K8 ["Networking"]
       42 GETTABLEKS                       R8 R8 K12 ["Urls"]
       44 CALL                             R7 1 1
       45 GETIMPORT                        R8 K6 [require]
       47 GETTABLEKS                       R9 R0 K13 ["Utils"]
       49 GETTABLEKS                       R9 R9 K14 ["convertInventoryFolderStatusStringToEnum"]
       51 CALL                             R8 1 1
       52 GETIMPORT                        R9 K6 [require]
       54 GETTABLEKS                       R10 R0 K13 ["Utils"]
       56 GETTABLEKS                       R10 R10 K15 ["logIfDebug"]
       58 CALL                             R9 1 1
       59 GETIMPORT                        R10 K6 [require]
       61 GETTABLEKS                       R11 R0 K16 ["Flags"]
       63 GETTABLEKS                       R11 R11 K17 ["getFIntAssetManagementFolderReadinessRetryCount"]
       65 CALL                             R10 1 1
       66 DUPCLOSURE                       R11 K18 [PROTO_5]
       67 CAPTURE                          VAL R5
       68 CAPTURE                          VAL R10
       69 CAPTURE                          VAL R7
       70 CAPTURE                          VAL R8
       71 CAPTURE                          VAL R2
       72 CAPTURE                          VAL R9
       73 CAPTURE                          VAL R4
       74 RETURN                           R11 1
