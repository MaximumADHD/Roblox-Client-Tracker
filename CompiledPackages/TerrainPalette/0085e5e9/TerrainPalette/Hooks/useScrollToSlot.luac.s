PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["scrollingFrameRef"]
        3 GETTABLEKS                       R0 R0 K1 ["current"]
        5 GETUPVAL                         R1 1
        6 JUMPIF                           R1 ; [+17]
        7 JUMPIFEQKNIL                     R0 ; [+16]
        9 GETIMPORT                        R1 K4 [Vector2.new]
       11 LOADN                            R2 0
       12 GETUPVAL                         R3 2
       13 CALL                             R1 2 1
       14 SETTABLEKS                       R1 R0 K5 ["CanvasPosition"]
       16 GETUPVAL                         R1 0
       17 GETTABLEKS                       R1 R1 K6 ["onScrolledToSlot"]
       19 JUMPIFNOT                        R1 ; [+4]
       20 GETUPVAL                         R1 0
       21 GETTABLEKS                       R1 R1 K6 ["onScrolledToSlot"]
       23 CALL                             R1 0 0
       24 RETURN                           R0 0

PROTO_1:
        0 LOADB                            R0 1
        1 SETUPVAL                         R0 0
        2 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["targetSlotIndex"]
        3 JUMPIFNOTEQKNIL                  R0 ; [+2]
        5 RETURN                           R0 0
        6 LOADNIL                          R0
        7 GETUPVAL                         R1 0
        8 GETTABLEKS                       R1 R1 K1 ["slotEntries"]
       10 LOADNIL                          R2
       11 LOADNIL                          R3
       12 FORGPREP                         R1
       13 GETTABLEKS                       R6 R5 K2 ["slotIndex"]
       15 GETUPVAL                         R7 0
       16 GETTABLEKS                       R7 R7 K0 ["targetSlotIndex"]
       18 JUMPIFNOTEQ                      R6 R7 ; [+3]
       20 SUBK                             R0 R4 K3 [1]
       21 JUMP                             ; [+2]
       22 FORGLOOP                         R1 2 ; [-10]
       24 JUMPIFNOTEQKNIL                  R0 ; [+2]
       26 RETURN                           R0 0
       27 GETUPVAL                         R2 0
       28 GETTABLEKS                       R2 R2 K4 ["viewType"]
       30 JUMPIFNOTEQKS                    R2 K5 ["grid"] ; [+10]
       32 GETUPVAL                         R3 0
       33 GETTABLEKS                       R3 R3 K6 ["columns"]
       35 DIV                              R2 R0 R3
       36 FASTCALL1                        MATH_FLOOR R2 ; [+2]
       37 GETIMPORT                        R1 K9 [math.floor]
       39 CALL                             R1 1 1
       40 JUMP                             ; [+1]
       41 MOVE                             R1 R0
       42 GETUPVAL                         R3 0
       43 GETTABLEKS                       R3 R3 K4 ["viewType"]
       45 JUMPIFNOTEQKS                    R3 K5 ["grid"] ; [+5]
       47 GETUPVAL                         R2 0
       48 GETTABLEKS                       R2 R2 K10 ["gridRowStride"]
       50 JUMP                             ; [+3]
       51 GETUPVAL                         R2 0
       52 GETTABLEKS                       R2 R2 K11 ["listRowStride"]
       54 GETUPVAL                         R4 1
       55 CALL                             R4 0 1
       56 JUMPIFNOT                        R4 ; [+4]
       57 JUMPIFNOTEQKN                    R1 K12 [0] ; [+3]
       59 LOADN                            R3 0
       60 JUMP                             ; [+5]
       61 GETUPVAL                         R4 0
       62 GETTABLEKS                       R4 R4 K13 ["padding"]
       64 MUL                              R5 R1 R2
       65 ADD                              R3 R4 R5
       66 LOADB                            R4 0
       67 GETIMPORT                        R5 K16 [task.defer]
       69 NEWCLOSURE                       R6 P0
       70 CAPTURE                          UPVAL U0
       71 CAPTURE                          REF R4
       72 CAPTURE                          VAL R3
       73 CALL                             R5 1 0
       74 NEWCLOSURE                       R5 P1
       75 CAPTURE                          REF R4
       76 CLOSEUPVALS                      R4
       77 RETURN                           R5 1

PROTO_3:
        0 NEWCLOSURE                       R1 P0
        1 CAPTURE                          VAL R0
        2 CAPTURE                          UPVAL U0
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K0 ["useEffect"]
        6 MOVE                             R3 R1
        7 NEWTABLE                         R4 0 8
        9 GETTABLEKS                       R5 R0 K1 ["columns"]
       11 GETTABLEKS                       R6 R0 K2 ["gridRowStride"]
       13 GETTABLEKS                       R7 R0 K3 ["listRowStride"]
       15 GETTABLEKS                       R8 R0 K4 ["onScrolledToSlot"]
       17 GETTABLEKS                       R9 R0 K5 ["padding"]
       19 GETTABLEKS                       R10 R0 K6 ["slotEntries"]
       21 GETTABLEKS                       R11 R0 K7 ["targetSlotIndex"]
       23 GETTABLEKS                       R12 R0 K8 ["viewType"]
       25 SETLIST                          R4 R5 8 [1]
       27 CALL                             R2 2 0
       28 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["TerrainPalette"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Parent"]
       11 GETTABLEKS                       R2 R2 K7 ["React"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Domain"]
       18 GETTABLEKS                       R3 R3 K9 ["TerrainMaterialTypes"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K10 ["Types"]
       25 CALL                             R3 1 1
       26 GETIMPORT                        R4 K5 [require]
       28 GETTABLEKS                       R5 R0 K11 ["Flags"]
       30 GETTABLEKS                       R5 R5 K12 ["getFFlagTerrainPaletteViewSort"]
       32 CALL                             R4 1 1
       33 DUPCLOSURE                       R5 K13 [PROTO_3]
       34 CAPTURE                          VAL R4
       35 CAPTURE                          VAL R1
       36 RETURN                           R5 1
