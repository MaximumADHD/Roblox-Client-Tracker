PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETIMPORT                        R2 K1 [game]
        3 GETTABLEKS                       R2 R2 K2 ["GameId"]
        5 GETUPVAL                         R3 1
        6 NAMECALL                         R0 R0 K3 ["getEligibility"]
        8 CALL                             R0 3 -1
        9 RETURN                           R0 -1

PROTO_1:
        0 NEWCLOSURE                       R1 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          UPVAL U1
        3 FASTPCALL                        pcall 1 ; [+2]
        4 GETIMPORT                        R0 K1 [pcall]
        6 CALL                             R0 1 2
        7 GETUPVAL                         R2 1
        8 LOADNIL                          R3
        9 LOADNIL                          R4
       10 FORGPREP                         R2
       11 GETUPVAL                         R7 2
       12 LOADNIL                          R8
       13 SETTABLE                         R8 R7 R6
       14 FORGLOOP                         R2 2 ; [-4]
       16 JUMPIF                           R0 ; [+7]
       17 GETIMPORT                        R2 K3 [warn]
       19 LOADK                            R3 K4 ["getEligibility failed"]
       20 MOVE                             R4 R1
       21 CALL                             R2 2 0
       22 NEWTABLE                         R1 0 0
       24 NEWTABLE                         R2 0 0
       26 GETUPVAL                         R3 1
       27 LOADNIL                          R4
       28 LOADNIL                          R5
       29 FORGPREP                         R3
       30 GETTABLE                         R9 R1 R7
       31 JUMPIFEQKB                       R9 TRUE ; [+2]
       33 LOADB                            R8 0 +1
       34 LOADB                            R8 1
       35 SETTABLE                         R8 R2 R7
       36 FORGLOOP                         R3 2 ; [-7]
       38 GETUPVAL                         R3 3
       39 GETUPVAL                         R5 4
       40 MOVE                             R6 R2
       41 CALL                             R5 1 -1
       42 NAMECALL                         R3 R3 K5 ["dispatch"]
       44 CALL                             R3 -1 0
       45 RETURN                           R0 0

PROTO_2:
        0 GETTABLEKS                       R2 R1 K0 ["playTestersController"]
        2 JUMPIFNOTEQKNIL                  R2 ; [+2]
        4 RETURN                           R0 0
        5 NAMECALL                         R3 R0 K1 ["getState"]
        7 CALL                             R3 1 1
        8 GETTABLEKS                       R3 R3 K2 ["EarlyTesters"]
       10 GETTABLEKS                       R3 R3 K3 ["MemberEligibility"]
       12 NEWTABLE                         R4 0 0
       14 GETUPVAL                         R5 0
       15 LOADNIL                          R6
       16 LOADNIL                          R7
       17 FORGPREP                         R5
       18 GETTABLEKS                       R10 R9 K4 ["userId"]
       20 GETTABLE                         R11 R3 R10
       21 JUMPIFNOTEQKNIL                  R11 ; [+14]
       23 GETUPVAL                         R12 1
       24 GETTABLE                         R11 R12 R10
       25 JUMPIF                           R11 ; [+10]
       26 GETUPVAL                         R11 1
       27 LOADB                            R12 1
       28 SETTABLE                         R12 R11 R10
       29 FASTCALL2                        TABLE_INSERT R4 R10 ; [+5]
       31 MOVE                             R12 R4
       32 MOVE                             R13 R10
       33 GETIMPORT                        R11 K7 [table.insert]
       35 CALL                             R11 2 0
       36 FORGLOOP                         R5 2 ; [-19]
       38 LENGTH                           R5 R4
       39 JUMPIFNOTEQKN                    R5 K8 [0] ; [+2]
       41 RETURN                           R0 0
       42 GETIMPORT                        R5 K11 [coroutine.wrap]
       44 NEWCLOSURE                       R6 P0
       45 CAPTURE                          VAL R2
       46 CAPTURE                          VAL R4
       47 CAPTURE                          UPVAL U1
       48 CAPTURE                          VAL R0
       49 CAPTURE                          UPVAL U2
       50 CALL                             R5 1 1
       51 CALL                             R5 0 0
       52 RETURN                           R0 0

PROTO_3:
        0 NEWCLOSURE                       R1 P0
        1 CAPTURE                          VAL R0
        2 CAPTURE                          UPVAL U0
        3 CAPTURE                          UPVAL U1
        4 RETURN                           R1 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETTABLEKS                       R0 R0 K2 ["Parent"]
        9 GETIMPORT                        R1 K4 [require]
       11 GETTABLEKS                       R2 R0 K5 ["Src"]
       13 GETTABLEKS                       R2 R2 K6 ["Actions"]
       15 GETTABLEKS                       R2 R2 K7 ["AddEarlyTesterMemberEligibility"]
       17 CALL                             R1 1 1
       18 NEWTABLE                         R2 0 0
       20 DUPCLOSURE                       R3 K8 [PROTO_3]
       21 CAPTURE                          VAL R2
       22 CAPTURE                          VAL R1
       23 RETURN                           R3 1
