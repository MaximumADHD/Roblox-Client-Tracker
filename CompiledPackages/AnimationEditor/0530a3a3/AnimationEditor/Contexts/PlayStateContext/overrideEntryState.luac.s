PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 GETTABLEKS                       R2 R2 K0 ["nodeId"]
        4 GETUPVAL                         R3 2
        5 NAMECALL                         R0 R0 K1 ["UpdateGraphNodeDefinition"]
        7 CALL                             R0 3 -1
        8 RETURN                           R0 -1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 GETTABLEKS                       R2 R2 K0 ["nodeId"]
        4 GETUPVAL                         R3 2
        5 NAMECALL                         R0 R0 K1 ["UpdateGraphNodeDefinition"]
        7 CALL                             R0 3 -1
        8 RETURN                           R0 -1

PROTO_2:
        0 NEWCLOSURE                       R1 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          UPVAL U1
        3 CAPTURE                          UPVAL U2
        4 FASTPCALL                        pcall 1 ; [+2]
        5 GETIMPORT                        R0 K1 [pcall]
        7 CALL                             R0 1 2
        8 MOVE                             R2 R0
        9 JUMPIFNOT                        R2 ; [+4]
       10 JUMPIFEQKB                       R1 TRUE ; [+2]
       12 LOADB                            R2 0 +1
       13 LOADB                            R2 1
       14 RETURN                           R2 1

PROTO_3:
        0 GETTABLEKS                       R6 R2 K0 ["nodeId"]
        2 NAMECALL                         R4 R3 K1 ["idToInstance"]
        4 CALL                             R4 2 1
        5 GETTABLEKS                       R7 R2 K2 ["stateId"]
        7 NAMECALL                         R5 R3 K1 ["idToInstance"]
        9 CALL                             R5 2 1
       10 JUMPIFEQKNIL                     R4 ; [+14]
       12 GETTABLEKS                       R6 R4 K3 ["Parent"]
       14 JUMPIFNOTEQ                      R6 R1 ; [+10]
       16 JUMPIFEQKNIL                     R5 ; [+8]
       18 GETTABLEKS                       R6 R5 K3 ["Parent"]
       20 JUMPIFNOTEQ                      R6 R4 ; [+4]
       22 GETTABLEKS                       R6 R5 K4 ["Archivable"]
       24 JUMPIF                           R6 ; [+2]
       25 LOADNIL                          R6
       26 RETURN                           R6 1
       27 LOADN                            R6 0
       28 NAMECALL                         R7 R4 K5 ["GetChildren"]
       30 CALL                             R7 1 3
       31 FORGPREP                         R7
       32 GETTABLEKS                       R12 R11 K4 ["Archivable"]
       34 JUMPIFNOT                        R12 ; [+1]
       35 ADDK                             R6 R6 K6 [1]
       36 JUMPIFEQ                         R11 R5 ; [+3]
       38 FORGLOOP                         R7 2 ; [-7]
       40 NAMECALL                         R7 R4 K7 ["Clone"]
       42 CALL                             R7 1 1
       43 JUMPIFNOTEQKNIL                  R7 ; [+3]
       45 LOADNIL                          R8
       46 RETURN                           R8 1
       47 NAMECALL                         R9 R7 K5 ["GetChildren"]
       49 CALL                             R9 1 1
       50 GETTABLE                         R8 R9 R6
       51 JUMPIFEQKNIL                     R8 ; [+7]
       53 GETTABLEKS                       R9 R8 K8 ["Name"]
       55 GETTABLEKS                       R10 R5 K8 ["Name"]
       57 JUMPIFEQ                         R9 R10 ; [+6]
       59 NAMECALL                         R9 R7 K9 ["Destroy"]
       61 CALL                             R9 1 0
       62 LOADNIL                          R9
       63 RETURN                           R9 1
       64 GETUPVAL                         R11 0
       65 GETTABLEKS                       R11 R11 K10 ["STATE_MACHINE"]
       67 GETTABLEKS                       R11 R11 K11 ["EntryStateAttribute"]
       69 MOVE                             R12 R8
       70 NAMECALL                         R9 R7 K12 ["SetAttribute"]
       72 CALL                             R9 3 0
       73 NEWCLOSURE                       R10 P0
       74 CAPTURE                          VAL R0
       75 CAPTURE                          VAL R2
       76 CAPTURE                          VAL R7
       77 FASTPCALL                        pcall 1 ; [+2]
       78 GETIMPORT                        R9 K14 [pcall]
       80 CALL                             R9 1 2
       81 NAMECALL                         R11 R7 K9 ["Destroy"]
       83 CALL                             R11 1 0
       84 JUMPIFNOT                        R9 ; [+1]
       85 JUMPIF                           R10 ; [+2]
       86 LOADNIL                          R11
       87 RETURN                           R11 1
       88 NEWCLOSURE                       R11 P1
       89 CAPTURE                          VAL R0
       90 CAPTURE                          VAL R2
       91 CAPTURE                          VAL R4
       92 RETURN                           R11 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AnimationEditor"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Util"]
       11 GETTABLEKS                       R2 R2 K7 ["Constants"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K6 ["Util"]
       18 GETTABLEKS                       R3 R3 K8 ["Instances"]
       20 GETTABLEKS                       R3 R3 K9 ["InstanceRegistry"]
       22 CALL                             R2 1 1
       23 DUPCLOSURE                       R3 K10 [PROTO_3]
       24 CAPTURE                          VAL R1
       25 RETURN                           R3 1
