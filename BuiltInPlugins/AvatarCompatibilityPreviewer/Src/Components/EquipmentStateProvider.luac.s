PROTO_0:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOTEQKNIL                  R0 ; [+3]
        3 LOADNIL                          R0
        4 RETURN                           R0 1
        5 GETUPVAL                         R0 1
        6 GETTABLEKS                       R0 R0 K0 ["createEquippedItemsSerializer"]
        8 GETUPVAL                         R1 0
        9 GETUPVAL                         R2 2
       10 CALL                             R0 2 -1
       11 RETURN                           R0 -1

PROTO_1:
        0 GETIMPORT                        R1 K2 [table.clone]
        2 MOVE                             R2 R0
        3 CALL                             R1 1 1
        4 MOVE                             R2 R1
        5 LOADNIL                          R3
        6 LOADNIL                          R4
        7 FORGPREP                         R2
        8 GETUPVAL                         R7 0
        9 JUMPIFEQKNIL                     R7 ; [+8]
       11 GETIMPORT                        R7 K4 [table.find]
       13 GETUPVAL                         R8 0
       14 MOVE                             R9 R6
       15 CALL                             R7 2 1
       16 JUMPIFNOTEQKNIL                  R7 ; [+9]
       18 GETIMPORT                        R7 K2 [table.clone]
       20 MOVE                             R8 R6
       21 CALL                             R7 1 1
       22 GETUPVAL                         R8 1
       23 SETTABLEKS                       R8 R7 K5 ["isHidden"]
       25 SETTABLE                         R7 R1 R5
       26 FORGLOOP                         R2 2 ; [-19]
       28 RETURN                           R1 1

PROTO_2:
        0 GETUPVAL                         R2 0
        1 NEWCLOSURE                       R3 P0
        2 CAPTURE                          VAL R1
        3 CAPTURE                          VAL R0
        4 CALL                             R2 1 0
        5 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 NEWTABLE                         R1 0 0
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_4:
        0 LOADB                            R2 0
        1 GETUPVAL                         R3 0
        2 LOADN                            R4 0
        3 JUMPIFNOTLT                      R4 R3 ; [+7]
        5 GETUPVAL                         R3 0
        6 LENGTH                           R4 R0
        7 JUMPIFLE                         R3 R4 ; [+2]
        9 LOADB                            R2 0 +1
       10 LOADB                            R2 1
       11 FASTCALL2K                       ASSERT R2 K0 ; [+4]
       13 LOADK                            R3 K0 ["Starting index out of range"]
       14 GETIMPORT                        R1 K2 [assert]
       16 CALL                             R1 2 0
       17 LOADB                            R2 0
       18 GETUPVAL                         R3 1
       19 LOADN                            R4 0
       20 JUMPIFNOTLT                      R4 R3 ; [+7]
       22 GETUPVAL                         R3 1
       23 LENGTH                           R4 R0
       24 JUMPIFLE                         R3 R4 ; [+2]
       26 LOADB                            R2 0 +1
       27 LOADB                            R2 1
       28 FASTCALL2K                       ASSERT R2 K3 ; [+4]
       30 LOADK                            R3 K3 ["New index out of range"]
       31 GETIMPORT                        R1 K2 [assert]
       33 CALL                             R1 2 0
       34 GETIMPORT                        R1 K6 [table.clone]
       36 MOVE                             R2 R0
       37 CALL                             R1 1 1
       38 MOVE                             R0 R1
       39 GETIMPORT                        R1 K8 [table.remove]
       41 MOVE                             R2 R0
       42 GETUPVAL                         R3 0
       43 CALL                             R1 2 1
       44 JUMPIFNOTEQKNIL                  R1 ; [+2]
       46 LOADB                            R3 0 +1
       47 LOADB                            R3 1
       48 FASTCALL2K                       ASSERT R3 K9 ; [+4]
       50 LOADK                            R4 K9 ["Removed item is invalid even though we checked bounds"]
       51 GETIMPORT                        R2 K2 [assert]
       53 CALL                             R2 2 0
       54 GETUPVAL                         R4 1
       55 FASTCALL3                        TABLE_INSERT R0 R4 R1
       57 MOVE                             R3 R0
       58 MOVE                             R5 R1
       59 GETIMPORT                        R2 K11 [table.insert]
       61 CALL                             R2 3 0
       62 RETURN                           R0 1

PROTO_5:
        0 GETUPVAL                         R2 0
        1 NEWCLOSURE                       R3 P0
        2 CAPTURE                          VAL R0
        3 CAPTURE                          VAL R1
        4 CALL                             R2 1 0
        5 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["decrement"]
        3 CALL                             R0 0 0
        4 RETURN                           R0 0

PROTO_7:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["increment"]
        3 CALL                             R0 0 0
        4 NEWCLOSURE                       R0 P0
        5 CAPTURE                          UPVAL U0
        6 RETURN                           R0 1

PROTO_8:
        0 NEWTABLE                         R1 0 0
        2 MOVE                             R2 R0
        3 LOADNIL                          R3
        4 LOADNIL                          R4
        5 FORGPREP                         R2
        6 GETTABLEKS                       R7 R6 K0 ["item"]
        8 GETTABLEKS                       R7 R7 K1 ["source"]
       10 GETUPVAL                         R8 0
       11 GETTABLEKS                       R8 R8 K2 ["SOURCE_INSTANCE"]
       13 JUMPIFNOTEQ                      R7 R8 ; [+11]
       15 GETTABLEKS                       R7 R6 K0 ["item"]
       17 GETTABLEKS                       R7 R7 K3 ["instance"]
       19 GETIMPORT                        R9 K5 [game]
       21 NAMECALL                         R7 R7 K6 ["IsDescendantOf"]
       23 CALL                             R7 2 1
       24 JUMPIFNOT                        R7 ; [+7]
       25 FASTCALL2                        TABLE_INSERT R1 R6 ; [+5]
       27 MOVE                             R8 R1
       28 MOVE                             R9 R6
       29 GETIMPORT                        R7 K9 [table.insert]
       31 CALL                             R7 2 0
       32 FORGLOOP                         R2 2 ; [-27]
       34 LENGTH                           R2 R0
       35 LENGTH                           R3 R1
       36 JUMPIFNOTEQ                      R2 R3 ; [+2]
       38 RETURN                           R0 1
       39 RETURN                           R1 1

PROTO_9:
        0 GETUPVAL                         R0 0
        1 DUPCLOSURE                       R1 K0 [PROTO_8]
        2 CAPTURE                          UPVAL U1
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["useContext"]
        3 GETUPVAL                         R2 1
        4 GETTABLEKS                       R2 R2 K1 ["Context"]
        6 CALL                             R1 1 1
        7 GETTABLEKS                       R1 R1 K2 ["userCatalogFolder"]
        9 GETUPVAL                         R2 0
       10 GETTABLEKS                       R2 R2 K0 ["useContext"]
       12 GETUPVAL                         R3 2
       13 GETTABLEKS                       R3 R3 K1 ["Context"]
       15 CALL                             R2 1 1
       16 GETTABLEKS                       R2 R2 K3 ["marketplaceCatalogFolder"]
       18 GETUPVAL                         R3 0
       19 GETTABLEKS                       R3 R3 K4 ["useMemo"]
       21 NEWCLOSURE                       R4 P0
       22 CAPTURE                          VAL R1
       23 CAPTURE                          UPVAL U3
       24 CAPTURE                          VAL R2
       25 NEWTABLE                         R5 0 2
       27 MOVE                             R6 R1
       28 MOVE                             R7 R2
       29 SETLIST                          R5 R6 2 [1]
       31 CALL                             R3 2 1
       32 GETUPVAL                         R4 4
       33 GETTABLEKS                       R5 R0 K5 ["root"]
       35 LOADK                            R6 K6 ["equippedItems"]
       36 NEWTABLE                         R7 0 0
       38 MOVE                             R8 R3
       39 CALL                             R4 4 2
       40 GETUPVAL                         R6 5
       41 MOVE                             R7 R5
       42 LOADB                            R8 0
       43 CALL                             R6 2 1
       44 GETUPVAL                         R7 5
       45 MOVE                             R8 R5
       46 LOADB                            R9 1
       47 CALL                             R7 2 1
       48 GETUPVAL                         R8 0
       49 GETTABLEKS                       R8 R8 K7 ["useCallback"]
       51 NEWCLOSURE                       R9 P1
       52 CAPTURE                          VAL R5
       53 NEWTABLE                         R10 0 2
       55 MOVE                             R11 R4
       56 MOVE                             R12 R5
       57 SETLIST                          R10 R11 2 [1]
       59 CALL                             R8 2 1
       60 GETUPVAL                         R9 6
       61 MOVE                             R10 R5
       62 CALL                             R9 1 1
       63 GETUPVAL                         R10 7
       64 MOVE                             R11 R5
       65 CALL                             R10 1 1
       66 GETUPVAL                         R11 0
       67 GETTABLEKS                       R11 R11 K7 ["useCallback"]
       69 NEWCLOSURE                       R12 P2
       70 CAPTURE                          VAL R5
       71 NEWTABLE                         R13 0 1
       73 MOVE                             R14 R5
       74 SETLIST                          R13 R14 1 [1]
       76 CALL                             R11 2 1
       77 GETUPVAL                         R12 0
       78 GETTABLEKS                       R12 R12 K7 ["useCallback"]
       80 NEWCLOSURE                       R13 P3
       81 CAPTURE                          VAL R5
       82 NEWTABLE                         R14 0 1
       84 MOVE                             R15 R5
       85 SETLIST                          R14 R15 1 [1]
       87 CALL                             R12 2 1
       88 GETUPVAL                         R13 8
       89 MOVE                             R14 R4
       90 CALL                             R13 1 1
       91 GETUPVAL                         R14 9
       92 CALL                             R14 0 1
       93 GETUPVAL                         R15 0
       94 GETTABLEKS                       R15 R15 K7 ["useCallback"]
       96 NEWCLOSURE                       R16 P4
       97 CAPTURE                          VAL R14
       98 NEWTABLE                         R17 0 0
      100 CALL                             R15 2 1
      101 GETUPVAL                         R16 0
      102 GETTABLEKS                       R16 R16 K7 ["useCallback"]
      104 NEWCLOSURE                       R17 P5
      105 CAPTURE                          VAL R5
      106 CAPTURE                          UPVAL U10
      107 NEWTABLE                         R18 0 2
      109 MOVE                             R19 R5
      110 GETTABLEKS                       R20 R0 K5 ["root"]
      112 SETLIST                          R18 R19 2 [1]
      114 CALL                             R16 2 1
      115 DUPTABLE                         R17 K19 [{"equippedItems", "addEquippedItem", "removeEquippedItem", "removeAllEquippedItems", "moveEquippedItemsToIndex", "cleanAllEquippedItems", "hideEquippedItem", "showEquippedItem", "setHideAllEquippedItems", "avatarAssets", "startIgnoringChildren", "isIgnoringChildren"}]
      116 SETTABLEKS                       R4 R17 K6 ["equippedItems"]
      118 SETTABLEKS                       R9 R17 K8 ["addEquippedItem"]
      120 SETTABLEKS                       R10 R17 K9 ["removeEquippedItem"]
      122 SETTABLEKS                       R11 R17 K10 ["removeAllEquippedItems"]
      124 SETTABLEKS                       R12 R17 K11 ["moveEquippedItemsToIndex"]
      126 SETTABLEKS                       R16 R17 K12 ["cleanAllEquippedItems"]
      128 SETTABLEKS                       R7 R17 K13 ["hideEquippedItem"]
      130 SETTABLEKS                       R6 R17 K14 ["showEquippedItem"]
      132 SETTABLEKS                       R8 R17 K15 ["setHideAllEquippedItems"]
      134 SETTABLEKS                       R13 R17 K16 ["avatarAssets"]
      136 SETTABLEKS                       R15 R17 K17 ["startIgnoringChildren"]
      138 GETTABLEKS                       R19 R14 K20 ["amount"]
      140 LOADN                            R20 0
      141 JUMPIFLT                         R20 R19 ; [+2]
      143 LOADB                            R18 0 +1
      144 LOADB                            R18 1
      145 SETTABLEKS                       R18 R17 K18 ["isIgnoringChildren"]
      147 GETUPVAL                         R18 0
      148 GETTABLEKS                       R18 R18 K21 ["createElement"]
      150 GETUPVAL                         R19 11
      151 GETTABLEKS                       R19 R19 K22 ["Provider"]
      153 DUPTABLE                         R20 K24 [{"value"}]
      154 SETTABLEKS                       R17 R20 K23 ["value"]
      156 GETTABLEKS                       R21 R0 K25 ["children"]
      158 CALL                             R18 3 -1
      159 RETURN                           R18 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETIMPORT                        R1 K4 [require]
       11 GETTABLEKS                       R2 R0 K5 ["Packages"]
       13 GETTABLEKS                       R2 R2 K6 ["React"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K4 [require]
       18 GETTABLEKS                       R3 R0 K7 ["Src"]
       20 GETTABLEKS                       R3 R3 K8 ["Util"]
       22 GETTABLEKS                       R3 R3 K9 ["Constants"]
       24 CALL                             R2 1 1
       25 GETIMPORT                        R3 K4 [require]
       27 GETTABLEKS                       R4 R0 K7 ["Src"]
       29 GETTABLEKS                       R4 R4 K8 ["Util"]
       31 GETTABLEKS                       R4 R4 K10 ["EquipmentStateContext"]
       33 CALL                             R3 1 1
       34 GETIMPORT                        R4 K4 [require]
       36 GETTABLEKS                       R5 R0 K7 ["Src"]
       38 GETTABLEKS                       R5 R5 K8 ["Util"]
       40 GETTABLEKS                       R5 R5 K11 ["Serializers"]
       42 CALL                             R4 1 1
       43 GETIMPORT                        R5 K4 [require]
       45 GETTABLEKS                       R6 R0 K7 ["Src"]
       47 GETTABLEKS                       R6 R6 K12 ["Types"]
       49 CALL                             R5 1 1
       50 GETIMPORT                        R6 K4 [require]
       52 GETTABLEKS                       R7 R0 K7 ["Src"]
       54 GETTABLEKS                       R7 R7 K13 ["Components"]
       56 GETTABLEKS                       R7 R7 K14 ["UserCatalogFolderContext"]
       58 CALL                             R6 1 1
       59 GETIMPORT                        R7 K4 [require]
       61 GETTABLEKS                       R8 R0 K7 ["Src"]
       63 GETTABLEKS                       R8 R8 K13 ["Components"]
       65 GETTABLEKS                       R8 R8 K15 ["MarketplaceCatalogFolderContext"]
       67 CALL                             R7 1 1
       68 GETIMPORT                        R8 K4 [require]
       70 GETTABLEKS                       R9 R0 K7 ["Src"]
       72 GETTABLEKS                       R9 R9 K16 ["Hooks"]
       74 GETTABLEKS                       R9 R9 K17 ["useAvatarAssets"]
       76 CALL                             R8 1 1
       77 GETIMPORT                        R9 K4 [require]
       79 GETTABLEKS                       R10 R0 K7 ["Src"]
       81 GETTABLEKS                       R10 R10 K16 ["Hooks"]
       83 GETTABLEKS                       R10 R10 K18 ["useAddEquippedItem"]
       85 CALL                             R9 1 1
       86 GETIMPORT                        R10 K4 [require]
       88 GETTABLEKS                       R11 R0 K7 ["Src"]
       90 GETTABLEKS                       R11 R11 K16 ["Hooks"]
       92 GETTABLEKS                       R11 R11 K19 ["useRemoveEquippedItem"]
       94 CALL                             R10 1 1
       95 GETIMPORT                        R11 K4 [require]
       97 GETTABLEKS                       R12 R0 K7 ["Src"]
       99 GETTABLEKS                       R12 R12 K16 ["Hooks"]
      101 GETTABLEKS                       R12 R12 K20 ["useSerializedState"]
      103 CALL                             R11 1 1
      104 GETIMPORT                        R12 K4 [require]
      106 GETTABLEKS                       R13 R0 K7 ["Src"]
      108 GETTABLEKS                       R13 R13 K16 ["Hooks"]
      110 GETTABLEKS                       R13 R13 K21 ["useSetEquippedItemIsHidden"]
      112 CALL                             R12 1 1
      113 GETIMPORT                        R13 K4 [require]
      115 GETTABLEKS                       R14 R0 K7 ["Src"]
      117 GETTABLEKS                       R14 R14 K16 ["Hooks"]
      119 GETTABLEKS                       R14 R14 K22 ["useIncrementedState"]
      121 CALL                             R13 1 1
      122 DUPCLOSURE                       R14 K23 [PROTO_10]
      123 CAPTURE                          VAL R1
      124 CAPTURE                          VAL R6
      125 CAPTURE                          VAL R7
      126 CAPTURE                          VAL R4
      127 CAPTURE                          VAL R11
      128 CAPTURE                          VAL R12
      129 CAPTURE                          VAL R9
      130 CAPTURE                          VAL R10
      131 CAPTURE                          VAL R8
      132 CAPTURE                          VAL R13
      133 CAPTURE                          VAL R2
      134 CAPTURE                          VAL R3
      135 RETURN                           R14 1
