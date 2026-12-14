PROTO_0:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 1
        2 JUMPIFNOT                        R0 ; [+12]
        3 GETUPVAL                         R0 1
        4 CALL                             R0 0 1
        5 JUMPIFNOT                        R0 ; [+9]
        6 GETIMPORT                        R0 K1 [game]
        8 LOADK                            R2 K2 ["RunService"]
        9 NAMECALL                         R0 R0 K3 ["GetService"]
       11 CALL                             R0 2 1
       12 NAMECALL                         R0 R0 K4 ["IsEdit"]
       14 CALL                             R0 1 1
       15 RETURN                           R0 1

PROTO_1:
        0 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 LOADK                            R2 K0 ["TerrainMigration.PendingOpen"]
        2 GETUPVAL                         R3 1
        3 GETTABLEKS                       R3 R3 K1 ["get"]
        5 GETUPVAL                         R4 2
        6 CALL                             R3 1 -1
        7 NAMECALL                         R0 R0 K2 ["SetItem"]
        9 CALL                             R0 -1 0
       10 GETUPVAL                         R0 0
       11 LOADK                            R2 K3 ["TerrainMigration.OpenRequested"]
       12 NAMECALL                         R0 R0 K4 ["Fire"]
       14 CALL                             R0 2 0
       15 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+10]
        2 GETUPVAL                         R0 1
        3 LOADK                            R2 K0 ["TerrainMigration.PendingOpen"]
        4 NAMECALL                         R0 R0 K1 ["GetItem"]
        6 CALL                             R0 2 1
        7 GETUPVAL                         R1 2
        8 GETTABLEKS                       R1 R1 K2 ["format"]
       10 JUMPIFEQ                         R0 R1 ; [+2]
       12 RETURN                           R0 0
       13 GETUPVAL                         R0 1
       14 LOADK                            R2 K0 ["TerrainMigration.PendingOpen"]
       15 LOADK                            R3 K3 [""]
       16 NAMECALL                         R0 R0 K4 ["SetItem"]
       18 CALL                             R0 3 0
       19 GETUPVAL                         R0 3
       20 LOADB                            R1 1
       21 SETTABLEKS                       R1 R0 K5 ["Enabled"]
       23 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["get"]
        3 GETUPVAL                         R1 1
        4 CALL                             R0 1 1
        5 GETUPVAL                         R1 2
        6 GETTABLEKS                       R1 R1 K1 ["format"]
        8 JUMPIFNOTEQ                      R0 R1 ; [+35]
       10 GETUPVAL                         R0 3
       11 JUMPIFEQKB                       R0 TRUE ; [+8]
       13 LOADB                            R0 1
       14 SETUPVAL                         R0 3
       15 GETUPVAL                         R0 2
       16 GETTABLEKS                       R0 R0 K2 ["setAvailable"]
       18 LOADB                            R1 1
       19 CALL                             R0 1 0
       20 GETUPVAL                         R0 3
       21 JUMPIFNOT                        R0 ; [+55]
       22 GETUPVAL                         R0 4
       23 LOADK                            R2 K3 ["TerrainMigration.PendingOpen"]
       24 NAMECALL                         R0 R0 K4 ["GetItem"]
       26 CALL                             R0 2 1
       27 GETUPVAL                         R1 2
       28 GETTABLEKS                       R1 R1 K1 ["format"]
       30 JUMPIFEQ                         R0 R1 ; [+2]
       32 RETURN                           R0 0
       33 GETUPVAL                         R0 4
       34 LOADK                            R2 K3 ["TerrainMigration.PendingOpen"]
       35 LOADK                            R3 K5 [""]
       36 NAMECALL                         R0 R0 K6 ["SetItem"]
       38 CALL                             R0 3 0
       39 GETUPVAL                         R0 5
       40 LOADB                            R1 1
       41 SETTABLEKS                       R1 R0 K7 ["Enabled"]
       43 RETURN                           R0 0
       44 GETUPVAL                         R0 3
       45 JUMPIFEQKB                       R0 FALSE ; [+31]
       47 GETUPVAL                         R0 5
       48 GETTABLEKS                       R0 R0 K7 ["Enabled"]
       50 LOADB                            R1 0
       51 SETUPVAL                         R1 3
       52 GETUPVAL                         R1 2
       53 GETTABLEKS                       R1 R1 K2 ["setAvailable"]
       55 LOADB                            R2 0
       56 CALL                             R1 1 0
       57 GETUPVAL                         R1 5
       58 LOADB                            R2 0
       59 SETTABLEKS                       R2 R1 K7 ["Enabled"]
       61 JUMPIFNOT                        R0 ; [+15]
       62 GETUPVAL                         R1 4
       63 LOADK                            R3 K3 ["TerrainMigration.PendingOpen"]
       64 GETUPVAL                         R4 0
       65 GETTABLEKS                       R4 R4 K0 ["get"]
       67 GETUPVAL                         R5 1
       68 CALL                             R4 1 -1
       69 NAMECALL                         R1 R1 K6 ["SetItem"]
       71 CALL                             R1 -1 0
       72 GETUPVAL                         R1 4
       73 LOADK                            R3 K8 ["TerrainMigration.OpenRequested"]
       74 NAMECALL                         R1 R1 K9 ["Fire"]
       76 CALL                             R1 2 0
       77 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOTEQKB                    R0 FALSE ; [+24]
        3 GETUPVAL                         R0 1
        4 GETTABLEKS                       R0 R0 K0 ["Enabled"]
        6 JUMPIFNOT                        R0 ; [+19]
        7 GETUPVAL                         R0 1
        8 LOADB                            R1 0
        9 SETTABLEKS                       R1 R0 K0 ["Enabled"]
       11 GETUPVAL                         R0 2
       12 LOADK                            R2 K1 ["TerrainMigration.PendingOpen"]
       13 GETUPVAL                         R3 3
       14 GETTABLEKS                       R3 R3 K2 ["get"]
       16 GETUPVAL                         R4 4
       17 CALL                             R3 1 -1
       18 NAMECALL                         R0 R0 K3 ["SetItem"]
       20 CALL                             R0 -1 0
       21 GETUPVAL                         R0 2
       22 LOADK                            R2 K4 ["TerrainMigration.OpenRequested"]
       23 NAMECALL                         R0 R0 K5 ["Fire"]
       25 CALL                             R0 2 0
       26 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Disconnect"]
        3 CALL                             R0 1 0
        4 GETUPVAL                         R0 1
        5 LOADNIL                          R1
        6 LOADNIL                          R2
        7 FORGPREP                         R0
        8 NAMECALL                         R5 R4 K0 ["Disconnect"]
       10 CALL                             R5 1 0
       11 FORGLOOP                         R0 2 ; [-4]
       13 GETIMPORT                        R0 K3 [table.clear]
       15 GETUPVAL                         R1 1
       16 CALL                             R0 1 0
       17 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["isEnabled"]
        3 CALL                             R1 0 1
        4 JUMPIF                           R1 ; [+2]
        5 DUPCLOSURE                       R1 K1 [PROTO_1]
        6 RETURN                           R1 1
        7 GETIMPORT                        R1 K3 [game]
        9 LOADK                            R3 K4 ["MemStorageService"]
       10 NAMECALL                         R1 R1 K5 ["GetService"]
       12 CALL                             R1 2 1
       13 GETTABLEKS                       R2 R0 K6 ["terrain"]
       15 JUMPIF                           R2 ; [+6]
       16 GETIMPORT                        R2 K8 [workspace]
       18 LOADK                            R4 K9 ["Terrain"]
       19 NAMECALL                         R2 R2 K10 ["FindFirstChildOfClass"]
       21 CALL                             R2 2 1
       22 GETTABLEKS                       R3 R0 K11 ["widget"]
       24 LOADNIL                          R4
       25 NEWCLOSURE                       R5 P1
       26 CAPTURE                          VAL R1
       27 CAPTURE                          UPVAL U1
       28 CAPTURE                          VAL R2
       29 NEWCLOSURE                       R6 P2
       30 CAPTURE                          REF R4
       31 CAPTURE                          VAL R1
       32 CAPTURE                          VAL R0
       33 CAPTURE                          VAL R3
       34 NEWCLOSURE                       R7 P3
       35 CAPTURE                          UPVAL U1
       36 CAPTURE                          VAL R2
       37 CAPTURE                          VAL R0
       38 CAPTURE                          REF R4
       39 CAPTURE                          VAL R1
       40 CAPTURE                          VAL R3
       41 LOADK                            R10 K12 ["TerrainMigration.OpenRequested"]
       42 MOVE                             R11 R6
       43 NAMECALL                         R8 R1 K13 ["Bind"]
       45 CALL                             R8 3 1
       46 NEWTABLE                         R9 0 1
       48 LOADK                            R12 K14 ["Enabled"]
       49 NAMECALL                         R10 R3 K15 ["GetPropertyChangedSignal"]
       51 CALL                             R10 2 1
       52 NEWCLOSURE                       R12 P4
       53 CAPTURE                          REF R4
       54 CAPTURE                          VAL R3
       55 CAPTURE                          VAL R1
       56 CAPTURE                          UPVAL U1
       57 CAPTURE                          VAL R2
       58 NAMECALL                         R10 R10 K16 ["Connect"]
       60 CALL                             R10 2 -1
       61 SETLIST                          R9 R10 -1 [1]
       63 JUMPIFNOT                        R2 ; [+14]
       64 MOVE                             R11 R9
       65 GETUPVAL                         R12 1
       66 GETTABLEKS                       R12 R12 K17 ["getChangedSignal"]
       68 MOVE                             R13 R2
       69 CALL                             R12 1 1
       70 MOVE                             R14 R7
       71 NAMECALL                         R12 R12 K16 ["Connect"]
       73 CALL                             R12 2 -1
       74 FASTCALL                         TABLE_INSERT ; [+2]
       75 GETIMPORT                        R10 K20 [table.insert]
       77 CALL                             R10 -1 0
       78 MOVE                             R10 R7
       79 CALL                             R10 0 0
       80 NEWCLOSURE                       R10 P5
       81 CAPTURE                          VAL R8
       82 CAPTURE                          VAL R9
       83 MOVE                             R12 R9
       84 GETTABLEKS                       R13 R0 K21 ["plugin"]
       86 GETTABLEKS                       R13 R13 K22 ["Unloading"]
       88 MOVE                             R15 R10
       89 NAMECALL                         R13 R13 K16 ["Connect"]
       91 CALL                             R13 2 -1
       92 FASTCALL                         TABLE_INSERT ; [+2]
       93 GETIMPORT                        R11 K20 [table.insert]
       95 CALL                             R11 -1 0
       96 CLOSEUPVALS                      R4
       97 RETURN                           R10 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["TerrainMigration"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["TerrainFormat"]
       11 CALL                             R1 1 1
       12 GETIMPORT                        R2 K5 [require]
       14 GETTABLEKS                       R3 R0 K7 ["Flags"]
       16 GETTABLEKS                       R3 R3 K8 ["getFFlagEnableSdfTerrainEditor"]
       18 CALL                             R2 1 1
       19 GETIMPORT                        R3 K5 [require]
       21 GETTABLEKS                       R4 R0 K7 ["Flags"]
       23 GETTABLEKS                       R4 R4 K9 ["getFFlagTerrainMigrationEditorSwitch"]
       25 CALL                             R3 1 1
       26 NEWTABLE                         R4 2 0
       28 DUPCLOSURE                       R5 K10 [PROTO_0]
       29 CAPTURE                          VAL R2
       30 CAPTURE                          VAL R3
       31 SETTABLEKS                       R5 R4 K11 ["isEnabled"]
       33 DUPCLOSURE                       R5 K12 [PROTO_7]
       34 CAPTURE                          VAL R4
       35 CAPTURE                          VAL R1
       36 SETTABLEKS                       R5 R4 K13 ["connect"]
       38 RETURN                           R4 1
