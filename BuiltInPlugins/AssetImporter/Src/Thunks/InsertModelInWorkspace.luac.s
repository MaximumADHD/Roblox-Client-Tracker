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
        6 JUMPIFNOT                        R4 ; [+11]
        7 GETTABLEKS                       R4 R0 K1 ["Instance"]
        9 JUMPIFNOTEQKNIL                  R4 ; [+2]
       11 RETURN                           R0 0
       12 GETUPVAL                         R4 1
       13 MOVE                             R5 R3
       14 MOVE                             R6 R0
       15 CALL                             R4 2 1
       16 JUMPIF                           R4 ; [+1]
       17 RETURN                           R0 0
       18 GETTABLEKS                       R4 R0 K1 ["Instance"]
       20 LOADNIL                          R5
       21 GETTABLEKS                       R6 R1 K2 ["AddModelToInventory"]
       23 JUMPIFNOT                        R6 ; [+23]
       24 GETTABLEKS                       R6 R1 K3 ["ShouldImport"]
       26 JUMPIFNOT                        R6 ; [+20]
       27 GETUPVAL                         R6 2
       28 CALL                             R6 0 1
       29 JUMPIFNOT                        R6 ; [+10]
       30 GETTABLEKS                       R6 R0 K4 ["AssetIds"]
       32 GETTABLEKS                       R8 R1 K5 ["Id"]
       34 FASTCALL1                        TOSTRING R8 ; [+2]
       35 GETIMPORT                        R7 K7 [tostring]
       37 CALL                             R7 1 1
       38 GETTABLE                         R5 R6 R7
       39 JUMP                             ; [+5]
       40 GETTABLEKS                       R6 R0 K4 ["AssetIds"]
       42 GETTABLEKS                       R7 R1 K5 ["Id"]
       44 GETTABLE                         R5 R6 R7
       45 SETTABLEKS                       R5 R4 K8 ["SourceAssetId"]
       47 GETTABLEKS                       R6 R1 K2 ["AddModelToInventory"]
       49 JUMPIFNOT                        R6 ; [+49]
       50 GETTABLEKS                       R6 R1 K3 ["ShouldImport"]
       52 JUMPIFNOT                        R6 ; [+46]
       53 GETTABLEKS                       R6 R1 K9 ["ImportAsPackage"]
       55 JUMPIFNOT                        R6 ; [+43]
       56 LOADK                            R6 K10 ["rbxassetid://%d"]
       57 GETUPVAL                         R7 2
       58 CALL                             R7 0 1
       59 JUMPIFNOT                        R7 ; [+14]
       60 GETTABLEKS                       R10 R0 K4 ["AssetIds"]
       62 GETTABLEKS                       R12 R1 K5 ["Id"]
       64 FASTCALL1                        TOSTRING R12 ; [+2]
       65 GETIMPORT                        R11 K7 [tostring]
       67 CALL                             R11 1 1
       68 GETTABLE                         R9 R10 R11
       69 NAMECALL                         R7 R6 K11 ["format"]
       71 CALL                             R7 2 1
       72 MOVE                             R6 R7
       73 JUMP                             ; [+9]
       74 GETTABLEKS                       R10 R0 K4 ["AssetIds"]
       76 GETTABLEKS                       R11 R1 K5 ["Id"]
       78 GETTABLE                         R9 R10 R11
       79 NAMECALL                         R7 R6 K11 ["format"]
       81 CALL                             R7 2 1
       82 MOVE                             R6 R7
       83 GETUPVAL                         R8 3
       84 GETTABLEKS                       R8 R8 K12 ["LoadPackageAssetAsync"]
       86 GETUPVAL                         R9 3
       87 MOVE                             R10 R6
       88 FASTPCALL                        pcall 3 ; [+2]
       89 GETIMPORT                        R7 K14 [pcall]
       91 CALL                             R7 3 2
       92 JUMPIF                           R7 ; [+5]
       93 GETIMPORT                        R9 K16 [error]
       95 LOADK                            R10 K17 ["Error trying to insert asset from import"]
       96 CALL                             R9 1 0
       97 RETURN                           R0 0
       98 GETTABLEN                        R4 R8 1
       99 JUMPIFNOTEQKNIL                  R4 ; [+2]
      101 RETURN                           R0 0
      102 GETUPVAL                         R6 4
      103 CALL                             R6 0 1
      104 JUMPIFNOT                        R6 ; [+49]
      105 GETUPVAL                         R6 5
      106 CALL                             R6 0 1
      107 JUMPIFNOT                        R6 ; [+46]
      108 GETUPVAL                         R6 6
      109 GETTABLEKS                       R6 R6 K18 ["IsAvatarModel"]
      111 MOVE                             R7 R4
      112 CALL                             R6 1 1
      113 JUMPIFNOT                        R6 ; [+40]
      114 GETUPVAL                         R6 6
      115 GETTABLEKS                       R6 R6 K19 ["CreateImportedFbxModel"]
      117 MOVE                             R7 R4
      118 CALL                             R6 1 1
      119 GETUPVAL                         R7 6
      120 GETTABLEKS                       R7 R7 K20 ["MakeExportVersion"]
      122 MOVE                             R8 R6
      123 CALL                             R7 1 0
      124 GETUPVAL                         R7 6
      125 GETTABLEKS                       R7 R7 K21 ["WatchForChanges"]
      127 MOVE                             R8 R6
      128 CALL                             R7 1 0
      129 GETUPVAL                         R7 7
      130 LOADK                            R9 K22 ["Insert imported avatar"]
      131 NAMECALL                         R7 R7 K23 ["SetWaypoint"]
      133 CALL                             R7 2 0
      134 JUMPIFNOT                        R2 ; [+18]
      135 GETUPVAL                         R7 8
      136 NEWTABLE                         R9 0 1
      138 MOVE                             R10 R6
      139 SETLIST                          R9 R10 1 [1]
      141 NAMECALL                         R7 R7 K24 ["Set"]
      143 CALL                             R7 2 0
      144 GETUPVAL                         R7 9
      145 GETIMPORT                        R8 K26 [game]
      147 GETTABLEKS                       R8 R8 K27 ["Workspace"]
      149 GETTABLEKS                       R8 R8 K28 ["CurrentCamera"]
      151 MOVE                             R9 R6
      152 CALL                             R7 2 0
      153 RETURN                           R0 0
      154 GETUPVAL                         R6 3
      155 MOVE                             R8 R4
      156 NAMECALL                         R6 R6 K29 ["Insert"]
      158 CALL                             R6 2 0
      159 GETTABLEKS                       R6 R1 K30 ["InsertWithScenePosition"]
      161 JUMPIF                           R6 ; [+19]
      162 GETUPVAL                         R6 10
      163 CALL                             R6 0 1
      164 LOADK                            R9 K31 ["Model"]
      165 NAMECALL                         R7 R4 K32 ["IsA"]
      167 CALL                             R7 2 1
      168 JUMPIFNOT                        R7 ; [+5]
      169 MOVE                             R9 R6
      170 NAMECALL                         R7 R4 K33 ["MoveTo"]
      172 CALL                             R7 2 0
      173 JUMP                             ; [+7]
      174 LOADK                            R9 K34 ["MeshPart"]
      175 NAMECALL                         R7 R4 K32 ["IsA"]
      177 CALL                             R7 2 1
      178 JUMPIFNOT                        R7 ; [+2]
      179 SETTABLEKS                       R6 R4 K35 ["Position"]
      181 GETUPVAL                         R6 7
      182 LOADK                            R8 K36 ["Insert imported asset"]
      183 NAMECALL                         R6 R6 K23 ["SetWaypoint"]
      185 CALL                             R6 2 0
      186 JUMPIFNOT                        R2 ; [+18]
      187 GETUPVAL                         R6 8
      188 NEWTABLE                         R8 0 1
      190 MOVE                             R9 R4
      191 SETLIST                          R8 R9 1 [1]
      193 NAMECALL                         R6 R6 K24 ["Set"]
      195 CALL                             R6 2 0
      196 GETUPVAL                         R6 9
      197 GETIMPORT                        R7 K26 [game]
      199 GETTABLEKS                       R7 R7 K27 ["Workspace"]
      201 GETTABLEKS                       R7 R7 K28 ["CurrentCamera"]
      203 MOVE                             R8 R4
      204 CALL                             R6 2 0
      205 RETURN                           R0 0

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
       39 GETTABLEKS                       R7 R0 K6 ["Src"]
       41 GETTABLEKS                       R7 R7 K7 ["Utility"]
       43 GETTABLEKS                       R7 R7 K14 ["publishDraftAssetsForInsert"]
       45 CALL                             R6 1 1
       46 GETIMPORT                        R7 K5 [require]
       48 GETTABLEKS                       R8 R0 K6 ["Src"]
       50 GETTABLEKS                       R8 R8 K15 ["Flags"]
       52 GETTABLEKS                       R8 R8 K16 ["getFFlagCinFixUploadResults"]
       54 CALL                             R7 1 1
       55 GETIMPORT                        R8 K5 [require]
       57 GETTABLEKS                       R9 R0 K6 ["Src"]
       59 GETTABLEKS                       R9 R9 K15 ["Flags"]
       61 GETTABLEKS                       R9 R9 K17 ["getFFlagInternalAvatarImportTools"]
       63 CALL                             R8 1 1
       64 GETIMPORT                        R9 K5 [require]
       66 GETTABLEKS                       R10 R0 K6 ["Src"]
       68 GETTABLEKS                       R10 R10 K15 ["Flags"]
       70 GETTABLEKS                       R10 R10 K18 ["getFFlagImporterPublishDraftAssetsOnInsert"]
       72 CALL                             R9 1 1
       73 GETIMPORT                        R10 K5 [require]
       75 GETTABLEKS                       R11 R0 K6 ["Src"]
       77 GETTABLEKS                       R11 R11 K7 ["Utility"]
       79 GETTABLEKS                       R11 R11 K19 ["hasInternalPermission"]
       81 CALL                             R10 1 1
       82 GETIMPORT                        R11 K5 [require]
       84 GETTABLEKS                       R12 R0 K6 ["Src"]
       86 GETTABLEKS                       R12 R12 K7 ["Utility"]
       88 GETTABLEKS                       R12 R12 K20 ["RigSetup"]
       90 GETTABLEKS                       R12 R12 K20 ["RigSetup"]
       92 CALL                             R11 1 1
       93 DUPCLOSURE                       R12 K21 [PROTO_0]
       94 DUPCLOSURE                       R13 K22 [PROTO_1]
       95 CAPTURE                          VAL R9
       96 CAPTURE                          VAL R6
       97 CAPTURE                          VAL R7
       98 CAPTURE                          VAL R2
       99 CAPTURE                          VAL R8
      100 CAPTURE                          VAL R10
      101 CAPTURE                          VAL R11
      102 CAPTURE                          VAL R4
      103 CAPTURE                          VAL R3
      104 CAPTURE                          VAL R12
      105 CAPTURE                          VAL R5
      106 DUPCLOSURE                       R14 K23 [PROTO_3]
      107 CAPTURE                          VAL R13
      108 RETURN                           R14 1
