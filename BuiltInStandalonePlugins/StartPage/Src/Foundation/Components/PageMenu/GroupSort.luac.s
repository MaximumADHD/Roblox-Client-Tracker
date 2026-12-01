PROTO_0:
        0 GETIMPORT                        R2 K2 [string.lower]
        2 GETTABLEKS                       R3 R0 K3 ["identity"]
        4 GETTABLEKS                       R3 R3 K4 ["name"]
        6 CALL                             R2 1 1
        7 GETIMPORT                        R3 K2 [string.lower]
        9 GETTABLEKS                       R4 R1 K3 ["identity"]
       11 GETTABLEKS                       R4 R4 K4 ["name"]
       13 CALL                             R3 1 1
       14 JUMPIFEQ                         R2 R3 ; [+6]
       16 JUMPIFLT                         R2 R3 ; [+2]
       18 LOADB                            R4 0 +1
       19 LOADB                            R4 1
       20 RETURN                           R4 1
       21 GETTABLEKS                       R5 R0 K3 ["identity"]
       23 GETTABLEKS                       R5 R5 K5 ["id"]
       25 GETTABLEKS                       R6 R1 K3 ["identity"]
       27 GETTABLEKS                       R6 R6 K5 ["id"]
       29 JUMPIFLT                         R5 R6 ; [+2]
       31 LOADB                            R4 0 +1
       32 LOADB                            R4 1
       33 RETURN                           R4 1

PROTO_1:
        0 GETTABLEKS                       R2 R0 K0 ["createdAt"]
        2 GETTABLEKS                       R3 R1 K0 ["createdAt"]
        4 JUMPIFNOTEQ                      R2 R3 ; [+35]
        6 GETIMPORT                        R5 K3 [string.lower]
        8 GETTABLEKS                       R6 R0 K4 ["identity"]
       10 GETTABLEKS                       R6 R6 K5 ["name"]
       12 CALL                             R5 1 1
       13 GETIMPORT                        R6 K3 [string.lower]
       15 GETTABLEKS                       R7 R1 K4 ["identity"]
       17 GETTABLEKS                       R7 R7 K5 ["name"]
       19 CALL                             R6 1 1
       20 JUMPIFEQ                         R5 R6 ; [+6]
       22 JUMPIFLT                         R5 R6 ; [+2]
       24 LOADB                            R4 0 +1
       25 LOADB                            R4 1
       26 RETURN                           R4 1
       27 GETTABLEKS                       R7 R0 K4 ["identity"]
       29 GETTABLEKS                       R7 R7 K6 ["id"]
       31 GETTABLEKS                       R8 R1 K4 ["identity"]
       33 GETTABLEKS                       R8 R8 K6 ["id"]
       35 JUMPIFLT                         R7 R8 ; [+2]
       37 LOADB                            R4 0 +1
       38 LOADB                            R4 1
       39 RETURN                           R4 1
       40 JUMPIFNOTEQKNIL                  R2 ; [+3]
       42 LOADB                            R4 0
       43 RETURN                           R4 1
       44 JUMPIFNOTEQKNIL                  R3 ; [+3]
       46 LOADB                            R4 1
       47 RETURN                           R4 1
       48 JUMPIFLT                         R2 R3 ; [+2]
       50 LOADB                            R4 0 +1
       51 LOADB                            R4 1
       52 RETURN                           R4 1

PROTO_2:
        0 GETIMPORT                        R2 K2 [table.clone]
        2 MOVE                             R3 R0
        3 CALL                             R2 1 1
        4 GETIMPORT                        R3 K4 [table.sort]
        6 MOVE                             R4 R2
        7 GETUPVAL                         R6 0
        8 GETTABLEKS                       R6 R6 K5 ["CreatedAt"]
       10 JUMPIFNOTEQ                      R1 R6 ; [+3]
       12 GETUPVAL                         R5 1
       13 JUMP                             ; [+1]
       14 GETUPVAL                         R5 2
       15 CALL                             R3 2 0
       16 RETURN                           R2 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["StartPage"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Src"]
       11 GETTABLEKS                       R2 R2 K7 ["Types"]
       13 CALL                             R1 1 1
       14 DUPTABLE                         R2 K10 [{["Alphabetical"] = "Alphabetical", ["CreatedAt"] = "CreatedAt"}]
       15 DUPCLOSURE                       R3 K11 [PROTO_0]
       16 DUPCLOSURE                       R4 K12 [PROTO_1]
       17 DUPCLOSURE                       R5 K13 [PROTO_2]
       18 CAPTURE                          VAL R2
       19 CAPTURE                          VAL R4
       20 CAPTURE                          VAL R3
       21 DUPTABLE                         R6 K16 [{"GroupSort", "sortGroups"}]
       22 SETTABLEKS                       R2 R6 K14 ["GroupSort"]
       24 SETTABLEKS                       R5 R6 K15 ["sortGroups"]
       26 RETURN                           R6 1
