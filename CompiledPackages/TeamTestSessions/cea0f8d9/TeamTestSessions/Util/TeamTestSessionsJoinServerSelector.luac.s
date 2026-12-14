PROTO_0:
        0 LOADB                            R1 1
        1 GETTABLEKS                       R2 R0 K0 ["capacity"]
        3 JUMPIFEQKNIL                     R2 ; [+10]
        5 GETTABLEKS                       R3 R0 K1 ["playerIds"]
        7 LENGTH                           R2 R3
        8 GETTABLEKS                       R3 R0 K0 ["capacity"]
       10 JUMPIFLT                         R2 R3 ; [+2]
       12 LOADB                            R1 0 +1
       13 LOADB                            R1 1
       14 RETURN                           R1 1

PROTO_1:
        0 LOADNIL                          R1
        1 LOADNIL                          R2
        2 MOVE                             R3 R0
        3 LOADNIL                          R4
        4 LOADNIL                          R5
        5 FORGPREP                         R3
        6 GETTABLEKS                       R8 R7 K0 ["isPublic"]
        8 JUMPIFNOT                        R8 ; [+29]
        9 JUMPIFNOTEQKNIL                  R1 ; [+2]
       11 MOVE                             R1 R7
       12 LOADB                            R8 1
       13 GETTABLEKS                       R9 R7 K1 ["capacity"]
       15 JUMPIFEQKNIL                     R9 ; [+10]
       17 GETTABLEKS                       R10 R7 K2 ["playerIds"]
       19 LENGTH                           R9 R10
       20 GETTABLEKS                       R10 R7 K1 ["capacity"]
       22 JUMPIFLT                         R9 R10 ; [+2]
       24 LOADB                            R8 0 +1
       25 LOADB                            R8 1
       26 JUMPIFNOT                        R8 ; [+11]
       27 JUMPIFEQKNIL                     R2 ; [+9]
       29 GETTABLEKS                       R9 R7 K2 ["playerIds"]
       31 LENGTH                           R8 R9
       32 GETTABLEKS                       R10 R2 K2 ["playerIds"]
       34 LENGTH                           R9 R10
       35 JUMPIFNOTLT                      R9 R8 ; [+2]
       37 MOVE                             R2 R7
       38 FORGLOOP                         R3 2 ; [-33]
       40 JUMPIFNOT                        R1 ; [+17]
       41 LOADB                            R4 1
       42 GETTABLEKS                       R6 R1 K1 ["capacity"]
       44 JUMPIFEQKNIL                     R6 ; [+10]
       46 GETTABLEKS                       R7 R1 K2 ["playerIds"]
       48 LENGTH                           R6 R7
       49 GETTABLEKS                       R7 R1 K1 ["capacity"]
       51 JUMPIFLT                         R6 R7 ; [+2]
       53 LOADB                            R4 0 +1
       54 LOADB                            R4 1
       55 JUMPIFNOT                        R4 ; [+2]
       56 MOVE                             R3 R1
       57 JUMP                             ; [+1]
       58 MOVE                             R3 R2
       59 OR                               R4 R3 R1
       60 JUMPIFNOT                        R4 ; [+20]
       61 GETTABLEKS                       R6 R4 K1 ["capacity"]
       63 JUMPIFEQKNIL                     R6 ; [+17]
       65 GETTABLEKS                       R6 R4 K1 ["capacity"]
       67 LOADN                            R7 0
       68 JUMPIFNOTLT                      R7 R6 ; [+12]
       70 DUPTABLE                         R5 K4 [{"playerCount", "capacity"}]
       71 GETTABLEKS                       R7 R4 K2 ["playerIds"]
       73 LENGTH                           R6 R7
       74 SETTABLEKS                       R6 R5 K3 ["playerCount"]
       76 GETTABLEKS                       R6 R4 K1 ["capacity"]
       78 SETTABLEKS                       R6 R5 K1 ["capacity"]
       80 JUMP                             ; [+1]
       81 LOADNIL                          R5
       82 JUMPIF                           R3 ; [+3]
       83 LOADNIL                          R6
       84 MOVE                             R7 R5
       85 RETURN                           R6 2
       86 DUPTABLE                         R6 K7 [{"gameId", "gameCode"}]
       87 GETTABLEKS                       R7 R3 K5 ["gameId"]
       89 SETTABLEKS                       R7 R6 K5 ["gameId"]
       91 GETTABLEKS                       R7 R3 K6 ["gameCode"]
       93 SETTABLEKS                       R7 R6 K6 ["gameCode"]
       95 MOVE                             R7 R5
       96 RETURN                           R6 2

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["TeamTestSessions"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["TeamTestSessionsTypes"]
       11 CALL                             R1 1 1
       12 NEWTABLE                         R2 1 0
       14 DUPCLOSURE                       R3 K7 [PROTO_0]
       15 DUPCLOSURE                       R4 K8 [PROTO_1]
       16 SETTABLEKS                       R4 R2 K9 ["selectJoinServer"]
       18 RETURN                           R2 1
