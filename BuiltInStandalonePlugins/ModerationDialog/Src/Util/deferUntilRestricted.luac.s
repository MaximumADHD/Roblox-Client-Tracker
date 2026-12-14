PROTO_0:
        0 GETTABLEKS                       R1 R0 K0 ["RestrictionDoesNotExist"]
        2 JUMPIFNOT                        R1 ; [+2]
        3 LOADB                            R1 0
        4 RETURN                           R1 1
        5 GETTABLEKS                       R1 R0 K1 ["RestrictionInfo"]
        7 JUMPIFNOT                        R1 ; [+6]
        8 GETTABLEKS                       R2 R1 K2 ["Source"]
       10 JUMPIFNOTEQKN                    R2 K3 [4] ; [+3]
       12 LOADB                            R2 1
       13 RETURN                           R2 1
       14 GETTABLEKS                       R2 R0 K4 ["ModerationInfo"]
       16 JUMPIFNOT                        R2 ; [+6]
       17 GETTABLEKS                       R3 R2 K5 ["InterventionId"]
       19 JUMPIFEQKNIL                     R3 ; [+3]
       21 LOADB                            R3 1
       22 RETURN                           R3 1
       23 LOADB                            R3 0
       24 RETURN                           R3 1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+1]
        2 RETURN                           R0 0
        3 LOADB                            R0 1
        4 SETUPVAL                         R0 0
        5 GETUPVAL                         R0 1
        6 NAMECALL                         R0 R0 K0 ["Disconnect"]
        8 CALL                             R0 1 0
        9 GETUPVAL                         R0 2
       10 GETTABLEKS                       R0 R0 K1 ["finishFullLoading"]
       12 LOADNIL                          R1
       13 CALL                             R0 1 0
       14 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOT                        R1 ; [+1]
        2 RETURN                           R0 0
        3 LOADB                            R1 1
        4 SETUPVAL                         R1 0
        5 DUPTABLE                         R1 K2 [{"restriction", "connection"}]
        6 SETTABLEKS                       R0 R1 K0 ["restriction"]
        8 GETUPVAL                         R2 2
        9 SETTABLEKS                       R2 R1 K1 ["connection"]
       11 SETUPVAL                         R1 1
       12 GETUPVAL                         R1 3
       13 GETTABLEKS                       R1 R1 K3 ["finishFullLoading"]
       15 GETUPVAL                         R2 1
       16 CALL                             R1 1 0
       17 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOT                        R1 ; [+5]
        2 GETUPVAL                         R1 0
        3 LOADNIL                          R2
        4 SETTABLEKS                       R2 R1 K0 ["restriction"]
        6 RETURN                           R0 0
        7 GETUPVAL                         R1 1
        8 JUMPIF                           R1 ; [+2]
        9 LOADB                            R1 1
       10 SETUPVAL                         R1 2
       11 GETTABLEKS                       R2 R0 K1 ["RestrictionDoesNotExist"]
       13 JUMPIFNOT                        R2 ; [+2]
       14 LOADB                            R1 0
       15 JUMP                             ; [+19]
       16 GETTABLEKS                       R2 R0 K2 ["RestrictionInfo"]
       18 JUMPIFNOT                        R2 ; [+6]
       19 GETTABLEKS                       R3 R2 K3 ["Source"]
       21 JUMPIFNOTEQKN                    R3 K4 [4] ; [+3]
       23 LOADB                            R1 1
       24 JUMP                             ; [+10]
       25 GETTABLEKS                       R3 R0 K5 ["ModerationInfo"]
       27 JUMPIFNOT                        R3 ; [+6]
       28 GETTABLEKS                       R4 R3 K6 ["InterventionId"]
       30 JUMPIFEQKNIL                     R4 ; [+3]
       32 LOADB                            R1 1
       33 JUMP                             ; [+1]
       34 LOADB                            R1 0
       35 JUMPIFNOT                        R1 ; [+17]
       36 GETUPVAL                         R1 3
       37 JUMPIFNOT                        R1 ; [+1]
       38 RETURN                           R0 0
       39 LOADB                            R1 1
       40 SETUPVAL                         R1 3
       41 DUPTABLE                         R1 K8 [{"restriction", "connection"}]
       42 SETTABLEKS                       R0 R1 K0 ["restriction"]
       44 GETUPVAL                         R2 4
       45 SETTABLEKS                       R2 R1 K7 ["connection"]
       47 SETUPVAL                         R1 0
       48 GETUPVAL                         R1 5
       49 GETTABLEKS                       R1 R1 K9 ["finishFullLoading"]
       51 GETUPVAL                         R2 0
       52 CALL                             R1 1 0
       53 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 JUMPIF                           R0 ; [+14]
        2 GETUPVAL                         R0 1
        3 JUMPIFNOT                        R0 ; [+1]
        4 RETURN                           R0 0
        5 LOADB                            R0 1
        6 SETUPVAL                         R0 1
        7 GETUPVAL                         R0 2
        8 NAMECALL                         R0 R0 K0 ["Disconnect"]
       10 CALL                             R0 1 0
       11 GETUPVAL                         R0 3
       12 GETTABLEKS                       R0 R0 K1 ["finishFullLoading"]
       14 LOADNIL                          R1
       15 CALL                             R0 1 0
       16 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["moderationController"]
        3 NAMECALL                         R0 R0 K1 ["GetRestrictionInfoAsync"]
        5 CALL                             R0 1 -1
        6 RETURN                           R0 -1

PROTO_6:
        0 LOADB                            R1 0
        1 LOADNIL                          R2
        2 LOADNIL                          R3
        3 LOADB                            R4 0
        4 LOADB                            R5 0
        5 NEWCLOSURE                       R6 P0
        6 CAPTURE                          REF R1
        7 CAPTURE                          REF R3
        8 CAPTURE                          VAL R0
        9 NEWCLOSURE                       R7 P1
       10 CAPTURE                          REF R1
       11 CAPTURE                          REF R2
       12 CAPTURE                          REF R3
       13 CAPTURE                          VAL R0
       14 NEWCLOSURE                       R8 P2
       15 CAPTURE                          REF R2
       16 CAPTURE                          REF R4
       17 CAPTURE                          REF R5
       18 CAPTURE                          REF R1
       19 CAPTURE                          REF R3
       20 CAPTURE                          VAL R0
       21 GETTABLEKS                       R9 R0 K0 ["moderationController"]
       23 GETTABLEKS                       R9 R9 K1 ["ShowModerationDialogV2"]
       25 MOVE                             R11 R8
       26 NAMECALL                         R9 R9 K2 ["Connect"]
       28 CALL                             R9 2 1
       29 MOVE                             R3 R9
       30 GETIMPORT                        R9 K5 [task.delay]
       32 GETTABLEKS                       R10 R0 K6 ["queryTimeoutSeconds"]
       34 NEWCLOSURE                       R11 P3
       35 CAPTURE                          REF R4
       36 CAPTURE                          REF R1
       37 CAPTURE                          REF R3
       38 CAPTURE                          VAL R0
       39 CALL                             R9 2 0
       40 NEWCLOSURE                       R10 P4
       41 CAPTURE                          VAL R0
       42 FASTPCALL                        pcall 1 ; [+2]
       43 GETIMPORT                        R9 K8 [pcall]
       45 CALL                             R9 1 2
       46 LOADB                            R4 1
       47 JUMPIF                           R9 ; [+12]
       48 JUMPIFNOT                        R1 ; [+1]
       49 JUMP                             ; [+8]
       50 LOADB                            R1 1
       51 NAMECALL                         R11 R3 K9 ["Disconnect"]
       53 CALL                             R11 1 0
       54 GETTABLEKS                       R11 R0 K10 ["finishFullLoading"]
       56 LOADNIL                          R12
       57 CALL                             R11 1 0
       58 CLOSEUPVALS                      R1
       59 RETURN                           R0 0
       60 GETTABLEKS                       R12 R10 K11 ["RestrictionDoesNotExist"]
       62 JUMPIFNOT                        R12 ; [+2]
       63 LOADB                            R11 0
       64 JUMP                             ; [+19]
       65 GETTABLEKS                       R12 R10 K12 ["RestrictionInfo"]
       67 JUMPIFNOT                        R12 ; [+6]
       68 GETTABLEKS                       R13 R12 K13 ["Source"]
       70 JUMPIFNOTEQKN                    R13 K14 [4] ; [+3]
       72 LOADB                            R11 1
       73 JUMP                             ; [+10]
       74 GETTABLEKS                       R13 R10 K15 ["ModerationInfo"]
       76 JUMPIFNOT                        R13 ; [+6]
       77 GETTABLEKS                       R14 R13 K16 ["InterventionId"]
       79 JUMPIFEQKNIL                     R14 ; [+3]
       81 LOADB                            R11 1
       82 JUMP                             ; [+1]
       83 LOADB                            R11 0
       84 JUMPIF                           R11 ; [+2]
       85 CLOSEUPVALS                      R1
       86 RETURN                           R0 0
       87 JUMPIFNOT                        R5 ; [+12]
       88 JUMPIFNOT                        R1 ; [+1]
       89 JUMP                             ; [+8]
       90 LOADB                            R1 1
       91 NAMECALL                         R11 R3 K9 ["Disconnect"]
       93 CALL                             R11 1 0
       94 GETTABLEKS                       R11 R0 K10 ["finishFullLoading"]
       96 LOADNIL                          R12
       97 CALL                             R11 1 0
       98 CLOSEUPVALS                      R1
       99 RETURN                           R0 0
      100 JUMPIFNOT                        R1 ; [+1]
      101 JUMP                             ; [+11]
      102 LOADB                            R1 1
      103 DUPTABLE                         R11 K19 [{"restriction", "connection"}]
      104 SETTABLEKS                       R10 R11 K17 ["restriction"]
      106 SETTABLEKS                       R3 R11 K18 ["connection"]
      108 MOVE                             R2 R11
      109 GETTABLEKS                       R11 R0 K10 ["finishFullLoading"]
      111 MOVE                             R12 R2
      112 CALL                             R11 1 0
      113 CLOSEUPVALS                      R1
      114 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 DUPCLOSURE                       R0 K0 [PROTO_0]
        2 DUPCLOSURE                       R1 K1 [PROTO_6]
        3 RETURN                           R1 1
