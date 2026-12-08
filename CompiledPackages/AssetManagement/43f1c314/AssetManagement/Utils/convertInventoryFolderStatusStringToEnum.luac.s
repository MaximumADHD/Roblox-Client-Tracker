PROTO_0:
        0 JUMPIF                           R0 ; [+2]
        1 LOADNIL                          R1
        2 RETURN                           R1 1
        3 GETUPVAL                         R1 0
        4 GETTABLEKS                       R1 R1 K0 ["InventoryFolderStatus"]
        6 GETTABLE                         R2 R1 R0
        7 JUMPIFNOT                        R2 ; [+2]
        8 GETTABLE                         R2 R1 R0
        9 RETURN                           R2 1
       10 JUMPIFNOTEQKS                    R0 K1 ["INVENTORY_STATUS_FOLDERS_READY"] ; [+7]
       12 GETUPVAL                         R2 0
       13 GETTABLEKS                       R2 R2 K0 ["InventoryFolderStatus"]
       15 GETTABLEKS                       R2 R2 K2 ["FoldersReady"]
       17 RETURN                           R2 1
       18 JUMPIFNOTEQKS                    R0 K3 ["INVENTORY_STATUS_FOLDERS_NOT_READY"] ; [+7]
       20 GETUPVAL                         R2 0
       21 GETTABLEKS                       R2 R2 K0 ["InventoryFolderStatus"]
       23 GETTABLEKS                       R2 R2 K4 ["FoldersNotReady"]
       25 RETURN                           R2 1
       26 JUMPIFNOTEQKS                    R0 K5 ["INVENTORY_STATUS_INVALID"] ; [+7]
       28 GETUPVAL                         R2 0
       29 GETTABLEKS                       R2 R2 K0 ["InventoryFolderStatus"]
       31 GETTABLEKS                       R2 R2 K6 ["Invalid"]
       33 RETURN                           R2 1
       34 LOADNIL                          R2
       35 RETURN                           R2 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssetManagement"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Enums"]
       11 CALL                             R1 1 1
       12 DUPCLOSURE                       R2 K7 [PROTO_0]
       13 CAPTURE                          VAL R1
       14 RETURN                           R2 1
