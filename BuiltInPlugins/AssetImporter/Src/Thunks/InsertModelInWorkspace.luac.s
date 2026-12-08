PROTO_0:
        0 LOADK                            R5 K0 ["Model"]
        1 NAMECALL                         R3 R1 K1 ["IsA"]
        3 CALL                             R3 2 1
        4 JUMPIFNOT                        R3 ; [+4]
        5 NAMECALL                         R2 R1 K2 ["GetModelCFrame"]
        7 CALL                             R2 1 1
        8 JUMP                             ; [+2]
        9 GETTABLEKS                       R2 R1 K3 ["CFrame"]
       11 LOADK                            R6 K0 ["Model"]
       12 NAMECALL                         R4 R1 K1 ["IsA"]
       14 CALL                             R4 2 1
       15 JUMPIFNOT                        R4 ; [+4]
       16 NAMECALL                         R3 R1 K4 ["GetExtentsSize"]
       18 CALL                             R3 1 1
       19 JUMP                             ; [+2]
       20 GETTABLEKS                       R3 R1 K5 ["Size"]
       22 MOVE                             R6 R2
       23 MOVE                             R7 R3
       24 NAMECALL                         R4 R0 K6 ["zoomToExtents"]
       26 CALL                             R4 3 0
       27 RETURN                           R0 0

PROTO_1:
        0 GETTABLEKS                       R4 R1 K0 ["InsertInWorkspace"]
        2 JUMPIF                           R4 ; [+1]
        3 RETURN                           R0 0
        4 GETUPVAL                         R4 0
        5 CALL                             R4 0 1
        6 JUMPIFNOT                        R4 ; [+15]
        7 GETTABLEKS                       R4 R0 K1 ["Instance"]
        9 JUMPIFNOTEQKNIL                  R4 ; [+2]
       11 RETURN                           R0 0
       12 GETUPVAL                         R4 1
       13 GETTABLEKS                       R4 R4 K2 ["Utils"]
       15 GETTABLEKS                       R4 R4 K3 ["publishUploadResultsForInsert"]
       17 MOVE                             R5 R3
       18 MOVE                             R6 R0
       19 CALL                             R4 2 1
       20 JUMPIF                           R4 ; [+1]
       21 RETURN                           R0 0
       22 GETTABLEKS                       R4 R0 K1 ["Instance"]
       24 LOADNIL                          R5
       25 GETTABLEKS                       R6 R1 K4 ["AddModelToInventory"]
       27 JUMPIFNOT                        R6 ; [+14]
       28 GETTABLEKS                       R6 R1 K5 ["ShouldImport"]
       30 JUMPIFNOT                        R6 ; [+11]
       31 GETTABLEKS                       R6 R0 K6 ["AssetIds"]
       33 GETTABLEKS                       R8 R1 K7 ["Id"]
       35 FASTCALL1                        TOSTRING R8 ; [+2]
       36 GETIMPORT                        R7 K9 [tostring]
       38 CALL                             R7 1 1
       39 GETTABLE                         R5 R6 R7
       40 SETTABLEKS                       R5 R4 K10 ["SourceAssetId"]
       42 GETTABLEKS                       R6 R1 K4 ["AddModelToInventory"]
       44 JUMPIFNOT                        R6 ; [+36]
       45 GETTABLEKS                       R6 R1 K5 ["ShouldImport"]
       47 JUMPIFNOT                        R6 ; [+33]
       48 GETTABLEKS                       R6 R1 K11 ["ImportAsPackage"]
       50 JUMPIFNOT                        R6 ; [+30]
       51 LOADK                            R6 K12 ["rbxassetid://%d"]
       52 GETTABLEKS                       R10 R0 K6 ["AssetIds"]
       54 GETTABLEKS                       R12 R1 K7 ["Id"]
       56 FASTCALL1                        TOSTRING R12 ; [+2]
       57 GETIMPORT                        R11 K9 [tostring]
       59 CALL                             R11 1 1
       60 GETTABLE                         R9 R10 R11
       61 NAMECALL                         R7 R6 K13 ["format"]
       63 CALL                             R7 2 1
       64 MOVE                             R6 R7
       65 GETUPVAL                         R8 2
       66 GETTABLEKS                       R8 R8 K14 ["LoadPackageAssetAsync"]
       68 GETUPVAL                         R9 2
       69 MOVE                             R10 R6
       70 FASTPCALL                        pcall 3 ; [+2]
       71 GETIMPORT                        R7 K16 [pcall]
       73 CALL                             R7 3 2
       74 JUMPIF                           R7 ; [+5]
       75 GETIMPORT                        R9 K18 [error]
       77 LOADK                            R10 K19 ["Error trying to insert asset from import"]
       78 CALL                             R9 1 0
       79 RETURN                           R0 0
       80 GETTABLEN                        R4 R8 1
       81 JUMPIFNOTEQKNIL                  R4 ; [+2]
       83 RETURN                           R0 0
       84 GETUPVAL                         R6 3
       85 CALL                             R6 0 1
       86 JUMPIFNOT                        R6 ; [+49]
       87 GETUPVAL                         R6 4
       88 CALL                             R6 0 1
       89 JUMPIFNOT                        R6 ; [+46]
       90 GETUPVAL                         R6 5
       91 GETTABLEKS                       R6 R6 K20 ["IsAvatarModel"]
       93 MOVE                             R7 R4
       94 CALL                             R6 1 1
       95 JUMPIFNOT                        R6 ; [+40]
       96 GETUPVAL                         R6 5
       97 GETTABLEKS                       R6 R6 K21 ["CreateImportedFbxModel"]
       99 MOVE                             R7 R4
      100 CALL                             R6 1 1
      101 GETUPVAL                         R7 5
      102 GETTABLEKS                       R7 R7 K22 ["MakeExportVersion"]
      104 MOVE                             R8 R6
      105 CALL                             R7 1 0
      106 GETUPVAL                         R7 5
      107 GETTABLEKS                       R7 R7 K23 ["WatchForChanges"]
      109 MOVE                             R8 R6
      110 CALL                             R7 1 0
      111 GETUPVAL                         R7 6
      112 LOADK                            R9 K24 ["Insert imported avatar"]
      113 NAMECALL                         R7 R7 K25 ["SetWaypoint"]
      115 CALL                             R7 2 0
      116 JUMPIFNOT                        R2 ; [+18]
      117 GETUPVAL                         R7 7
      118 NEWTABLE                         R9 0 1
      120 MOVE                             R10 R6
      121 SETLIST                          R9 R10 1 [1]
      123 NAMECALL                         R7 R7 K26 ["Set"]
      125 CALL                             R7 2 0
      126 GETUPVAL                         R7 8
      127 GETIMPORT                        R8 K28 [game]
      129 GETTABLEKS                       R8 R8 K29 ["Workspace"]
      131 GETTABLEKS                       R8 R8 K30 ["CurrentCamera"]
      133 MOVE                             R9 R6
      134 CALL                             R7 2 0
      135 RETURN                           R0 0
      136 GETUPVAL                         R6 2
      137 MOVE                             R8 R4
      138 NAMECALL                         R6 R6 K31 ["Insert"]
      140 CALL                             R6 2 0
      141 GETTABLEKS                       R6 R1 K32 ["InsertWithScenePosition"]
      143 JUMPIF                           R6 ; [+19]
      144 GETUPVAL                         R6 9
      145 CALL                             R6 0 1
      146 LOADK                            R9 K33 ["Model"]
      147 NAMECALL                         R7 R4 K34 ["IsA"]
      149 CALL                             R7 2 1
      150 JUMPIFNOT                        R7 ; [+5]
      151 MOVE                             R9 R6
      152 NAMECALL                         R7 R4 K35 ["MoveTo"]
      154 CALL                             R7 2 0
      155 JUMP                             ; [+7]
      156 LOADK                            R9 K36 ["MeshPart"]
      157 NAMECALL                         R7 R4 K34 ["IsA"]
      159 CALL                             R7 2 1
      160 JUMPIFNOT                        R7 ; [+2]
      161 SETTABLEKS                       R6 R4 K37 ["Position"]
      163 GETUPVAL                         R6 6
      164 LOADK                            R8 K38 ["Insert imported asset"]
      165 NAMECALL                         R6 R6 K25 ["SetWaypoint"]
      167 CALL                             R6 2 0
      168 JUMPIFNOT                        R2 ; [+18]
      169 GETUPVAL                         R6 7
      170 NEWTABLE                         R8 0 1
      172 MOVE                             R9 R4
      173 SETLIST                          R8 R9 1 [1]
      175 NAMECALL                         R6 R6 K26 ["Set"]
      177 CALL                             R6 2 0
      178 GETUPVAL                         R6 8
      179 GETIMPORT                        R7 K28 [game]
      181 GETTABLEKS                       R7 R7 K29 ["Workspace"]
      183 GETTABLEKS                       R7 R7 K30 ["CurrentCamera"]
      185 MOVE                             R8 R4
      186 CALL                             R6 2 0
      187 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETUPVAL                         R2 2
        3 GETUPVAL                         R3 3
        4 GETUPVAL                         R4 4
        5 CALL                             R0 4 0
        6 RETURN                           R0 0

PROTO_3:
        0 NEWCLOSURE                       R4 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          VAL R0
        3 CAPTURE                          VAL R1
        4 CAPTURE                          VAL R2
        5 CAPTURE                          VAL R3
        6 RETURN                           R4 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssetImporter"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Src"]
       11 GETTABLEKS                       R2 R2 K7 ["Utility"]
       13 GETTABLEKS                       R2 R2 K8 ["Services"]
       15 CALL                             R1 1 1
       16 GETTABLEKS                       R2 R1 K9 ["GetService"]
       18 LOADK                            R3 K10 ["InsertService"]
       19 CALL                             R2 1 1
       20 GETTABLEKS                       R3 R1 K9 ["GetService"]
       22 LOADK                            R4 K11 ["Selection"]
       23 CALL                             R3 1 1
       24 GETTABLEKS                       R4 R1 K9 ["GetService"]
       26 LOADK                            R5 K12 ["ChangeHistoryService"]
       27 CALL                             R4 1 1
       28 GETIMPORT                        R5 K5 [require]
       30 GETTABLEKS                       R6 R0 K6 ["Src"]
       32 GETTABLEKS                       R6 R6 K7 ["Utility"]
       34 GETTABLEKS                       R6 R6 K13 ["getWorkspaceInsertPosition"]
       36 CALL                             R5 1 1
       37 GETIMPORT                        R6 K5 [require]
       39 GETTABLEKS                       R7 R0 K14 ["Packages"]
       41 GETTABLEKS                       R7 R7 K15 ["AssetInsertFramework"]
       43 CALL                             R6 1 1
       44 GETIMPORT                        R7 K5 [require]
       46 GETTABLEKS                       R8 R0 K6 ["Src"]
       48 GETTABLEKS                       R8 R8 K16 ["Flags"]
       50 GETTABLEKS                       R8 R8 K17 ["getFFlagInternalAvatarImportTools"]
       52 CALL                             R7 1 1
       53 GETIMPORT                        R8 K5 [require]
       55 GETTABLEKS                       R9 R0 K6 ["Src"]
       57 GETTABLEKS                       R9 R9 K16 ["Flags"]
       59 GETTABLEKS                       R9 R9 K18 ["getFFlagImporterPublishDraftAssetsOnInsert"]
       61 CALL                             R8 1 1
       62 GETIMPORT                        R9 K5 [require]
       64 GETTABLEKS                       R10 R0 K6 ["Src"]
       66 GETTABLEKS                       R10 R10 K7 ["Utility"]
       68 GETTABLEKS                       R10 R10 K19 ["hasInternalPermission"]
       70 CALL                             R9 1 1
       71 GETIMPORT                        R10 K5 [require]
       73 GETTABLEKS                       R11 R0 K6 ["Src"]
       75 GETTABLEKS                       R11 R11 K7 ["Utility"]
       77 GETTABLEKS                       R11 R11 K20 ["RigSetup"]
       79 GETTABLEKS                       R11 R11 K20 ["RigSetup"]
       81 CALL                             R10 1 1
       82 DUPCLOSURE                       R11 K21 [PROTO_0]
       83 DUPCLOSURE                       R12 K22 [PROTO_1]
       84 CAPTURE                          VAL R8
       85 CAPTURE                          VAL R6
       86 CAPTURE                          VAL R2
       87 CAPTURE                          VAL R7
       88 CAPTURE                          VAL R9
       89 CAPTURE                          VAL R10
       90 CAPTURE                          VAL R4
       91 CAPTURE                          VAL R3
       92 CAPTURE                          VAL R11
       93 CAPTURE                          VAL R5
       94 DUPCLOSURE                       R13 K23 [PROTO_3]
       95 CAPTURE                          VAL R12
       96 RETURN                           R13 1
