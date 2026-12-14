PROTO_0:
        0 LOADB                            R1 0
        1 GETUPVAL                         R2 0
        2 GETTABLEKS                       R2 R2 K0 ["current"]
        4 JUMPIFEQKNIL                     R2 ; [+20]
        6 LOADB                            R1 0
        7 JUMPIFEQKNIL                     R0 ; [+17]
        9 GETUPVAL                         R1 1
       10 MOVE                             R2 R0
       11 GETUPVAL                         R3 0
       12 GETTABLEKS                       R3 R3 K0 ["current"]
       14 LOADN                            R4 1
       15 CALL                             R1 3 1
       16 JUMPIFNOT                        R1 ; [+8]
       17 GETUPVAL                         R2 2
       18 NAMECALL                         R2 R2 K1 ["getLastZoneClicked"]
       20 CALL                             R2 1 1
       21 JUMPIFNOTEQKNIL                  R2 ; [+2]
       23 LOADB                            R1 0 +1
       24 LOADB                            R1 1
       25 GETUPVAL                         R2 2
       26 GETUPVAL                         R4 3
       27 GETUPVAL                         R5 4
       28 NAMECALL                         R2 R2 K2 ["isValidDragForTarget"]
       30 CALL                             R2 3 1
       31 GETUPVAL                         R3 5
       32 AND                              R4 R1 R2
       33 CALL                             R3 1 0
       34 JUMPIFNOT                        R1 ; [+6]
       35 JUMPIF                           R2 ; [+5]
       36 GETUPVAL                         R3 2
       37 MOVE                             R5 R0
       38 NAMECALL                         R3 R3 K3 ["setInvalidDragHoverPosition"]
       40 CALL                             R3 2 0
       41 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R1 0
        1 NAMECALL                         R1 R1 K0 ["getDragInfo"]
        3 CALL                             R1 1 1
        4 GETUPVAL                         R2 1
        5 JUMPIFNOT                        R2 ; [+45]
        6 JUMPIFNOT                        R1 ; [+44]
        7 GETUPVAL                         R2 0
        8 GETUPVAL                         R4 2
        9 NAMECALL                         R2 R2 K1 ["isAddToExperienceDrag"]
       11 CALL                             R2 2 1
       12 JUMPIFNOT                        R2 ; [+7]
       13 GETUPVAL                         R2 3
       14 GETTABLEKS                       R4 R1 K2 ["DraggedItems"]
       16 NAMECALL                         R2 R2 K3 ["requestAddItemsToExperience"]
       18 CALL                             R2 2 0
       19 JUMP                             ; [+31]
       20 GETTABLEKS                       R2 R1 K4 ["SourceZone"]
       22 GETUPVAL                         R3 4
       23 GETTABLEKS                       R3 R3 K5 ["UiZone"]
       25 GETTABLEKS                       R3 R3 K6 ["Sidebar"]
       27 JUMPIFNOTEQ                      R2 R3 ; [+17]
       29 GETUPVAL                         R2 5
       30 GETTABLEKS                       R4 R1 K2 ["DraggedItems"]
       32 GETTABLEKS                       R4 R4 K7 ["Parent"]
       34 NAMECALL                         R2 R2 K8 ["getScopeWithUid"]
       36 CALL                             R2 2 1
       37 GETUPVAL                         R3 3
       38 MOVE                             R5 R1
       39 GETUPVAL                         R6 6
       40 MOVE                             R7 R2
       41 NAMECALL                         R3 R3 K9 ["requestMoveSelectionToItem"]
       43 CALL                             R3 4 0
       44 JUMP                             ; [+6]
       45 GETUPVAL                         R2 3
       46 MOVE                             R4 R1
       47 GETUPVAL                         R5 6
       48 NAMECALL                         R2 R2 K9 ["requestMoveSelectionToItem"]
       50 CALL                             R2 3 0
       51 GETUPVAL                         R2 7
       52 LOADB                            R3 0
       53 CALL                             R2 1 0
       54 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["isDragging"]
        3 CALL                             R0 1 1
        4 JUMPIFNOT                        R0 ; [+6]
        5 GETUPVAL                         R0 1
        6 GETUPVAL                         R1 0
        7 NAMECALL                         R1 R1 K1 ["getMousePosition"]
        9 CALL                             R1 1 -1
       10 CALL                             R0 -1 0
       11 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_4:
        0 NEWTABLE                         R0 0 0
        2 MOVE                             R2 R0
        3 GETUPVAL                         R3 0
        4 GETTABLEKS                       R3 R3 K0 ["OnDragMove"]
        6 GETUPVAL                         R5 1
        7 NAMECALL                         R3 R3 K1 ["Connect"]
        9 CALL                             R3 2 -1
       10 FASTCALL                         TABLE_INSERT ; [+2]
       11 GETIMPORT                        R1 K4 [table.insert]
       13 CALL                             R1 -1 0
       14 MOVE                             R2 R0
       15 GETUPVAL                         R3 0
       16 GETTABLEKS                       R3 R3 K5 ["OnDrop"]
       18 GETUPVAL                         R5 2
       19 NAMECALL                         R3 R3 K1 ["Connect"]
       21 CALL                             R3 2 -1
       22 FASTCALL                         TABLE_INSERT ; [+2]
       23 GETIMPORT                        R1 K4 [table.insert]
       25 CALL                             R1 -1 0
       26 MOVE                             R2 R0
       27 GETUPVAL                         R3 3
       28 GETTABLEKS                       R3 R3 K6 ["OnSidebarScrollChanged"]
       30 NEWCLOSURE                       R5 P0
       31 CAPTURE                          UPVAL U0
       32 CAPTURE                          UPVAL U1
       33 NAMECALL                         R3 R3 K1 ["Connect"]
       35 CALL                             R3 2 -1
       36 FASTCALL                         TABLE_INSERT ; [+2]
       37 GETIMPORT                        R1 K4 [table.insert]
       39 CALL                             R1 -1 0
       40 NEWCLOSURE                       R1 P1
       41 CAPTURE                          UPVAL U4
       42 CAPTURE                          VAL R0
       43 RETURN                           R1 1

PROTO_5:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["use"]
        3 CALL                             R2 0 1
        4 GETUPVAL                         R3 1
        5 GETTABLEKS                       R3 R3 K0 ["use"]
        7 CALL                             R3 0 1
        8 GETUPVAL                         R4 2
        9 GETTABLEKS                       R4 R4 K0 ["use"]
       11 CALL                             R4 0 1
       12 GETUPVAL                         R5 3
       13 GETTABLEKS                       R5 R5 K0 ["use"]
       15 CALL                             R5 0 1
       16 GETUPVAL                         R6 4
       17 GETTABLEKS                       R6 R6 K1 ["useState"]
       19 LOADB                            R7 0
       20 CALL                             R6 1 2
       21 GETTABLEKS                       R8 R1 K2 ["Path"]
       23 GETUPVAL                         R9 4
       24 GETTABLEKS                       R9 R9 K3 ["useCallback"]
       26 NEWCLOSURE                       R10 P0
       27 CAPTURE                          VAL R0
       28 CAPTURE                          UPVAL U5
       29 CAPTURE                          VAL R2
       30 CAPTURE                          VAL R8
       31 CAPTURE                          VAL R1
       32 CAPTURE                          VAL R7
       33 NEWTABLE                         R11 0 3
       35 GETTABLEKS                       R12 R0 K4 ["current"]
       37 MOVE                             R13 R1
       38 MOVE                             R14 R8
       39 SETLIST                          R11 R12 3 [1]
       41 CALL                             R9 2 1
       42 GETUPVAL                         R10 4
       43 GETTABLEKS                       R10 R10 K3 ["useCallback"]
       45 NEWCLOSURE                       R11 P1
       46 CAPTURE                          VAL R2
       47 CAPTURE                          VAL R6
       48 CAPTURE                          VAL R1
       49 CAPTURE                          VAL R3
       50 CAPTURE                          UPVAL U6
       51 CAPTURE                          VAL R4
       52 CAPTURE                          VAL R8
       53 CAPTURE                          VAL R7
       54 NEWTABLE                         R12 0 3
       56 MOVE                             R13 R6
       57 MOVE                             R14 R1
       58 MOVE                             R15 R8
       59 SETLIST                          R12 R13 3 [1]
       61 CALL                             R10 2 1
       62 GETUPVAL                         R11 4
       63 GETTABLEKS                       R11 R11 K5 ["useEffect"]
       65 NEWCLOSURE                       R12 P2
       66 CAPTURE                          VAL R2
       67 CAPTURE                          VAL R9
       68 CAPTURE                          VAL R10
       69 CAPTURE                          VAL R5
       70 CAPTURE                          UPVAL U7
       71 NEWTABLE                         R13 0 2
       73 MOVE                             R14 R9
       74 MOVE                             R15 R10
       75 SETLIST                          R13 R14 2 [1]
       77 CALL                             R11 2 0
       78 RETURN                           R6 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssetManager"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Src"]
       11 GETTABLEKS                       R2 R2 K7 ["Controllers"]
       13 GETTABLEKS                       R2 R2 K8 ["ExplorerController"]
       15 CALL                             R1 1 1
       16 GETIMPORT                        R2 K5 [require]
       18 GETTABLEKS                       R3 R0 K6 ["Src"]
       20 GETTABLEKS                       R3 R3 K7 ["Controllers"]
       22 GETTABLEKS                       R3 R3 K9 ["Input"]
       24 CALL                             R2 1 1
       25 GETIMPORT                        R3 K5 [require]
       27 GETTABLEKS                       R4 R0 K6 ["Src"]
       29 GETTABLEKS                       R4 R4 K7 ["Controllers"]
       31 GETTABLEKS                       R4 R4 K10 ["ItemsController"]
       33 CALL                             R3 1 1
       34 GETIMPORT                        R4 K5 [require]
       36 GETTABLEKS                       R5 R0 K6 ["Src"]
       38 GETTABLEKS                       R5 R5 K7 ["Controllers"]
       40 GETTABLEKS                       R5 R5 K11 ["LayoutController"]
       42 CALL                             R4 1 1
       43 GETIMPORT                        R5 K5 [require]
       45 GETTABLEKS                       R6 R0 K12 ["Packages"]
       47 GETTABLEKS                       R6 R6 K13 ["React"]
       49 CALL                             R5 1 1
       50 GETIMPORT                        R6 K5 [require]
       52 GETTABLEKS                       R7 R0 K6 ["Src"]
       54 GETTABLEKS                       R7 R7 K14 ["Types"]
       56 CALL                             R6 1 1
       57 GETIMPORT                        R7 K5 [require]
       59 GETTABLEKS                       R8 R0 K6 ["Src"]
       61 GETTABLEKS                       R8 R8 K15 ["Util"]
       63 GETTABLEKS                       R8 R8 K16 ["cleanConnections"]
       65 CALL                             R7 1 1
       66 GETIMPORT                        R8 K5 [require]
       68 GETTABLEKS                       R9 R0 K6 ["Src"]
       70 GETTABLEKS                       R9 R9 K15 ["Util"]
       72 GETTABLEKS                       R9 R9 K17 ["isPositionInFrame"]
       74 CALL                             R8 1 1
       75 DUPCLOSURE                       R9 K18 [PROTO_5]
       76 CAPTURE                          VAL R2
       77 CAPTURE                          VAL R3
       78 CAPTURE                          VAL R1
       79 CAPTURE                          VAL R4
       80 CAPTURE                          VAL R5
       81 CAPTURE                          VAL R8
       82 CAPTURE                          VAL R6
       83 CAPTURE                          VAL R7
       84 RETURN                           R9 1
