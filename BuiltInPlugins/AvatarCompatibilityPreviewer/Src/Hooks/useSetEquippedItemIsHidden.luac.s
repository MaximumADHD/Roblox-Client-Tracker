PROTO_0:
        0 GETTABLEKS                       R2 R0 K0 ["palette"]
        2 GETTABLEKS                       R2 R2 K1 ["OverrideEquipKey"]
        4 JUMPIF                           R2 ; [+4]
        5 GETTABLEKS                       R2 R0 K0 ["palette"]
        7 GETTABLEKS                       R2 R2 K2 ["Key"]
        9 GETTABLEKS                       R3 R1 K0 ["palette"]
       11 GETTABLEKS                       R3 R3 K1 ["OverrideEquipKey"]
       13 JUMPIF                           R3 ; [+4]
       14 GETTABLEKS                       R3 R1 K0 ["palette"]
       16 GETTABLEKS                       R3 R3 K2 ["Key"]
       18 JUMPIFEQ                         R2 R3 ; [+2]
       20 LOADB                            R4 0 +1
       21 LOADB                            R4 1
       22 RETURN                           R4 1

PROTO_1:
        0 GETTABLEKS                       R2 R0 K0 ["item"]
        2 GETTABLEKS                       R2 R2 K1 ["source"]
        4 JUMPIFNOTEQKS                    R2 K2 ["builtin"] ; [+20]
        6 GETTABLEKS                       R2 R1 K0 ["item"]
        8 GETTABLEKS                       R2 R2 K1 ["source"]
       10 JUMPIFNOTEQKS                    R2 K2 ["builtin"] ; [+14]
       12 GETTABLEKS                       R3 R0 K0 ["item"]
       14 GETTABLEKS                       R3 R3 K3 ["builtinItem"]
       16 GETTABLEKS                       R4 R1 K0 ["item"]
       18 GETTABLEKS                       R4 R4 K3 ["builtinItem"]
       20 JUMPIFEQ                         R3 R4 ; [+2]
       22 LOADB                            R2 0 +1
       23 LOADB                            R2 1
       24 RETURN                           R2 1
       25 GETTABLEKS                       R2 R0 K0 ["item"]
       27 GETTABLEKS                       R2 R2 K1 ["source"]
       29 JUMPIFNOTEQKS                    R2 K4 ["instance"] ; [+24]
       31 GETTABLEKS                       R2 R1 K0 ["item"]
       33 GETTABLEKS                       R2 R2 K1 ["source"]
       35 JUMPIFNOTEQKS                    R2 K4 ["instance"] ; [+18]
       37 GETTABLEKS                       R3 R0 K0 ["item"]
       39 GETTABLEKS                       R3 R3 K4 ["instance"]
       41 GETTABLEKS                       R3 R3 K5 ["Name"]
       43 GETTABLEKS                       R4 R1 K0 ["item"]
       45 GETTABLEKS                       R4 R4 K4 ["instance"]
       47 GETTABLEKS                       R4 R4 K5 ["Name"]
       49 JUMPIFEQ                         R3 R4 ; [+2]
       51 LOADB                            R2 0 +1
       52 LOADB                            R2 1
       53 RETURN                           R2 1
       54 GETTABLEKS                       R2 R0 K0 ["item"]
       56 GETTABLEKS                       R2 R2 K1 ["source"]
       58 GETUPVAL                         R3 0
       59 GETTABLEKS                       R3 R3 K6 ["SOURCE_MARKETPLACE"]
       61 JUMPIFNOTEQ                      R2 R3 ; [+21]
       63 GETTABLEKS                       R2 R1 K0 ["item"]
       65 GETTABLEKS                       R2 R2 K1 ["source"]
       67 GETUPVAL                         R3 0
       68 GETTABLEKS                       R3 R3 K6 ["SOURCE_MARKETPLACE"]
       70 JUMPIFNOTEQ                      R2 R3 ; [+12]
       72 GETUPVAL                         R2 1
       73 GETTABLEKS                       R3 R0 K0 ["item"]
       75 GETTABLEKS                       R3 R3 K7 ["marketplaceItem"]
       77 GETTABLEKS                       R4 R1 K0 ["item"]
       79 GETTABLEKS                       R4 R4 K7 ["marketplaceItem"]
       81 CALL                             R2 2 -1
       82 RETURN                           R2 -1
       83 LOADB                            R2 0
       84 RETURN                           R2 1

PROTO_2:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R3 R0 K0 ["palette"]
        3 GETTABLEKS                       R3 R3 K1 ["OverrideEquipKey"]
        5 JUMPIF                           R3 ; [+4]
        6 GETTABLEKS                       R3 R0 K0 ["palette"]
        8 GETTABLEKS                       R3 R3 K2 ["Key"]
       10 GETTABLEKS                       R4 R2 K0 ["palette"]
       12 GETTABLEKS                       R4 R4 K1 ["OverrideEquipKey"]
       14 JUMPIF                           R4 ; [+4]
       15 GETTABLEKS                       R4 R2 K0 ["palette"]
       17 GETTABLEKS                       R4 R4 K2 ["Key"]
       19 JUMPIFEQ                         R3 R4 ; [+2]
       21 LOADB                            R1 0 +1
       22 LOADB                            R1 1
       23 JUMPIFNOT                        R1 ; [+4]
       24 GETUPVAL                         R1 1
       25 MOVE                             R2 R0
       26 GETUPVAL                         R3 0
       27 CALL                             R1 2 1
       28 RETURN                           R1 1

PROTO_3:
        0 GETIMPORT                        R1 K2 [table.clone]
        2 MOVE                             R2 R0
        3 CALL                             R1 1 1
        4 GETUPVAL                         R2 0
        5 GETTABLEKS                       R2 R2 K3 ["findIndex"]
        7 MOVE                             R3 R1
        8 NEWCLOSURE                       R4 P0
        9 CAPTURE                          UPVAL U1
       10 CAPTURE                          UPVAL U2
       11 CALL                             R2 2 1
       12 JUMPIFEQKNIL                     R2 ; [+9]
       14 GETIMPORT                        R3 K2 [table.clone]
       16 GETTABLE                         R4 R1 R2
       17 CALL                             R3 1 1
       18 GETUPVAL                         R4 3
       19 SETTABLEKS                       R4 R3 K4 ["isHidden"]
       21 SETTABLE                         R3 R1 R2
       22 RETURN                           R1 1

PROTO_4:
        0 GETUPVAL                         R1 0
        1 NEWCLOSURE                       R2 P0
        2 CAPTURE                          UPVAL U1
        3 CAPTURE                          VAL R0
        4 CAPTURE                          UPVAL U2
        5 CAPTURE                          UPVAL U3
        6 CALL                             R1 1 0
        7 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["useCallback"]
        3 NEWCLOSURE                       R3 P0
        4 CAPTURE                          VAL R0
        5 CAPTURE                          UPVAL U1
        6 CAPTURE                          UPVAL U2
        7 CAPTURE                          VAL R1
        8 NEWTABLE                         R4 0 2
       10 MOVE                             R5 R0
       11 MOVE                             R6 R1
       12 SETLIST                          R4 R5 2 [1]
       14 CALL                             R2 2 -1
       15 RETURN                           R2 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AvatarCompatibilityPreviewer"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["Dash"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["React"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K5 [require]
       23 GETTABLEKS                       R4 R0 K9 ["Src"]
       25 GETTABLEKS                       R4 R4 K10 ["Types"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K5 [require]
       30 GETTABLEKS                       R5 R0 K9 ["Src"]
       32 GETTABLEKS                       R5 R5 K11 ["Util"]
       34 GETTABLEKS                       R5 R5 K12 ["Constants"]
       36 CALL                             R4 1 1
       37 GETIMPORT                        R5 K5 [require]
       39 GETTABLEKS                       R6 R0 K9 ["Src"]
       41 GETTABLEKS                       R6 R6 K11 ["Util"]
       43 GETTABLEKS                       R6 R6 K13 ["shallowEqual"]
       45 CALL                             R5 1 1
       46 DUPCLOSURE                       R6 K14 [PROTO_0]
       47 DUPCLOSURE                       R7 K15 [PROTO_1]
       48 CAPTURE                          VAL R4
       49 CAPTURE                          VAL R5
       50 DUPCLOSURE                       R8 K16 [PROTO_5]
       51 CAPTURE                          VAL R2
       52 CAPTURE                          VAL R1
       53 CAPTURE                          VAL R7
       54 RETURN                           R8 1
