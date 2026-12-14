MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssetManagement"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 DUPTABLE                         R1 K23 [{"browseAssetsAsync", "checkAssetsPermissionsAsync", "createFolderAsync", "createPlaceAsync", "deleteFolderAsync", "fetchAssetInfoAsync", "fetchAssetPermissionsAsync", "fetchFoldersAsync", "fetchGroupsAsync", "fetchInventoryFolderReadyAsync", "fetchPluginInfoAsync", "fetchToolboxTechnicalDetailsAsync", "fetchUniverseInfoAsync", "grantAssetsPermissionsAsync", "getItemParentsAsync", "moveItemsAsync", "removePlaceAsync", "renamePlaceAsync", "updateFolderMetadataAsync"}]
        8 GETIMPORT                        R2 K25 [require]
       10 GETTABLEKS                       R3 R0 K26 ["Networking"]
       12 GETTABLEKS                       R3 R3 K4 ["browseAssetsAsync"]
       14 CALL                             R2 1 1
       15 SETTABLEKS                       R2 R1 K4 ["browseAssetsAsync"]
       17 GETIMPORT                        R2 K25 [require]
       19 GETTABLEKS                       R3 R0 K26 ["Networking"]
       21 GETTABLEKS                       R3 R3 K5 ["checkAssetsPermissionsAsync"]
       23 CALL                             R2 1 1
       24 SETTABLEKS                       R2 R1 K5 ["checkAssetsPermissionsAsync"]
       26 GETIMPORT                        R2 K25 [require]
       28 GETTABLEKS                       R3 R0 K26 ["Networking"]
       30 GETTABLEKS                       R3 R3 K6 ["createFolderAsync"]
       32 CALL                             R2 1 1
       33 SETTABLEKS                       R2 R1 K6 ["createFolderAsync"]
       35 GETIMPORT                        R2 K25 [require]
       37 GETTABLEKS                       R3 R0 K26 ["Networking"]
       39 GETTABLEKS                       R3 R3 K7 ["createPlaceAsync"]
       41 CALL                             R2 1 1
       42 SETTABLEKS                       R2 R1 K7 ["createPlaceAsync"]
       44 GETIMPORT                        R2 K25 [require]
       46 GETTABLEKS                       R3 R0 K26 ["Networking"]
       48 GETTABLEKS                       R3 R3 K8 ["deleteFolderAsync"]
       50 CALL                             R2 1 1
       51 SETTABLEKS                       R2 R1 K8 ["deleteFolderAsync"]
       53 GETIMPORT                        R2 K25 [require]
       55 GETTABLEKS                       R3 R0 K26 ["Networking"]
       57 GETTABLEKS                       R3 R3 K9 ["fetchAssetInfoAsync"]
       59 CALL                             R2 1 1
       60 SETTABLEKS                       R2 R1 K9 ["fetchAssetInfoAsync"]
       62 GETIMPORT                        R2 K25 [require]
       64 GETTABLEKS                       R3 R0 K26 ["Networking"]
       66 GETTABLEKS                       R3 R3 K10 ["fetchAssetPermissionsAsync"]
       68 CALL                             R2 1 1
       69 SETTABLEKS                       R2 R1 K10 ["fetchAssetPermissionsAsync"]
       71 GETIMPORT                        R2 K25 [require]
       73 GETTABLEKS                       R3 R0 K26 ["Networking"]
       75 GETTABLEKS                       R3 R3 K11 ["fetchFoldersAsync"]
       77 CALL                             R2 1 1
       78 SETTABLEKS                       R2 R1 K11 ["fetchFoldersAsync"]
       80 GETIMPORT                        R2 K25 [require]
       82 GETTABLEKS                       R3 R0 K26 ["Networking"]
       84 GETTABLEKS                       R3 R3 K12 ["fetchGroupsAsync"]
       86 CALL                             R2 1 1
       87 SETTABLEKS                       R2 R1 K12 ["fetchGroupsAsync"]
       89 GETIMPORT                        R2 K25 [require]
       91 GETTABLEKS                       R3 R0 K26 ["Networking"]
       93 GETTABLEKS                       R3 R3 K13 ["fetchInventoryFolderReadyAsync"]
       95 CALL                             R2 1 1
       96 SETTABLEKS                       R2 R1 K13 ["fetchInventoryFolderReadyAsync"]
       98 GETIMPORT                        R2 K25 [require]
      100 GETTABLEKS                       R3 R0 K26 ["Networking"]
      102 GETTABLEKS                       R3 R3 K14 ["fetchPluginInfoAsync"]
      104 CALL                             R2 1 1
      105 SETTABLEKS                       R2 R1 K14 ["fetchPluginInfoAsync"]
      107 GETIMPORT                        R2 K25 [require]
      109 GETTABLEKS                       R3 R0 K26 ["Networking"]
      111 GETTABLEKS                       R3 R3 K15 ["fetchToolboxTechnicalDetailsAsync"]
      113 CALL                             R2 1 1
      114 SETTABLEKS                       R2 R1 K15 ["fetchToolboxTechnicalDetailsAsync"]
      116 GETIMPORT                        R2 K25 [require]
      118 GETTABLEKS                       R3 R0 K26 ["Networking"]
      120 GETTABLEKS                       R3 R3 K16 ["fetchUniverseInfoAsync"]
      122 CALL                             R2 1 1
      123 SETTABLEKS                       R2 R1 K16 ["fetchUniverseInfoAsync"]
      125 GETIMPORT                        R2 K25 [require]
      127 GETTABLEKS                       R3 R0 K26 ["Networking"]
      129 GETTABLEKS                       R3 R3 K17 ["grantAssetsPermissionsAsync"]
      131 CALL                             R2 1 1
      132 SETTABLEKS                       R2 R1 K17 ["grantAssetsPermissionsAsync"]
      134 GETIMPORT                        R2 K25 [require]
      136 GETTABLEKS                       R3 R0 K26 ["Networking"]
      138 GETTABLEKS                       R3 R3 K18 ["getItemParentsAsync"]
      140 CALL                             R2 1 1
      141 SETTABLEKS                       R2 R1 K18 ["getItemParentsAsync"]
      143 GETIMPORT                        R2 K25 [require]
      145 GETTABLEKS                       R3 R0 K26 ["Networking"]
      147 GETTABLEKS                       R3 R3 K19 ["moveItemsAsync"]
      149 CALL                             R2 1 1
      150 SETTABLEKS                       R2 R1 K19 ["moveItemsAsync"]
      152 GETIMPORT                        R2 K25 [require]
      154 GETTABLEKS                       R3 R0 K26 ["Networking"]
      156 GETTABLEKS                       R3 R3 K20 ["removePlaceAsync"]
      158 CALL                             R2 1 1
      159 SETTABLEKS                       R2 R1 K20 ["removePlaceAsync"]
      161 GETIMPORT                        R2 K25 [require]
      163 GETTABLEKS                       R3 R0 K26 ["Networking"]
      165 GETTABLEKS                       R3 R3 K21 ["renamePlaceAsync"]
      167 CALL                             R2 1 1
      168 SETTABLEKS                       R2 R1 K21 ["renamePlaceAsync"]
      170 GETIMPORT                        R2 K25 [require]
      172 GETTABLEKS                       R3 R0 K26 ["Networking"]
      174 GETTABLEKS                       R3 R3 K22 ["updateFolderMetadataAsync"]
      176 CALL                             R2 1 1
      177 SETTABLEKS                       R2 R1 K22 ["updateFolderMetadataAsync"]
      179 RETURN                           R1 1
