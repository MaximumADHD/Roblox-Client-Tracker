PROTO_0:
        0 GETUPVAL                         R1 0
        1 MOVE                             R3 R0
        2 NAMECALL                         R1 R1 K0 ["getItem"]
        4 CALL                             R1 2 1
        5 JUMPIFEQKNIL                     R1 ; [+5]
        7 GETTABLEKS                       R2 R1 K1 ["PlaceBranches"]
        9 JUMPIFNOTEQKNIL                  R2 ; [+8]
       11 GETUPVAL                         R2 0
       12 DUPTABLE                         R4 K5 [{["Id"], ["BranchInfoUnavailable"] = True}]
       13 SETTABLEKS                       R0 R4 K2 ["Id"]
       15 NAMECALL                         R2 R2 K6 ["upsertItem"]
       17 CALL                             R2 2 0
       18 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R2 0
        1 GETUPVAL                         R3 1
        2 GETTABLE                         R1 R2 R3
        3 GETUPVAL                         R2 2
        4 JUMPIFEQ                         R1 R2 ; [+2]
        6 LOADB                            R0 0 +1
        7 LOADB                            R0 1
        8 RETURN                           R0 1

PROTO_2:
        0 GETUPVAL                         R2 0
        1 GETUPVAL                         R3 1
        2 GETTABLE                         R1 R2 R3
        3 GETUPVAL                         R2 2
        4 JUMPIFEQ                         R1 R2 ; [+2]
        6 LOADB                            R0 0 +1
        7 LOADB                            R0 1
        8 JUMPIFNOT                        R0 ; [+27]
        9 GETUPVAL                         R0 0
       10 GETUPVAL                         R1 1
       11 LOADNIL                          R2
       12 SETTABLE                         R2 R0 R1
       13 GETIMPORT                        R0 K1 [warn]
       15 LOADK                            R1 K2 ["DiscoverPlaceBranches timed out"]
       16 CALL                             R0 1 0
       17 GETUPVAL                         R0 1
       18 GETUPVAL                         R1 3
       19 MOVE                             R3 R0
       20 NAMECALL                         R1 R1 K3 ["getItem"]
       22 CALL                             R1 2 1
       23 JUMPIFEQKNIL                     R1 ; [+5]
       25 GETTABLEKS                       R2 R1 K4 ["PlaceBranches"]
       27 JUMPIFNOTEQKNIL                  R2 ; [+8]
       29 GETUPVAL                         R2 3
       30 DUPTABLE                         R4 K8 [{["Id"], ["BranchInfoUnavailable"] = True}]
       31 SETTABLEKS                       R0 R4 K5 ["Id"]
       33 NAMECALL                         R2 R2 K9 ["upsertItem"]
       35 CALL                             R2 2 0
       36 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["fetchBranchesForPlacesAsync"]
        3 GETUPVAL                         R2 1
        4 GETUPVAL                         R3 2
        5 GETUPVAL                         R4 3
        6 FASTPCALL                        pcall 4 ; [+2]
        7 GETIMPORT                        R0 K2 [pcall]
        9 CALL                             R0 4 3
       10 GETUPVAL                         R5 4
       11 GETUPVAL                         R6 5
       12 GETTABLE                         R4 R5 R6
       13 GETUPVAL                         R5 6
       14 JUMPIFEQ                         R4 R5 ; [+2]
       16 LOADB                            R3 0 +1
       17 LOADB                            R3 1
       18 JUMPIF                           R3 ; [+1]
       19 RETURN                           R0 0
       20 GETUPVAL                         R3 4
       21 GETUPVAL                         R4 5
       22 LOADNIL                          R5
       23 SETTABLE                         R5 R3 R4
       24 JUMPIFNOT                        R0 ; [+1]
       25 JUMPIF                           R1 ; [+31]
       26 GETIMPORT                        R3 K4 [warn]
       28 LOADK                            R4 K5 ["DiscoverPlaceBranches experienced an error: %*"]
       29 JUMPIFNOT                        R0 ; [+2]
       30 MOVE                             R6 R2
       31 JUMP                             ; [+1]
       32 MOVE                             R6 R1
       33 NAMECALL                         R4 R4 K6 ["format"]
       35 CALL                             R4 2 1
       36 CALL                             R3 1 0
       37 GETUPVAL                         R3 5
       38 GETUPVAL                         R4 7
       39 MOVE                             R6 R3
       40 NAMECALL                         R4 R4 K7 ["getItem"]
       42 CALL                             R4 2 1
       43 JUMPIFEQKNIL                     R4 ; [+5]
       45 GETTABLEKS                       R5 R4 K8 ["PlaceBranches"]
       47 JUMPIFNOTEQKNIL                  R5 ; [+8]
       49 GETUPVAL                         R5 7
       50 DUPTABLE                         R7 K12 [{["Id"], ["BranchInfoUnavailable"] = True}]
       51 SETTABLEKS                       R3 R7 K9 ["Id"]
       53 NAMECALL                         R5 R5 K13 ["upsertItem"]
       55 CALL                             R5 2 0
       56 RETURN                           R0 0
       57 GETUPVAL                         R3 7
       58 DUPTABLE                         R5 K15 [{["Id"], ["PlaceBranches"], ["BranchInfoUnavailable"] = False}]
       59 GETUPVAL                         R6 5
       60 SETTABLEKS                       R6 R5 K9 ["Id"]
       62 SETTABLEKS                       R2 R5 K8 ["PlaceBranches"]
       64 NAMECALL                         R3 R3 K13 ["upsertItem"]
       66 CALL                             R3 2 0
       67 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R4 0
        1 CALL                             R4 0 1
        2 JUMPIFNOT                        R4 ; [+3]
        3 GETUPVAL                         R5 1
        4 GETTABLE                         R4 R5 R0
        5 JUMPIFNOT                        R4 ; [+1]
        6 RETURN                           R0 0
        7 GETUPVAL                         R4 2
        8 ADDK                             R4 R4 K0 [1]
        9 SETUPVAL                         R4 2
       10 GETUPVAL                         R4 2
       11 GETUPVAL                         R5 1
       12 SETTABLE                         R4 R5 R0
       13 NEWCLOSURE                       R5 P0
       14 CAPTURE                          UPVAL U1
       15 CAPTURE                          VAL R0
       16 CAPTURE                          VAL R4
       17 GETIMPORT                        R6 K3 [task.delay]
       19 ORK                              R7 R3 K4 [30]
       20 NEWCLOSURE                       R8 P1
       21 CAPTURE                          UPVAL U1
       22 CAPTURE                          VAL R0
       23 CAPTURE                          VAL R4
       24 CAPTURE                          UPVAL U3
       25 CALL                             R6 2 0
       26 GETIMPORT                        R6 K6 [task.spawn]
       28 NEWCLOSURE                       R7 P2
       29 CAPTURE                          UPVAL U4
       30 CAPTURE                          VAL R1
       31 CAPTURE                          VAL R2
       32 CAPTURE                          VAL R5
       33 CAPTURE                          UPVAL U1
       34 CAPTURE                          VAL R0
       35 CAPTURE                          VAL R4
       36 CAPTURE                          UPVAL U3
       37 CALL                             R6 1 0
       38 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["StartPage"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["PlaceBranches"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Src"]
       18 GETTABLEKS                       R3 R3 K9 ["Network"]
       20 GETTABLEKS                       R3 R3 K10 ["GameCache"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K5 [require]
       25 GETTABLEKS                       R4 R0 K8 ["Src"]
       27 GETTABLEKS                       R4 R4 K11 ["SharedFlags"]
       29 GETTABLEKS                       R4 R4 K12 ["isPlaceBranchUIEnabled"]
       31 CALL                             R3 1 1
       32 NEWTABLE                         R4 0 0
       34 LOADN                            R5 0
       35 DUPCLOSURE                       R6 K13 [PROTO_0]
       36 CAPTURE                          VAL R2
       37 NEWCLOSURE                       R7 P1
       38 CAPTURE                          VAL R3
       39 CAPTURE                          VAL R4
       40 CAPTURE                          REF R5
       41 CAPTURE                          VAL R2
       42 CAPTURE                          VAL R1
       43 CLOSEUPVALS                      R5
       44 RETURN                           R7 1
