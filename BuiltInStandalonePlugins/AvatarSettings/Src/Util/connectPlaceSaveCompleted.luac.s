PROTO_0:
        0 GETIMPORT                        R0 K1 [game]
        2 GETTABLEKS                       R0 R0 K2 ["PlaceId"]
        4 RETURN                           R0 1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETIMPORT                        R1 K3 [Enum.PlacePublishType.Save]
        3 JUMPIFNOTEQ                      R0 R1 ; [+19]
        5 GETUPVAL                         R0 1
        6 JUMPIFNOT                        R0 ; [+16]
        7 GETUPVAL                         R0 2
        8 JUMPIF                           R0 ; [+14]
        9 GETIMPORT                        R0 K5 [Enum.PlacePublishType.None]
       11 SETUPVAL                         R0 0
       12 GETUPVAL                         R0 3
       13 CALL                             R0 0 1
       14 JUMPIFNOT                        R0 ; [+6]
       15 GETUPVAL                         R0 4
       16 CALL                             R0 0 1
       17 GETUPVAL                         R1 5
       18 JUMPIFEQ                         R0 R1 ; [+2]
       20 RETURN                           R0 0
       21 GETUPVAL                         R0 6
       22 CALL                             R0 0 0
       23 RETURN                           R0 0

PROTO_2:
        0 GETIMPORT                        R2 K3 [Enum.PlacePublishType.None]
        2 JUMPIFNOTEQ                      R0 R2 ; [+2]
        4 LOADB                            R1 0 +1
        5 LOADB                            R1 1
        6 SETUPVAL                         R1 0
        7 GETUPVAL                         R1 0
        8 JUMPIFNOT                        R1 ; [+6]
        9 SETUPVAL                         R0 1
       10 LOADB                            R1 0
       11 SETUPVAL                         R1 2
       12 GETUPVAL                         R1 4
       13 CALL                             R1 0 1
       14 SETUPVAL                         R1 3
       15 GETUPVAL                         R1 1
       16 GETIMPORT                        R2 K5 [Enum.PlacePublishType.Save]
       18 JUMPIFNOTEQ                      R1 R2 ; [+19]
       20 GETUPVAL                         R1 2
       21 JUMPIFNOT                        R1 ; [+16]
       22 GETUPVAL                         R1 0
       23 JUMPIF                           R1 ; [+14]
       24 GETIMPORT                        R1 K3 [Enum.PlacePublishType.None]
       26 SETUPVAL                         R1 1
       27 GETUPVAL                         R1 5
       28 CALL                             R1 0 1
       29 JUMPIFNOT                        R1 ; [+6]
       30 GETUPVAL                         R1 4
       31 CALL                             R1 0 1
       32 GETUPVAL                         R2 3
       33 JUMPIFEQ                         R1 R2 ; [+2]
       35 RETURN                           R0 0
       36 GETUPVAL                         R1 6
       37 CALL                             R1 0 0
       38 RETURN                           R0 0

PROTO_3:
        0 SETUPVAL                         R0 0
        1 JUMPIF                           R0 ; [+3]
        2 GETIMPORT                        R1 K3 [Enum.PlacePublishType.None]
        4 SETUPVAL                         R1 1
        5 GETUPVAL                         R1 1
        6 GETIMPORT                        R2 K5 [Enum.PlacePublishType.Save]
        8 JUMPIFNOTEQ                      R1 R2 ; [+19]
       10 GETUPVAL                         R1 0
       11 JUMPIFNOT                        R1 ; [+16]
       12 GETUPVAL                         R1 2
       13 JUMPIF                           R1 ; [+14]
       14 GETIMPORT                        R1 K3 [Enum.PlacePublishType.None]
       16 SETUPVAL                         R1 1
       17 GETUPVAL                         R1 3
       18 CALL                             R1 0 1
       19 JUMPIFNOT                        R1 ; [+6]
       20 GETUPVAL                         R1 4
       21 CALL                             R1 0 1
       22 GETUPVAL                         R2 5
       23 JUMPIFEQ                         R1 R2 ; [+2]
       25 RETURN                           R0 0
       26 GETUPVAL                         R1 6
       27 CALL                             R1 0 0
       28 RETURN                           R0 0

PROTO_4:
        0 GETIMPORT                        R0 K3 [Enum.PlacePublishType.None]
        2 SETUPVAL                         R0 0
        3 LOADB                            R0 0
        4 SETUPVAL                         R0 1
        5 LOADB                            R0 0
        6 SETUPVAL                         R0 2
        7 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Disconnect"]
        3 CALL                             R0 1 0
        4 GETUPVAL                         R0 1
        5 NAMECALL                         R0 R0 K0 ["Disconnect"]
        7 CALL                             R0 1 0
        8 GETUPVAL                         R0 2
        9 NAMECALL                         R0 R0 K0 ["Disconnect"]
       11 CALL                             R0 1 0
       12 RETURN                           R0 0

PROTO_6:
        0 MOVE                             R4 R3
        1 JUMPIF                           R4 ; [+1]
        2 GETUPVAL                         R4 0
        3 GETIMPORT                        R5 K3 [Enum.PlacePublishType.None]
        5 LOADB                            R6 0
        6 LOADB                            R7 0
        7 LOADN                            R8 0
        8 NEWCLOSURE                       R9 P0
        9 CAPTURE                          REF R5
       10 CAPTURE                          REF R7
       11 CAPTURE                          REF R6
       12 CAPTURE                          UPVAL U1
       13 CAPTURE                          VAL R4
       14 CAPTURE                          REF R8
       15 CAPTURE                          VAL R2
       16 LOADK                            R12 K4 ["PublishMediator"]
       17 NAMECALL                         R10 R0 K5 ["GetPluginComponent"]
       19 CALL                             R10 2 1
       20 GETTABLEKS                       R10 R10 K6 ["OperationInProgressChanged"]
       22 NEWCLOSURE                       R12 P1
       23 CAPTURE                          REF R6
       24 CAPTURE                          REF R5
       25 CAPTURE                          REF R7
       26 CAPTURE                          REF R8
       27 CAPTURE                          VAL R4
       28 CAPTURE                          UPVAL U1
       29 CAPTURE                          VAL R2
       30 NAMECALL                         R10 R10 K7 ["Connect"]
       32 CALL                             R10 2 1
       33 GETTABLEKS                       R11 R1 K8 ["GamePublishFinished"]
       35 NEWCLOSURE                       R13 P2
       36 CAPTURE                          REF R7
       37 CAPTURE                          REF R5
       38 CAPTURE                          REF R6
       39 CAPTURE                          UPVAL U1
       40 CAPTURE                          VAL R4
       41 CAPTURE                          REF R8
       42 CAPTURE                          VAL R2
       43 NAMECALL                         R11 R11 K7 ["Connect"]
       45 CALL                             R11 2 1
       46 GETTABLEKS                       R12 R1 K9 ["GamePublishCancelled"]
       48 NEWCLOSURE                       R14 P3
       49 CAPTURE                          REF R5
       50 CAPTURE                          REF R6
       51 CAPTURE                          REF R7
       52 NAMECALL                         R12 R12 K7 ["Connect"]
       54 CALL                             R12 2 1
       55 NEWCLOSURE                       R13 P4
       56 CAPTURE                          VAL R10
       57 CAPTURE                          VAL R11
       58 CAPTURE                          VAL R12
       59 CLOSEUPVALS                      R5
       60 RETURN                           R13 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AvatarSettings"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Src"]
       11 GETTABLEKS                       R2 R2 K7 ["Flags"]
       13 GETTABLEKS                       R2 R2 K8 ["getFFlagAvatarSettingsSaveWarningSkipsNewPlace"]
       15 CALL                             R1 1 1
       16 DUPCLOSURE                       R2 K9 [PROTO_0]
       17 DUPCLOSURE                       R3 K10 [PROTO_6]
       18 CAPTURE                          VAL R2
       19 CAPTURE                          VAL R1
       20 RETURN                           R3 1
