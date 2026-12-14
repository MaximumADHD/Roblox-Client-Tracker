PROTO_0:
        0 LOADNIL                          R0
        1 LOADNIL                          R1
        2 GETUPVAL                         R2 0
        3 NAMECALL                         R2 R2 K0 ["Get"]
        5 CALL                             R2 1 3
        6 FORGPREP                         R2
        7 LOADK                            R9 K1 ["HumanoidRigDescription"]
        8 NAMECALL                         R7 R6 K2 ["IsA"]
       10 CALL                             R7 2 1
       11 JUMPIFNOT                        R7 ; [+3]
       12 MOVE                             R0 R6
       13 LOADK                            R1 K3 ["body"]
       14 JUMP                             ; [+15]
       15 LOADK                            R9 K4 ["DigitsRigDescription"]
       16 NAMECALL                         R7 R6 K2 ["IsA"]
       18 CALL                             R7 2 1
       19 JUMPIFNOT                        R7 ; [+8]
       20 MOVE                             R0 R6
       21 GETUPVAL                         R7 1
       22 GETTABLEKS                       R7 R7 K5 ["getDescriptionKind"]
       24 MOVE                             R8 R6
       25 CALL                             R7 1 1
       26 MOVE                             R1 R7
       27 JUMP                             ; [+2]
       28 FORGLOOP                         R2 2 ; [-22]
       30 JUMPIFNOTEQKNIL                  R0 ; [+40]
       32 GETUPVAL                         R2 2
       33 GETTABLEKS                       R2 R2 K6 ["current"]
       35 JUMPIFNOT                        R2 ; [+35]
       36 LOADK                            R5 K7 ["Model"]
       37 NAMECALL                         R3 R2 K8 ["FindFirstAncestorOfClass"]
       39 CALL                             R3 2 1
       40 JUMPIFNOT                        R3 ; [+30]
       41 GETIMPORT                        R4 K10 [workspace]
       43 JUMPIFEQ                         R3 R4 ; [+27]
       45 LOADB                            R4 1
       46 GETUPVAL                         R5 0
       47 NAMECALL                         R5 R5 K0 ["Get"]
       49 CALL                             R5 1 1
       50 LENGTH                           R6 R5
       51 JUMPIFNOTEQKN                    R6 K11 [0] ; [+2]
       53 LOADB                            R4 0
       54 MOVE                             R6 R5
       55 LOADNIL                          R7
       56 LOADNIL                          R8
       57 FORGPREP                         R6
       58 JUMPIFEQ                         R10 R3 ; [+8]
       60 MOVE                             R13 R3
       61 NAMECALL                         R11 R10 K12 ["IsDescendantOf"]
       63 CALL                             R11 2 1
       64 JUMPIF                           R11 ; [+2]
       65 LOADB                            R4 0
       66 JUMP                             ; [+2]
       67 FORGLOOP                         R6 2 ; [-10]
       69 JUMPIFNOT                        R4 ; [+1]
       70 RETURN                           R0 0
       71 GETUPVAL                         R2 3
       72 MOVE                             R3 R0
       73 CALL                             R2 1 0
       74 GETUPVAL                         R2 4
       75 MOVE                             R3 R1
       76 CALL                             R2 1 0
       77 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 CALL                             R0 1 0
        3 GETUPVAL                         R0 1
        4 LOADNIL                          R1
        5 CALL                             R0 1 0
        6 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Disconnect"]
        3 CALL                             R0 1 0
        4 GETUPVAL                         R0 1
        5 JUMPIFNOT                        R0 ; [+4]
        6 GETUPVAL                         R0 1
        7 NAMECALL                         R0 R0 K0 ["Disconnect"]
        9 CALL                             R0 1 0
       10 RETURN                           R0 0

PROTO_3:
        0 NEWCLOSURE                       R0 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          UPVAL U1
        3 CAPTURE                          UPVAL U2
        4 CAPTURE                          UPVAL U3
        5 CAPTURE                          UPVAL U4
        6 GETUPVAL                         R1 0
        7 GETTABLEKS                       R1 R1 K0 ["SelectionChanged"]
        9 MOVE                             R3 R0
       10 NAMECALL                         R1 R1 K1 ["Connect"]
       12 CALL                             R1 2 1
       13 MOVE                             R2 R0
       14 CALL                             R2 0 0
       15 LOADNIL                          R2
       16 GETUPVAL                         R3 5
       17 JUMPIFNOT                        R3 ; [+10]
       18 GETUPVAL                         R3 5
       19 GETTABLEKS                       R3 R3 K2 ["Destroying"]
       21 NEWCLOSURE                       R5 P1
       22 CAPTURE                          UPVAL U3
       23 CAPTURE                          UPVAL U4
       24 NAMECALL                         R3 R3 K1 ["Connect"]
       26 CALL                             R3 2 1
       27 MOVE                             R2 R3
       28 NEWCLOSURE                       R3 P2
       29 CAPTURE                          VAL R1
       30 CAPTURE                          REF R2
       31 CLOSEUPVALS                      R2
       32 RETURN                           R3 1

PROTO_4:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["useState"]
        3 LOADNIL                          R1
        4 CALL                             R0 1 2
        5 GETUPVAL                         R2 0
        6 GETTABLEKS                       R2 R2 K0 ["useState"]
        8 LOADNIL                          R3
        9 CALL                             R2 1 2
       10 GETUPVAL                         R4 0
       11 GETTABLEKS                       R4 R4 K1 ["useRef"]
       13 LOADNIL                          R5
       14 CALL                             R4 1 1
       15 SETTABLEKS                       R0 R4 K2 ["current"]
       17 GETUPVAL                         R5 0
       18 GETTABLEKS                       R5 R5 K3 ["useEffect"]
       20 NEWCLOSURE                       R6 P0
       21 CAPTURE                          UPVAL U1
       22 CAPTURE                          UPVAL U2
       23 CAPTURE                          VAL R4
       24 CAPTURE                          VAL R1
       25 CAPTURE                          VAL R3
       26 CAPTURE                          VAL R0
       27 NEWTABLE                         R7 0 1
       29 MOVE                             R8 R0
       30 SETLIST                          R7 R8 1 [1]
       32 CALL                             R5 2 0
       33 MOVE                             R5 R0
       34 MOVE                             R6 R2
       35 RETURN                           R5 2

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [game]
        3 LOADK                            R2 K2 ["Selection"]
        4 NAMECALL                         R0 R0 K3 ["GetService"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [script]
        9 LOADK                            R3 K6 ["AdaptiveAnimationSupport"]
       10 NAMECALL                         R1 R1 K7 ["FindFirstAncestor"]
       12 CALL                             R1 2 1
       13 GETIMPORT                        R2 K9 [require]
       15 GETTABLEKS                       R3 R1 K10 ["Packages"]
       17 GETTABLEKS                       R3 R3 K11 ["React"]
       19 CALL                             R2 1 1
       20 GETIMPORT                        R3 K9 [require]
       22 GETTABLEKS                       R4 R1 K12 ["Src"]
       24 GETTABLEKS                       R4 R4 K13 ["Types"]
       26 CALL                             R3 1 1
       27 GETIMPORT                        R4 K9 [require]
       29 GETTABLEKS                       R5 R1 K12 ["Src"]
       31 GETTABLEKS                       R5 R5 K14 ["Utils"]
       33 GETTABLEKS                       R5 R5 K15 ["DigitsRigUtils"]
       35 CALL                             R4 1 1
       36 DUPCLOSURE                       R5 K16 [PROTO_4]
       37 CAPTURE                          VAL R2
       38 CAPTURE                          VAL R0
       39 CAPTURE                          VAL R4
       40 RETURN                           R5 1
