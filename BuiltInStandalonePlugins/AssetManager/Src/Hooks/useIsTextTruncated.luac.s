PROTO_0:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 JUMPIFNOT                        R2 ; [+4]
        3 GETUPVAL                         R1 2
        4 GETUPVAL                         R2 1
        5 CALL                             R1 1 1
        6 JUMP                             ; [+1]
        7 LOADB                            R1 0
        8 CALL                             R0 1 0
        9 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 GETUPVAL                         R2 2
        3 CALL                             R1 1 -1
        4 CALL                             R0 -1 0
        5 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 NAMECALL                         R5 R4 K0 ["Disconnect"]
        6 CALL                             R5 1 0
        7 FORGLOOP                         R0 2 ; [-4]
        9 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOTEQKNIL                  R0 ; [+3]
        3 LOADNIL                          R0
        4 RETURN                           R0 1
        5 NEWCLOSURE                       R0 P0
        6 CAPTURE                          UPVAL U1
        7 CAPTURE                          UPVAL U2
        8 CAPTURE                          UPVAL U0
        9 NEWTABLE                         R1 0 3
       11 GETUPVAL                         R2 0
       12 LOADK                            R4 K0 ["TextFits"]
       13 NAMECALL                         R2 R2 K1 ["GetPropertyChangedSignal"]
       15 CALL                             R2 2 1
       16 MOVE                             R4 R0
       17 NAMECALL                         R2 R2 K2 ["Connect"]
       19 CALL                             R2 2 1
       20 GETUPVAL                         R3 0
       21 LOADK                            R5 K3 ["AbsoluteSize"]
       22 NAMECALL                         R3 R3 K1 ["GetPropertyChangedSignal"]
       24 CALL                             R3 2 1
       25 MOVE                             R5 R0
       26 NAMECALL                         R3 R3 K2 ["Connect"]
       28 CALL                             R3 2 1
       29 GETUPVAL                         R4 0
       30 LOADK                            R6 K4 ["TextBounds"]
       31 NAMECALL                         R4 R4 K1 ["GetPropertyChangedSignal"]
       33 CALL                             R4 2 1
       34 MOVE                             R6 R0
       35 NAMECALL                         R4 R4 K2 ["Connect"]
       37 CALL                             R4 2 -1
       38 SETLIST                          R1 R2 -1 [1]
       40 GETUPVAL                         R2 1
       41 GETUPVAL                         R3 2
       42 GETUPVAL                         R4 0
       43 CALL                             R3 1 -1
       44 CALL                             R2 -1 0
       45 NEWCLOSURE                       R2 P1
       46 CAPTURE                          VAL R1
       47 RETURN                           R2 1

PROTO_4:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["useState"]
        3 LOADB                            R3 0
        4 CALL                             R2 1 2
        5 GETUPVAL                         R5 1
        6 CALL                             R5 0 1
        7 JUMPIFNOT                        R5 ; [+4]
        8 GETUPVAL                         R4 0
        9 GETTABLEKS                       R4 R4 K1 ["useEffect"]
       11 JUMP                             ; [+3]
       12 GETUPVAL                         R4 0
       13 GETTABLEKS                       R4 R4 K2 ["useLayoutEffect"]
       15 MOVE                             R5 R4
       16 NEWCLOSURE                       R6 P0
       17 CAPTURE                          VAL R3
       18 CAPTURE                          VAL R1
       19 CAPTURE                          UPVAL U2
       20 NEWTABLE                         R7 0 2
       22 MOVE                             R8 R1
       23 MOVE                             R9 R0
       24 SETLIST                          R7 R8 2 [1]
       26 CALL                             R5 2 0
       27 GETUPVAL                         R5 0
       28 GETTABLEKS                       R5 R5 K1 ["useEffect"]
       30 NEWCLOSURE                       R6 P1
       31 CAPTURE                          VAL R1
       32 CAPTURE                          VAL R3
       33 CAPTURE                          UPVAL U2
       34 NEWTABLE                         R7 0 1
       36 MOVE                             R8 R1
       37 SETLIST                          R7 R8 1 [1]
       39 CALL                             R5 2 0
       40 RETURN                           R2 1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssetManager"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["React"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Src"]
       18 GETTABLEKS                       R3 R3 K9 ["Util"]
       20 GETTABLEKS                       R3 R3 K10 ["isLabelTruncated"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K5 [require]
       25 GETTABLEKS                       R4 R0 K8 ["Src"]
       27 GETTABLEKS                       R4 R4 K11 ["Flags"]
       29 GETTABLEKS                       R4 R4 K12 ["getFFlagAmrAvoidCommitStateUpdates"]
       31 CALL                             R3 1 1
       32 DUPCLOSURE                       R4 K13 [PROTO_4]
       33 CAPTURE                          VAL R1
       34 CAPTURE                          VAL R3
       35 CAPTURE                          VAL R2
       36 RETURN                           R4 1
