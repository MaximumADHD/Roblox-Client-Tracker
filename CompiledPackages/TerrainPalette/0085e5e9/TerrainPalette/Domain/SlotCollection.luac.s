PROTO_0:
        0 NEWTABLE                         R1 0 0
        2 MOVE                             R2 R0
        3 LOADNIL                          R3
        4 LOADNIL                          R4
        5 FORGPREP                         R2
        6 GETTABLEKS                       R7 R6 K0 ["slotIndex"]
        8 JUMPIFNOTEQKN                    R7 K1 [1] ; [+13]
       10 GETTABLEKS                       R7 R6 K2 ["material"]
       12 GETIMPORT                        R8 K6 [Enum.Material.Water]
       14 JUMPIFNOTEQ                      R7 R8 ; [+7]
       16 GETUPVAL                         R7 0
       17 CALL                             R7 0 1
       18 JUMPIFNOT                        R7 ; [+3]
       19 GETUPVAL                         R7 1
       20 CALL                             R7 0 1
       21 JUMPIF                           R7 ; [+4]
       22 GETTABLEKS                       R7 R6 K0 ["slotIndex"]
       24 LOADB                            R8 1
       25 SETTABLE                         R8 R1 R7
       26 FORGLOOP                         R2 2 ; [-21]
       28 GETUPVAL                         R2 2
       29 GETTABLEKS                       R2 R2 K7 ["FIRST_SLOT_INDEX"]
       31 GETUPVAL                         R3 1
       32 CALL                             R3 0 1
       33 JUMPIFNOT                        R3 ; [+6]
       34 GETUPVAL                         R3 0
       35 CALL                             R3 0 1
       36 JUMPIFNOT                        R3 ; [+2]
       37 LOADN                            R2 1
       38 JUMP                             ; [+1]
       39 LOADN                            R2 2
       40 MOVE                             R5 R2
       41 GETUPVAL                         R3 2
       42 GETTABLEKS                       R3 R3 K8 ["LAST_SLOT_INDEX"]
       44 LOADN                            R4 1
       45 FORNPREP                         R3
       46 GETTABLE                         R6 R1 R5
       47 JUMPIF                           R6 ; [+1]
       48 RETURN                           R5 1
       49 FORNLOOP                         R3
       50 LOADNIL                          R3
       51 RETURN                           R3 1

PROTO_1:
        0 NEWTABLE                         R2 0 0
        2 MOVE                             R3 R0
        3 LOADNIL                          R4
        4 LOADNIL                          R5
        5 FORGPREP                         R3
        6 GETTABLEKS                       R8 R7 K0 ["name"]
        8 LOADB                            R9 1
        9 SETTABLE                         R9 R2 R8
       10 FORGLOOP                         R3 2 ; [-5]
       12 LOADN                            R3 0
       13 MOVE                             R4 R1
       14 GETTABLE                         R5 R2 R4
       15 JUMPIFNOT                        R5 ; [+9]
       16 ADDK                             R3 R3 K1 [1]
       17 LOADK                            R5 K2 ["%*%*"]
       18 MOVE                             R7 R1
       19 MOVE                             R8 R3
       20 NAMECALL                         R5 R5 K3 ["format"]
       22 CALL                             R5 3 1
       23 MOVE                             R4 R5
       24 JUMPBACK                         ; [-11]
       25 RETURN                           R4 1

PROTO_2:
        0 NEWTABLE                         R2 0 0
        2 MOVE                             R3 R0
        3 LOADNIL                          R4
        4 LOADNIL                          R5
        5 FORGPREP                         R3
        6 GETTABLEKS                       R8 R7 K0 ["name"]
        8 LOADB                            R9 1
        9 SETTABLE                         R9 R2 R8
       10 FORGLOOP                         R3 2 ; [-5]
       12 LOADK                            R5 K1 ["^(.-)%s*(%d+)$"]
       13 NAMECALL                         R3 R1 K2 ["match"]
       15 CALL                             R3 2 2
       16 OR                               R3 R3 R1
       17 LOADN                            R5 1
       18 JUMPIFNOT                        R4 ; [+16]
       19 FASTCALL1                        TONUMBER R4 ; [+3]
       20 MOVE                             R8 R4
       21 GETIMPORT                        R7 K4 [tonumber]
       23 CALL                             R7 1 1
       24 LOADK                            R8 K5 ["Invalid numeric suffix: %*"]
       25 MOVE                             R10 R4
       26 NAMECALL                         R8 R8 K6 ["format"]
       28 CALL                             R8 2 1
       29 FASTCALL2                        ASSERT R7 R8 ; [+3]
       31 GETIMPORT                        R6 K8 [assert]
       33 CALL                             R6 2 1
       34 ADDK                             R5 R6 K9 [1]
       35 LOADK                            R6 K10 ["%*%*"]
       36 MOVE                             R8 R3
       37 MOVE                             R9 R5
       38 NAMECALL                         R6 R6 K6 ["format"]
       40 CALL                             R6 3 1
       41 GETTABLE                         R7 R2 R6
       42 JUMPIFNOT                        R7 ; [+9]
       43 ADDK                             R5 R5 K9 [1]
       44 LOADK                            R7 K10 ["%*%*"]
       45 MOVE                             R9 R3
       46 MOVE                             R10 R5
       47 NAMECALL                         R7 R7 K6 ["format"]
       49 CALL                             R7 3 1
       50 MOVE                             R6 R7
       51 JUMPBACK                         ; [-11]
       52 RETURN                           R6 1

PROTO_3:
        0 JUMPIFNOTEQKN                    R0 K0 [1] ; [+6]
        2 GETUPVAL                         R1 0
        3 CALL                             R1 0 1
        4 JUMPIFNOT                        R1 ; [+2]
        5 LOADB                            R1 0
        6 RETURN                           R1 1
        7 GETUPVAL                         R3 1
        8 GETTABLEKS                       R3 R3 K1 ["FIRST_SLOT_INDEX"]
       10 GETUPVAL                         R4 1
       11 GETTABLEKS                       R4 R4 K2 ["READ_ONLY_SLOT_COUNT"]
       13 ADD                              R2 R3 R4
       14 JUMPIFLT                         R0 R2 ; [+2]
       16 LOADB                            R1 0 +1
       17 LOADB                            R1 1
       18 RETURN                           R1 1

PROTO_4:
        0 GETUPVAL                         R2 0
        1 CALL                             R2 0 1
        2 JUMPIF                           R2 ; [+12]
        3 LOADB                            R2 1
        4 GETIMPORT                        R3 K3 [Enum.Material.Air]
        6 JUMPIFEQ                         R1 R3 ; [+7]
        8 GETIMPORT                        R3 K5 [Enum.Material.Water]
       10 JUMPIFEQ                         R1 R3 ; [+2]
       12 LOADB                            R2 0 +1
       13 LOADB                            R2 1
       14 RETURN                           R2 1
       15 JUMPIFNOTEQKN                    R0 K6 [1] ; [+6]
       17 GETUPVAL                         R2 1
       18 CALL                             R2 0 1
       19 JUMPIFNOT                        R2 ; [+2]
       20 LOADB                            R2 0
       21 RETURN                           R2 1
       22 GETUPVAL                         R2 2
       23 GETTABLEKS                       R2 R2 K7 ["isReadOnlyIndex"]
       25 MOVE                             R3 R0
       26 CALL                             R2 1 1
       27 JUMPIF                           R2 ; [+11]
       28 LOADB                            R2 1
       29 GETIMPORT                        R3 K3 [Enum.Material.Air]
       31 JUMPIFEQ                         R1 R3 ; [+7]
       33 GETIMPORT                        R3 K5 [Enum.Material.Water]
       35 JUMPIFEQ                         R1 R3 ; [+2]
       37 LOADB                            R2 0 +1
       38 LOADB                            R2 1
       39 RETURN                           R2 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["TerrainPalette"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Domain"]
       11 GETTABLEKS                       R2 R2 K7 ["TerrainMaterialTypes"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Flags"]
       18 GETTABLEKS                       R3 R3 K9 ["getFFlagTerrainPaletteRemoveWaterMaterial"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K8 ["Flags"]
       25 GETTABLEKS                       R4 R4 K10 ["getFFlagTerrainPaletteSolidMaterialSlot1"]
       27 CALL                             R3 1 1
       28 NEWTABLE                         R4 8 0
       30 LOADN                            R5 0
       31 SETTABLEKS                       R5 R4 K11 ["FIRST_SLOT_INDEX"]
       33 LOADN                            R5 63
       34 SETTABLEKS                       R5 R4 K12 ["LAST_SLOT_INDEX"]
       36 LOADN                            R5 2
       37 SETTABLEKS                       R5 R4 K13 ["READ_ONLY_SLOT_COUNT"]
       39 DUPCLOSURE                       R5 K14 [PROTO_0]
       40 CAPTURE                          VAL R3
       41 CAPTURE                          VAL R2
       42 CAPTURE                          VAL R4
       43 SETTABLEKS                       R5 R4 K15 ["findFreeTerrainMaterialIndex"]
       45 DUPCLOSURE                       R5 K16 [PROTO_1]
       46 SETTABLEKS                       R5 R4 K17 ["getNextGeneratedName"]
       48 DUPCLOSURE                       R5 K18 [PROTO_2]
       49 SETTABLEKS                       R5 R4 K19 ["getDuplicateName"]
       51 DUPCLOSURE                       R5 K20 [PROTO_3]
       52 CAPTURE                          VAL R3
       53 CAPTURE                          VAL R4
       54 SETTABLEKS                       R5 R4 K21 ["isReadOnlyIndex"]
       56 DUPCLOSURE                       R5 K22 [PROTO_4]
       57 CAPTURE                          VAL R2
       58 CAPTURE                          VAL R3
       59 CAPTURE                          VAL R4
       60 SETTABLEKS                       R5 R4 K23 ["isReadOnlyEntry"]
       62 RETURN                           R4 1
