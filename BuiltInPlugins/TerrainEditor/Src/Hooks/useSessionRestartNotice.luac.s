PROTO_0:
        0 GETUPVAL                         R2 0
        1 JUMPIFNOTEQ                      R0 R2 ; [+3]
        3 LOADNIL                          R1
        4 RETURN                           R1 1
        5 MOVE                             R1 R0
        6 RETURN                           R1 1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 NEWCLOSURE                       R1 P0
        2 CAPTURE                          UPVAL U1
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R3 0
        1 JUMPIFNOTEQ                      R0 R3 ; [+2]
        3 RETURN                           R0 0
        4 DUPTABLE                         R3 K3 [{"requestedByUserId", "requestedByName", "disconnectAt"}]
        5 SETTABLEKS                       R0 R3 K0 ["requestedByUserId"]
        7 SETTABLEKS                       R1 R3 K1 ["requestedByName"]
        9 SETTABLEKS                       R2 R3 K2 ["disconnectAt"]
       11 GETUPVAL                         R4 1
       12 MOVE                             R5 R3
       13 CALL                             R4 1 0
       14 ADDK                             R5 R2 K4 [5]
       15 GETUPVAL                         R6 2
       16 GETTABLEKS                       R6 R6 K5 ["getServerTimeNow"]
       18 CALL                             R6 0 1
       19 SUB                              R4 R5 R6
       20 GETIMPORT                        R5 K8 [task.delay]
       22 FASTCALL2K                       MATH_MAX R4 K9 ; [+5]
       24 MOVE                             R7 R4
       25 LOADK                            R8 K9 [0]
       26 GETIMPORT                        R6 K12 [math.max]
       28 CALL                             R6 2 1
       29 NEWCLOSURE                       R7 P0
       30 CAPTURE                          UPVAL U1
       31 CAPTURE                          VAL R3
       32 CALL                             R5 2 0
       33 RETURN                           R0 0

PROTO_3:
        0 JUMPIFNOT                        R0 ; [+7]
        1 GETTABLEKS                       R2 R0 K0 ["requestedByUserId"]
        3 GETUPVAL                         R3 0
        4 JUMPIFNOTEQ                      R2 R3 ; [+3]
        6 LOADNIL                          R1
        7 RETURN                           R1 1
        8 MOVE                             R1 R0
        9 RETURN                           R1 1

PROTO_4:
        0 GETUPVAL                         R1 0
        1 NEWCLOSURE                       R2 P0
        2 CAPTURE                          VAL R0
        3 CALL                             R1 1 0
        4 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Disconnect"]
        3 CALL                             R0 1 0
        4 GETUPVAL                         R0 1
        5 JUMPIFNOT                        R0 ; [+4]
        6 GETUPVAL                         R0 1
        7 NAMECALL                         R0 R0 K0 ["Disconnect"]
        9 CALL                             R0 1 0
       10 RETURN                           R0 0

PROTO_6:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOTEQKNIL                  R0 ; [+3]
        3 LOADNIL                          R0
        4 RETURN                           R0 1
        5 GETUPVAL                         R0 1
        6 NAMECALL                         R0 R0 K0 ["GetUserId"]
        8 CALL                             R0 1 1
        9 GETUPVAL                         R1 0
       10 NEWCLOSURE                       R3 P0
       11 CAPTURE                          VAL R0
       12 CAPTURE                          UPVAL U2
       13 CAPTURE                          UPVAL U3
       14 NAMECALL                         R1 R1 K1 ["Connect"]
       16 CALL                             R1 2 1
       17 GETUPVAL                         R3 4
       18 JUMPIFNOT                        R3 ; [+7]
       19 GETUPVAL                         R2 4
       20 NEWCLOSURE                       R4 P1
       21 CAPTURE                          UPVAL U2
       22 NAMECALL                         R2 R2 K1 ["Connect"]
       24 CALL                             R2 2 1
       25 JUMP                             ; [+1]
       26 LOADNIL                          R2
       27 NEWCLOSURE                       R3 P2
       28 CAPTURE                          VAL R1
       29 CAPTURE                          VAL R2
       30 RETURN                           R3 1

PROTO_7:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 CALL                             R0 1 0
        3 RETURN                           R0 0

PROTO_8:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["useState"]
        3 LOADNIL                          R3
        4 CALL                             R2 1 2
        5 GETUPVAL                         R4 0
        6 GETTABLEKS                       R4 R4 K1 ["useEffect"]
        8 NEWCLOSURE                       R5 P0
        9 CAPTURE                          VAL R0
       10 CAPTURE                          UPVAL U1
       11 CAPTURE                          VAL R3
       12 CAPTURE                          UPVAL U2
       13 CAPTURE                          VAL R1
       14 NEWTABLE                         R6 0 2
       16 MOVE                             R7 R0
       17 MOVE                             R8 R1
       18 SETLIST                          R6 R7 2 [1]
       20 CALL                             R4 2 0
       21 GETUPVAL                         R4 0
       22 GETTABLEKS                       R4 R4 K2 ["useCallback"]
       24 NEWCLOSURE                       R5 P1
       25 CAPTURE                          VAL R3
       26 NEWTABLE                         R6 0 0
       28 CALL                             R4 2 1
       29 DUPTABLE                         R5 K5 [{"notice", "dismiss"}]
       30 SETTABLEKS                       R2 R5 K3 ["notice"]
       32 SETTABLEKS                       R4 R5 K4 ["dismiss"]
       34 RETURN                           R5 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["TerrainEditor"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["React"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Src"]
       18 GETTABLEKS                       R3 R3 K9 ["Util"]
       20 GETTABLEKS                       R3 R3 K10 ["ExpandedTerrainRestart"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K12 [game]
       25 LOADK                            R5 K13 ["StudioService"]
       26 NAMECALL                         R3 R3 K14 ["GetService"]
       28 CALL                             R3 2 1
       29 DUPCLOSURE                       R4 K15 [PROTO_8]
       30 CAPTURE                          VAL R1
       31 CAPTURE                          VAL R3
       32 CAPTURE                          VAL R2
       33 RETURN                           R4 1
