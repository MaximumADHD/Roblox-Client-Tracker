PROTO_0:
        0 GETIMPORT                        R2 K2 [table.clone]
        2 GETUPVAL                         R3 0
        3 GETTABLEKS                       R3 R3 K3 ["current"]
        5 CALL                             R2 1 1
        6 JUMPIFNOT                        R1 ; [+2]
        7 SETTABLE                         R1 R2 R0
        8 JUMP                             ; [+2]
        9 LOADNIL                          R3
       10 SETTABLE                         R3 R2 R0
       11 GETUPVAL                         R3 0
       12 GETIMPORT                        R4 K5 [table.freeze]
       14 MOVE                             R5 R2
       15 CALL                             R4 1 1
       16 SETTABLEKS                       R4 R3 K3 ["current"]
       18 GETUPVAL                         R3 1
       19 GETUPVAL                         R4 0
       20 GETTABLEKS                       R4 R4 K3 ["current"]
       22 CALL                             R3 1 0
       23 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["current"]
        3 LENGTH                           R1 R0
        4 LOADN                            R2 2
        5 JUMPIFNOTLT                      R2 R1 ; [+19]
        7 GETIMPORT                        R1 K3 [table.remove]
        9 MOVE                             R2 R0
       10 LOADN                            R3 1
       11 CALL                             R1 2 1
       12 GETUPVAL                         R3 1
       13 GETTABLEKS                       R3 R3 K0 ["current"]
       15 GETTABLE                         R2 R3 R1
       16 JUMPIFNOT                        R2 ; [+7]
       17 NAMECALL                         R3 R2 K4 ["Destroy"]
       19 CALL                             R3 1 0
       20 GETUPVAL                         R3 2
       21 MOVE                             R4 R1
       22 LOADNIL                          R5
       23 CALL                             R3 2 0
       24 JUMPBACK                         ; [-22]
       25 RETURN                           R0 0

PROTO_2:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["current"]
        3 GETUPVAL                         R5 0
        4 GETTABLEKS                       R5 R5 K0 ["current"]
        6 GETTABLE                         R4 R5 R0
        7 ORK                              R3 R4 K2 [0]
        8 ADDK                             R2 R3 K1 [1]
        9 SETTABLE                         R2 R1 R0
       10 GETIMPORT                        R1 K5 [table.find]
       12 GETUPVAL                         R2 1
       13 GETTABLEKS                       R2 R2 K0 ["current"]
       15 MOVE                             R3 R0
       16 CALL                             R1 2 1
       17 JUMPIFNOT                        R1 ; [+7]
       18 GETIMPORT                        R2 K7 [table.remove]
       20 GETUPVAL                         R3 1
       21 GETTABLEKS                       R3 R3 K0 ["current"]
       23 MOVE                             R4 R1
       24 CALL                             R2 2 0
       25 GETUPVAL                         R3 2
       26 GETTABLEKS                       R3 R3 K0 ["current"]
       28 GETTABLE                         R2 R3 R0
       29 JUMPIF                           R2 ; [+5]
       30 GETUPVAL                         R3 3
       31 GETTABLEKS                       R3 R3 K0 ["current"]
       33 GETTABLE                         R2 R3 R0
       34 JUMPIFNOT                        R2 ; [+1]
       35 RETURN                           R0 0
       36 GETUPVAL                         R2 3
       37 GETTABLEKS                       R2 R2 K0 ["current"]
       39 LOADB                            R3 1
       40 SETTABLE                         R3 R2 R0
       41 GETUPVAL                         R3 4
       42 MOVE                             R4 R0
       43 FASTPCALL                        pcall 2 ; [+2]
       44 GETIMPORT                        R2 K9 [pcall]
       46 CALL                             R2 2 2
       47 GETUPVAL                         R4 3
       48 GETTABLEKS                       R4 R4 K0 ["current"]
       50 LOADNIL                          R5
       51 SETTABLE                         R5 R4 R0
       52 JUMPIF                           R2 ; [+13]
       53 GETIMPORT                        R4 K11 [warn]
       55 LOADK                            R5 K12 ["[Gen3d] Failed to load the generated model: %*"]
       56 FASTCALL1                        TOSTRING R3 ; [+3]
       57 MOVE                             R8 R3
       58 GETIMPORT                        R7 K14 [tostring]
       60 CALL                             R7 1 1
       61 NAMECALL                         R5 R5 K15 ["format"]
       63 CALL                             R5 2 1
       64 CALL                             R4 1 0
       65 RETURN                           R0 0
       66 GETUPVAL                         R4 5
       67 GETTABLEKS                       R4 R4 K0 ["current"]
       69 JUMPIFNOT                        R4 ; [+4]
       70 NAMECALL                         R4 R3 K16 ["Destroy"]
       72 CALL                             R4 1 0
       73 RETURN                           R0 0
       74 GETUPVAL                         R4 6
       75 MOVE                             R5 R0
       76 MOVE                             R6 R3
       77 CALL                             R4 2 0
       78 GETUPVAL                         R6 0
       79 GETTABLEKS                       R6 R6 K0 ["current"]
       81 GETTABLE                         R5 R6 R0
       82 ORK                              R4 R5 K2 [0]
       83 JUMPIFNOTEQKN                    R4 K2 [0] ; [+12]
       85 GETUPVAL                         R5 1
       86 GETTABLEKS                       R5 R5 K0 ["current"]
       88 FASTCALL2                        TABLE_INSERT R5 R0 ; [+4]
       90 MOVE                             R6 R0
       91 GETIMPORT                        R4 K18 [table.insert]
       93 CALL                             R4 2 0
       94 GETUPVAL                         R4 7
       95 CALL                             R4 0 0
       96 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R4 0
        1 GETTABLEKS                       R4 R4 K2 ["current"]
        3 GETTABLE                         R3 R4 R0
        4 ORK                              R2 R3 K1 [0]
        5 SUBK                             R1 R2 K0 [1]
        6 LOADN                            R2 0
        7 JUMPIFNOTLT                      R2 R1 ; [+6]
        9 GETUPVAL                         R2 0
       10 GETTABLEKS                       R2 R2 K2 ["current"]
       12 SETTABLE                         R1 R2 R0
       13 JUMP                             ; [+5]
       14 GETUPVAL                         R2 0
       15 GETTABLEKS                       R2 R2 K2 ["current"]
       17 LOADNIL                          R3
       18 SETTABLE                         R3 R2 R0
       19 LOADN                            R2 0
       20 JUMPIFNOTLE                      R1 R2 ; [+17]
       22 GETUPVAL                         R3 1
       23 GETTABLEKS                       R3 R3 K2 ["current"]
       25 GETTABLE                         R2 R3 R0
       26 JUMPIFNOT                        R2 ; [+11]
       27 GETUPVAL                         R3 2
       28 GETTABLEKS                       R3 R3 K2 ["current"]
       30 FASTCALL2                        TABLE_INSERT R3 R0 ; [+4]
       32 MOVE                             R4 R0
       33 GETIMPORT                        R2 K5 [table.insert]
       35 CALL                             R2 2 0
       36 GETUPVAL                         R2 3
       37 CALL                             R2 0 0
       38 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 LOADB                            R1 1
        2 SETTABLEKS                       R1 R0 K0 ["current"]
        4 GETUPVAL                         R0 1
        5 GETTABLEKS                       R0 R0 K0 ["current"]
        7 LOADNIL                          R1
        8 LOADNIL                          R2
        9 FORGPREP                         R0
       10 NAMECALL                         R5 R4 K1 ["Destroy"]
       12 CALL                             R5 1 0
       13 FORGLOOP                         R0 2 ; [-4]
       15 GETUPVAL                         R0 1
       16 GETUPVAL                         R1 2
       17 SETTABLEKS                       R1 R0 K0 ["current"]
       19 RETURN                           R0 0

PROTO_5:
        0 NEWCLOSURE                       R0 P0
        1 CAPTURE                          UPVAL U0
        2 CAPTURE                          UPVAL U1
        3 CAPTURE                          UPVAL U2
        4 RETURN                           R0 1

PROTO_6:
        0 DUPTABLE                         R0 K3 [{"generatedModels", "loadGeneratedModelAsync", "releaseGeneratedModel"}]
        1 GETUPVAL                         R1 0
        2 SETTABLEKS                       R1 R0 K0 ["generatedModels"]
        4 GETUPVAL                         R1 1
        5 SETTABLEKS                       R1 R0 K1 ["loadGeneratedModelAsync"]
        7 GETUPVAL                         R1 2
        8 SETTABLEKS                       R1 R0 K2 ["releaseGeneratedModel"]
       10 RETURN                           R0 1

PROTO_7:
        0 GETTABLEKS                       R1 R0 K0 ["LoadGeneratedModelAsync"]
        2 JUMPIF                           R1 ; [+1]
        3 GETUPVAL                         R1 0
        4 GETUPVAL                         R2 1
        5 GETTABLEKS                       R2 R2 K1 ["useState"]
        7 GETUPVAL                         R3 2
        8 CALL                             R2 1 2
        9 GETUPVAL                         R4 1
       10 GETTABLEKS                       R4 R4 K2 ["useRef"]
       12 GETUPVAL                         R5 2
       13 CALL                             R4 1 1
       14 GETUPVAL                         R5 1
       15 GETTABLEKS                       R5 R5 K2 ["useRef"]
       17 NEWTABLE                         R6 0 0
       19 CALL                             R5 1 1
       20 GETUPVAL                         R6 1
       21 GETTABLEKS                       R6 R6 K2 ["useRef"]
       23 NEWTABLE                         R7 0 0
       25 CALL                             R6 1 1
       26 GETUPVAL                         R7 1
       27 GETTABLEKS                       R7 R7 K2 ["useRef"]
       29 NEWTABLE                         R8 0 0
       31 CALL                             R7 1 1
       32 GETUPVAL                         R8 1
       33 GETTABLEKS                       R8 R8 K2 ["useRef"]
       35 LOADB                            R9 0
       36 CALL                             R8 1 1
       37 GETUPVAL                         R9 1
       38 GETTABLEKS                       R9 R9 K3 ["useCallback"]
       40 NEWCLOSURE                       R10 P0
       41 CAPTURE                          VAL R4
       42 CAPTURE                          VAL R3
       43 NEWTABLE                         R11 0 0
       45 CALL                             R9 2 1
       46 GETUPVAL                         R10 1
       47 GETTABLEKS                       R10 R10 K3 ["useCallback"]
       49 NEWCLOSURE                       R11 P1
       50 CAPTURE                          VAL R7
       51 CAPTURE                          VAL R4
       52 CAPTURE                          VAL R9
       53 NEWTABLE                         R12 0 1
       55 MOVE                             R13 R9
       56 SETLIST                          R12 R13 1 [1]
       58 CALL                             R10 2 1
       59 GETUPVAL                         R11 1
       60 GETTABLEKS                       R11 R11 K3 ["useCallback"]
       62 NEWCLOSURE                       R12 P2
       63 CAPTURE                          VAL R5
       64 CAPTURE                          VAL R7
       65 CAPTURE                          VAL R4
       66 CAPTURE                          VAL R6
       67 CAPTURE                          VAL R1
       68 CAPTURE                          VAL R8
       69 CAPTURE                          VAL R9
       70 CAPTURE                          VAL R10
       71 NEWTABLE                         R13 0 3
       73 MOVE                             R14 R1
       74 MOVE                             R15 R9
       75 MOVE                             R16 R10
       76 SETLIST                          R13 R14 3 [1]
       78 CALL                             R11 2 1
       79 GETUPVAL                         R12 1
       80 GETTABLEKS                       R12 R12 K3 ["useCallback"]
       82 NEWCLOSURE                       R13 P3
       83 CAPTURE                          VAL R5
       84 CAPTURE                          VAL R4
       85 CAPTURE                          VAL R7
       86 CAPTURE                          VAL R10
       87 NEWTABLE                         R14 0 1
       89 MOVE                             R15 R10
       90 SETLIST                          R14 R15 1 [1]
       92 CALL                             R12 2 1
       93 GETUPVAL                         R13 1
       94 GETTABLEKS                       R13 R13 K4 ["useEffect"]
       96 NEWCLOSURE                       R14 P4
       97 CAPTURE                          VAL R8
       98 CAPTURE                          VAL R4
       99 CAPTURE                          UPVAL U2
      100 NEWTABLE                         R15 0 0
      102 CALL                             R13 2 0
      103 GETUPVAL                         R13 1
      104 GETTABLEKS                       R13 R13 K5 ["useMemo"]
      106 NEWCLOSURE                       R14 P5
      107 CAPTURE                          VAL R2
      108 CAPTURE                          VAL R11
      109 CAPTURE                          VAL R12
      110 NEWTABLE                         R15 0 3
      112 MOVE                             R16 R2
      113 MOVE                             R17 R11
      114 MOVE                             R18 R12
      115 SETLIST                          R15 R16 3 [1]
      117 CALL                             R13 2 1
      118 GETUPVAL                         R14 1
      119 GETTABLEKS                       R14 R14 K6 ["createElement"]
      121 GETUPVAL                         R15 3
      122 GETTABLEKS                       R15 R15 K7 ["Provider"]
      124 DUPTABLE                         R16 K9 [{"value"}]
      125 SETTABLEKS                       R13 R16 K8 ["value"]
      127 GETTABLEKS                       R17 R0 K10 ["children"]
      129 CALL                             R14 3 -1
      130 RETURN                           R14 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Gen3d"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 GETTABLEKS                       R2 R0 K6 ["Packages"]
       11 GETTABLEKS                       R2 R2 K7 ["React"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K5 [require]
       16 GETTABLEKS                       R3 R0 K8 ["Src"]
       18 GETTABLEKS                       R3 R3 K9 ["Util"]
       20 GETTABLEKS                       R3 R3 K10 ["loadGeneratedModelAsync"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K13 [table.freeze]
       25 NEWTABLE                         R4 0 0
       27 CALL                             R3 1 1
       28 GETTABLEKS                       R4 R1 K14 ["createContext"]
       30 LOADNIL                          R5
       31 CALL                             R4 1 1
       32 DUPCLOSURE                       R5 K15 [PROTO_7]
       33 CAPTURE                          VAL R2
       34 CAPTURE                          VAL R1
       35 CAPTURE                          VAL R3
       36 CAPTURE                          VAL R4
       37 DUPTABLE                         R6 K18 [{"Context", "EditDataModelProvider"}]
       38 SETTABLEKS                       R4 R6 K16 ["Context"]
       40 SETTABLEKS                       R5 R6 K17 ["EditDataModelProvider"]
       42 RETURN                           R6 1
