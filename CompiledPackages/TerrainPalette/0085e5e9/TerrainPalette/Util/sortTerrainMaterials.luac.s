PROTO_0:
        0 GETIMPORT                        R2 K2 [string.lower]
        2 GETUPVAL                         R3 0
        3 MOVE                             R4 R0
        4 CALL                             R3 1 -1
        5 CALL                             R2 -1 1
        6 GETIMPORT                        R3 K2 [string.lower]
        8 GETUPVAL                         R4 0
        9 MOVE                             R5 R1
       10 CALL                             R4 1 -1
       11 CALL                             R3 -1 1
       12 JUMPIFNOTEQ                      R2 R3 ; [+10]
       14 GETTABLEKS                       R5 R0 K3 ["slotIndex"]
       16 GETTABLEKS                       R6 R1 K3 ["slotIndex"]
       18 JUMPIFLT                         R5 R6 ; [+2]
       20 LOADB                            R4 0 +1
       21 LOADB                            R4 1
       22 RETURN                           R4 1
       23 JUMPIFLT                         R2 R3 ; [+2]
       25 LOADB                            R4 0 +1
       26 LOADB                            R4 1
       27 RETURN                           R4 1

PROTO_1:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R4 R0 K0 ["slotIndex"]
        3 GETTABLE                         R2 R3 R4
        4 GETUPVAL                         R4 0
        5 GETTABLEKS                       R5 R1 K0 ["slotIndex"]
        7 GETTABLE                         R3 R4 R5
        8 JUMPIFEQKNIL                     R2 ; [+8]
       10 JUMPIFEQKNIL                     R3 ; [+6]
       12 JUMPIFLT                         R3 R2 ; [+2]
       14 LOADB                            R4 0 +1
       15 LOADB                            R4 1
       16 RETURN                           R4 1
       17 JUMPIFEQKNIL                     R2 ; [+3]
       19 LOADB                            R4 1
       20 RETURN                           R4 1
       21 JUMPIFEQKNIL                     R3 ; [+3]
       23 LOADB                            R4 0
       24 RETURN                           R4 1
       25 GETTABLEKS                       R5 R0 K0 ["slotIndex"]
       27 GETTABLEKS                       R6 R1 K0 ["slotIndex"]
       29 JUMPIFLT                         R5 R6 ; [+2]
       31 LOADB                            R4 0 +1
       32 LOADB                            R4 1
       33 RETURN                           R4 1

PROTO_2:
        0 GETTABLEKS                       R3 R0 K0 ["slotIndex"]
        2 GETTABLEKS                       R4 R1 K0 ["slotIndex"]
        4 JUMPIFLT                         R3 R4 ; [+2]
        6 LOADB                            R2 0 +1
        7 LOADB                            R2 1
        8 RETURN                           R2 1

PROTO_3:
        0 GETIMPORT                        R4 K2 [table.clone]
        2 MOVE                             R5 R0
        3 CALL                             R4 1 1
        4 JUMPIFNOTEQKS                    R1 K3 ["name"] ; [+8]
        6 GETIMPORT                        R5 K5 [table.sort]
        8 MOVE                             R6 R4
        9 NEWCLOSURE                       R7 P0
       10 CAPTURE                          VAL R3
       11 CALL                             R5 2 0
       12 RETURN                           R4 1
       13 JUMPIFNOTEQKS                    R1 K6 ["recentlyUsed"] ; [+21]
       15 NEWTABLE                         R5 0 0
       17 MOVE                             R6 R2
       18 JUMPIF                           R6 ; [+2]
       19 NEWTABLE                         R6 0 0
       21 MOVE                             R7 R6
       22 LOADNIL                          R8
       23 LOADNIL                          R9
       24 FORGPREP                         R7
       25 SETTABLE                         R10 R5 R11
       26 FORGLOOP                         R7 2 ; [-2]
       28 GETIMPORT                        R7 K5 [table.sort]
       30 MOVE                             R8 R4
       31 NEWCLOSURE                       R9 P1
       32 CAPTURE                          VAL R5
       33 CALL                             R7 2 0
       34 RETURN                           R4 1
       35 GETIMPORT                        R5 K5 [table.sort]
       37 MOVE                             R6 R4
       38 DUPCLOSURE                       R7 K7 [PROTO_2]
       39 CALL                             R5 2 0
       40 RETURN                           R4 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["TerrainPalette"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Types"]
       11 CALL                             R1 1 1
       12 GETIMPORT                        R2 K5 [require]
       14 GETTABLEKS                       R3 R0 K7 ["Domain"]
       16 GETTABLEKS                       R3 R3 K8 ["TerrainMaterialTypes"]
       18 CALL                             R2 1 1
       19 DUPCLOSURE                       R3 K9 [PROTO_3]
       20 RETURN                           R3 1
