PROTO_0:
        0 GETUPVAL                         R0 0
        1 JUMPIF                           R0 ; [+3]
        2 GETUPVAL                         R0 1
        3 GETUPVAL                         R1 2
        4 CALL                             R0 1 0
        5 RETURN                           R0 0

PROTO_1:
        0 LOADB                            R0 1
        1 SETUPVAL                         R0 0
        2 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+2]
        2 GETUPVAL                         R0 1
        3 JUMPIF                           R0 ; [+1]
        4 RETURN                           R0 0
        5 LOADB                            R0 0
        6 GETUPVAL                         R1 2
        7 GETUPVAL                         R3 0
        8 NAMECALL                         R1 R1 K0 ["fetchAssetTechnicalDetailsAsync"]
       10 CALL                             R1 2 1
       11 NEWCLOSURE                       R3 P0
       12 CAPTURE                          REF R0
       13 CAPTURE                          UPVAL U3
       14 CAPTURE                          UPVAL U4
       15 NAMECALL                         R1 R1 K1 ["andThen"]
       17 CALL                             R1 2 0
       18 NEWCLOSURE                       R1 P1
       19 CAPTURE                          REF R0
       20 CLOSEUPVALS                      R0
       21 RETURN                           R1 1

PROTO_3:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["use"]
        3 CALL                             R1 0 1
        4 MOVE                             R2 R0
        5 JUMPIFNOT                        R0 ; [+19]
        6 GETUPVAL                         R3 1
        7 CALL                             R3 0 1
        8 JUMPIFNOT                        R3 ; [+16]
        9 MOVE                             R5 R0
       10 NAMECALL                         R3 R1 K1 ["getItemInfo"]
       12 CALL                             R3 2 1
       13 JUMPIFNOT                        R3 ; [+3]
       14 GETTABLEKS                       R4 R3 K2 ["VersionNumber"]
       16 JUMP                             ; [+1]
       17 LOADNIL                          R4
       18 LOADK                            R5 K3 ["%*@%*"]
       19 MOVE                             R7 R0
       20 MOVE                             R8 R4
       21 NAMECALL                         R5 R5 K4 ["format"]
       23 CALL                             R5 3 1
       24 MOVE                             R2 R5
       25 GETUPVAL                         R3 2
       26 LOADNIL                          R4
       27 CALL                             R3 1 2
       28 GETUPVAL                         R5 2
       29 MOVE                             R6 R2
       30 CALL                             R5 1 2
       31 JUMPIFEQ                         R2 R5 ; [+7]
       33 MOVE                             R7 R6
       34 MOVE                             R8 R2
       35 CALL                             R7 1 0
       36 MOVE                             R7 R4
       37 LOADNIL                          R8
       38 CALL                             R7 1 0
       39 JUMPIFNOT                        R0 ; [+5]
       40 MOVE                             R9 R0
       41 NAMECALL                         R7 R1 K5 ["getAssetTechnicalDetails"]
       43 CALL                             R7 2 1
       44 JUMP                             ; [+1]
       45 LOADNIL                          R7
       46 LOADB                            R8 0
       47 JUMPIFEQKNIL                     R0 ; [+11]
       49 LOADB                            R8 0
       50 JUMPIFNOTEQKNIL                  R7 ; [+8]
       52 LOADB                            R8 0
       53 JUMPIFEQ                         R3 R2 ; [+5]
       55 MOVE                             R10 R0
       56 NAMECALL                         R8 R1 K6 ["canFetchAssetTechnicalDetails"]
       58 CALL                             R8 2 1
       59 GETUPVAL                         R9 3
       60 NEWCLOSURE                       R10 P0
       61 CAPTURE                          VAL R0
       62 CAPTURE                          VAL R8
       63 CAPTURE                          VAL R1
       64 CAPTURE                          VAL R4
       65 CAPTURE                          REF R2
       66 NEWTABLE                         R11 0 2
       68 MOVE                             R12 R2
       69 MOVE                             R13 R8
       70 SETLIST                          R11 R12 2 [1]
       72 CALL                             R9 2 0
       73 CLOSEUPVALS                      R2
       74 RETURN                           R7 2

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssetManager"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["AssetManagement"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Packages"]
       18 GETTABLEKS                       R3 R3 K8 ["React"]
       20 CALL                             R2 1 1
       21 GETTABLEKS                       R3 R2 K9 ["useState"]
       23 GETTABLEKS                       R4 R2 K10 ["useEffect"]
       25 GETIMPORT                        R5 K5 [require]
       27 GETTABLEKS                       R6 R0 K11 ["Src"]
       29 GETTABLEKS                       R6 R6 K12 ["Controllers"]
       31 GETTABLEKS                       R6 R6 K13 ["ItemsController"]
       33 CALL                             R5 1 1
       34 GETIMPORT                        R6 K5 [require]
       36 GETTABLEKS                       R7 R0 K11 ["Src"]
       38 GETTABLEKS                       R7 R7 K14 ["Flags"]
       40 GETTABLEKS                       R7 R7 K15 ["getFFlagAmrAssetVersionChanged"]
       42 CALL                             R6 1 1
       43 DUPCLOSURE                       R7 K16 [PROTO_3]
       44 CAPTURE                          VAL R5
       45 CAPTURE                          VAL R6
       46 CAPTURE                          VAL R3
       47 CAPTURE                          VAL R4
       48 RETURN                           R7 1
