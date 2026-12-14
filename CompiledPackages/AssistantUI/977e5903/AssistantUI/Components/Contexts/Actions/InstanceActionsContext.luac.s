PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 GETTABLE                         R0 R1 R2
        3 JUMPIF                           R0 ; [+1]
        4 RETURN                           R0 0
        5 GETIMPORT                        R1 K2 [table.find]
        7 MOVE                             R2 R0
        8 GETUPVAL                         R3 2
        9 CALL                             R1 2 1
       10 JUMPIFNOT                        R1 ; [+8]
       11 LENGTH                           R3 R0
       12 GETTABLE                         R2 R0 R3
       13 SETTABLE                         R2 R0 R1
       14 GETIMPORT                        R2 K4 [table.remove]
       16 MOVE                             R3 R0
       17 LENGTH                           R4 R0
       18 CALL                             R2 2 0
       19 LENGTH                           R2 R0
       20 JUMPIFNOTEQKN                    R2 K5 [0] ; [+5]
       22 GETUPVAL                         R2 0
       23 GETUPVAL                         R3 1
       24 LOADNIL                          R4
       25 SETTABLE                         R4 R2 R3
       26 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R3 0
        1 GETTABLE                         R2 R3 R0
        2 JUMPIF                           R2 ; [+4]
        3 GETUPVAL                         R2 0
        4 NEWTABLE                         R3 0 0
        6 SETTABLE                         R3 R2 R0
        7 GETUPVAL                         R4 0
        8 GETTABLE                         R3 R4 R0
        9 FASTCALL2                        TABLE_INSERT R3 R1 ; [+4]
       11 MOVE                             R4 R1
       12 GETIMPORT                        R2 K2 [table.insert]
       14 CALL                             R2 2 0
       15 NEWCLOSURE                       R2 P0
       16 CAPTURE                          UPVAL U0
       17 CAPTURE                          VAL R0
       18 CAPTURE                          VAL R1
       19 RETURN                           R2 1

PROTO_2:
        0 GETTABLEKS                       R1 R0 K0 ["tag"]
        2 GETTABLEKS                       R2 R0 K1 ["info"]
        4 GETUPVAL                         R4 0
        5 GETTABLE                         R3 R4 R1
        6 JUMPIF                           R3 ; [+1]
        7 RETURN                           R0 0
        8 MOVE                             R4 R3
        9 LOADNIL                          R5
       10 LOADNIL                          R6
       11 FORGPREP                         R4
       12 GETIMPORT                        R9 K4 [task.spawn]
       14 MOVE                             R10 R8
       15 MOVE                             R11 R2
       16 CALL                             R9 2 0
       17 FORGLOOP                         R4 2 ; [-6]
       19 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 CALL                             R1 1 0
        3 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 0
        2 GETUPVAL                         R0 1
        3 GETTABLEKS                       R0 R0 K0 ["unobserveTag"]
        5 DUPTABLE                         R1 K3 [{"tag", "options"}]
        6 GETUPVAL                         R2 2
        7 SETTABLEKS                       R2 R1 K1 ["tag"]
        9 GETUPVAL                         R2 3
       10 SETTABLEKS                       R2 R1 K2 ["options"]
       12 CALL                             R0 1 0
       13 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+2]
        2 GETUPVAL                         R0 1
        3 JUMPIF                           R0 ; [+1]
        4 RETURN                           R0 0
        5 GETUPVAL                         R0 2
        6 JUMPIF                           R0 ; [+7]
        7 GETUPVAL                         R0 3
        8 JUMPIF                           R0 ; [+5]
        9 GETUPVAL                         R0 4
       10 JUMPIF                           R0 ; [+3]
       11 GETUPVAL                         R0 5
       12 JUMPIF                           R0 ; [+1]
       13 RETURN                           R0 0
       14 GETUPVAL                         R1 1
       15 NEWCLOSURE                       R2 P0
       16 CAPTURE                          UPVAL U6
       17 GETUPVAL                         R4 7
       18 GETTABLE                         R3 R4 R1
       19 JUMPIF                           R3 ; [+4]
       20 GETUPVAL                         R3 7
       21 NEWTABLE                         R4 0 0
       23 SETTABLE                         R4 R3 R1
       24 GETUPVAL                         R5 7
       25 GETTABLE                         R4 R5 R1
       26 FASTCALL2                        TABLE_INSERT R4 R2 ; [+4]
       28 MOVE                             R5 R2
       29 GETIMPORT                        R3 K2 [table.insert]
       31 CALL                             R3 2 0
       32 NEWCLOSURE                       R0 P1
       33 CAPTURE                          UPVAL U7
       34 CAPTURE                          VAL R1
       35 CAPTURE                          VAL R2
       36 DUPTABLE                         R1 K7 [{"includeCount", "includeName", "includeClassName", "includeUniqueId"}]
       37 GETUPVAL                         R2 2
       38 SETTABLEKS                       R2 R1 K3 ["includeCount"]
       40 GETUPVAL                         R2 3
       41 SETTABLEKS                       R2 R1 K4 ["includeName"]
       43 GETUPVAL                         R2 4
       44 SETTABLEKS                       R2 R1 K5 ["includeClassName"]
       46 GETUPVAL                         R2 5
       47 SETTABLEKS                       R2 R1 K6 ["includeUniqueId"]
       49 GETUPVAL                         R2 0
       50 GETTABLEKS                       R2 R2 K8 ["observeTag"]
       52 DUPTABLE                         R3 K11 [{"tag", "options"}]
       53 GETUPVAL                         R4 1
       54 SETTABLEKS                       R4 R3 K9 ["tag"]
       56 SETTABLEKS                       R1 R3 K10 ["options"]
       58 GETUPVAL                         R4 8
       59 CALL                             R2 2 0
       60 NEWCLOSURE                       R2 P2
       61 CAPTURE                          VAL R0
       62 CAPTURE                          UPVAL U0
       63 CAPTURE                          UPVAL U1
       64 CAPTURE                          VAL R1
       65 RETURN                           R2 1

PROTO_6:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["useContext"]
        3 GETUPVAL                         R4 1
        4 CALL                             R3 1 1
        5 GETUPVAL                         R4 0
        6 GETTABLEKS                       R4 R4 K1 ["useState"]
        8 LOADNIL                          R5
        9 CALL                             R4 1 2
       10 GETTABLEKS                       R6 R1 K2 ["includeCount"]
       12 GETTABLEKS                       R7 R1 K3 ["includeName"]
       14 GETTABLEKS                       R8 R1 K4 ["includeClassName"]
       16 GETTABLEKS                       R9 R1 K5 ["includeUniqueId"]
       18 JUMPIFNOT                        R2 ; [+6]
       19 GETUPVAL                         R10 2
       20 GETTABLEKS                       R10 R10 K6 ["forTarget"]
       22 MOVE                             R11 R2
       23 CALL                             R10 1 1
       24 JUMP                             ; [+1]
       25 LOADNIL                          R10
       26 GETUPVAL                         R11 0
       27 GETTABLEKS                       R11 R11 K7 ["useEffect"]
       29 NEWCLOSURE                       R12 P0
       30 CAPTURE                          VAL R3
       31 CAPTURE                          VAL R0
       32 CAPTURE                          VAL R6
       33 CAPTURE                          VAL R7
       34 CAPTURE                          VAL R8
       35 CAPTURE                          VAL R9
       36 CAPTURE                          VAL R5
       37 CAPTURE                          UPVAL U3
       38 CAPTURE                          VAL R10
       39 NEWTABLE                         R13 0 7
       41 MOVE                             R14 R3
       42 MOVE                             R15 R0
       43 MOVE                             R16 R6
       44 MOVE                             R17 R7
       45 MOVE                             R18 R8
       46 MOVE                             R19 R9
       47 MOVE                             R20 R10
       48 SETLIST                          R13 R14 7 [1]
       50 CALL                             R11 2 0
       51 RETURN                           R4 1

PROTO_7:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["new"]
        3 GETUPVAL                         R1 1
        4 CALL                             R0 1 -1
        5 RETURN                           R0 -1

PROTO_8:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R4 R1 K0 ["tag"]
        3 GETTABLE                         R2 R3 R4
        4 JUMPIFNOT                        R2 ; [+6]
        5 GETUPVAL                         R2 1
        6 GETTABLEKS                       R2 R2 K1 ["current"]
        8 GETTABLEKS                       R3 R1 K0 ["tag"]
       10 SETTABLE                         R0 R2 R3
       11 GETUPVAL                         R2 2
       12 MOVE                             R3 R1
       13 CALL                             R2 1 0
       14 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Destroy"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_10:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["new"]
        3 CALL                             R0 0 1
        4 GETUPVAL                         R3 1
        5 GETTABLEKS                       R3 R3 K1 ["onTagChanged"]
        7 NEWCLOSURE                       R5 P0
        8 CAPTURE                          UPVAL U2
        9 CAPTURE                          UPVAL U3
       10 CAPTURE                          UPVAL U4
       11 NAMECALL                         R3 R3 K2 ["Connect"]
       13 CALL                             R3 2 -1
       14 NAMECALL                         R1 R0 K3 ["Add"]
       16 CALL                             R1 -1 0
       17 NEWCLOSURE                       R1 P1
       18 CAPTURE                          VAL R0
       19 RETURN                           R1 1

PROTO_11:
        0 JUMPIFNOT                        R1 ; [+6]
        1 GETUPVAL                         R2 0
        2 GETTABLEKS                       R2 R2 K0 ["current"]
        4 GETTABLEKS                       R3 R0 K1 ["tag"]
        6 SETTABLE                         R1 R2 R3
        7 GETUPVAL                         R3 0
        8 GETTABLEKS                       R3 R3 K0 ["current"]
       10 GETTABLEKS                       R4 R0 K1 ["tag"]
       12 GETTABLE                         R2 R3 R4
       13 JUMPIF                           R2 ; [+3]
       14 GETUPVAL                         R2 1
       15 GETTABLEKS                       R2 R2 K2 ["FOCUSED"]
       17 GETUPVAL                         R3 2
       18 GETTABLEKS                       R3 R3 K3 ["observeTag"]
       20 MOVE                             R5 R2
       21 MOVE                             R6 R0
       22 NAMECALL                         R3 R3 K4 ["Fire"]
       24 CALL                             R3 3 0
       25 RETURN                           R0 0

PROTO_12:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["current"]
        3 GETTABLEKS                       R3 R0 K1 ["tag"]
        5 GETTABLE                         R1 R2 R3
        6 JUMPIF                           R1 ; [+3]
        7 GETUPVAL                         R1 1
        8 GETTABLEKS                       R1 R1 K2 ["FOCUSED"]
       10 GETUPVAL                         R2 2
       11 GETTABLEKS                       R2 R2 K3 ["unobserveTag"]
       13 MOVE                             R4 R1
       14 MOVE                             R5 R0
       15 NAMECALL                         R2 R2 K4 ["Fire"]
       17 CALL                             R2 3 0
       18 GETUPVAL                         R3 3
       19 GETTABLEKS                       R4 R0 K1 ["tag"]
       21 GETTABLE                         R2 R3 R4
       22 JUMPIF                           R2 ; [+7]
       23 GETUPVAL                         R2 0
       24 GETTABLEKS                       R2 R2 K0 ["current"]
       26 GETTABLEKS                       R3 R0 K1 ["tag"]
       28 LOADNIL                          R4
       29 SETTABLE                         R4 R2 R3
       30 RETURN                           R0 0

PROTO_13:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["current"]
        3 GETTABLEKS                       R3 R0 K1 ["tag"]
        5 GETTABLE                         R1 R2 R3
        6 JUMPIF                           R1 ; [+3]
        7 GETUPVAL                         R1 1
        8 GETTABLEKS                       R1 R1 K2 ["FOCUSED"]
       10 GETUPVAL                         R2 2
       11 GETTABLEKS                       R2 R2 K3 ["selectTaggedInstances"]
       13 MOVE                             R4 R1
       14 MOVE                             R5 R0
       15 NAMECALL                         R2 R2 K4 ["Fire"]
       17 CALL                             R2 3 0
       18 RETURN                           R0 0

PROTO_14:
        0 DUPTABLE                         R0 K3 [{"observeTag", "unobserveTag", "selectTaggedInstances"}]
        1 NEWCLOSURE                       R1 P0
        2 CAPTURE                          UPVAL U0
        3 CAPTURE                          UPVAL U1
        4 CAPTURE                          UPVAL U2
        5 SETTABLEKS                       R1 R0 K0 ["observeTag"]
        7 NEWCLOSURE                       R1 P1
        8 CAPTURE                          UPVAL U0
        9 CAPTURE                          UPVAL U1
       10 CAPTURE                          UPVAL U2
       11 CAPTURE                          UPVAL U3
       12 SETTABLEKS                       R1 R0 K1 ["unobserveTag"]
       14 NEWCLOSURE                       R1 P2
       15 CAPTURE                          UPVAL U0
       16 CAPTURE                          UPVAL U1
       17 CAPTURE                          UPVAL U2
       18 SETTABLEKS                       R1 R0 K2 ["selectTaggedInstances"]
       20 RETURN                           R0 1

PROTO_15:
        0 GETUPVAL                         R1 0
        1 CALL                             R1 0 1
        2 GETUPVAL                         R2 1
        3 GETTABLEKS                       R2 R2 K0 ["useMemo"]
        5 NEWCLOSURE                       R3 P0
        6 CAPTURE                          UPVAL U2
        7 CAPTURE                          VAL R1
        8 NEWTABLE                         R4 0 1
       10 MOVE                             R5 R1
       11 SETLIST                          R4 R5 1 [1]
       13 CALL                             R2 2 1
       14 GETUPVAL                         R3 1
       15 GETTABLEKS                       R3 R3 K1 ["useRef"]
       17 NEWTABLE                         R4 0 0
       19 CALL                             R3 1 1
       20 GETUPVAL                         R4 1
       21 GETTABLEKS                       R4 R4 K2 ["useLayoutEffect"]
       23 NEWCLOSURE                       R5 P1
       24 CAPTURE                          UPVAL U3
       25 CAPTURE                          VAL R2
       26 CAPTURE                          UPVAL U4
       27 CAPTURE                          VAL R3
       28 CAPTURE                          UPVAL U5
       29 NEWTABLE                         R6 0 1
       31 MOVE                             R7 R2
       32 SETLIST                          R6 R7 1 [1]
       34 CALL                             R4 2 0
       35 GETUPVAL                         R4 1
       36 GETTABLEKS                       R4 R4 K0 ["useMemo"]
       38 NEWCLOSURE                       R5 P2
       39 CAPTURE                          VAL R3
       40 CAPTURE                          UPVAL U6
       41 CAPTURE                          VAL R2
       42 CAPTURE                          UPVAL U4
       43 NEWTABLE                         R6 0 1
       45 MOVE                             R7 R2
       46 SETLIST                          R6 R7 1 [1]
       48 CALL                             R4 2 1
       49 GETUPVAL                         R5 7
       50 GETUPVAL                         R6 8
       51 GETTABLEKS                       R6 R6 K3 ["Provider"]
       53 DUPTABLE                         R7 K5 [{"value"}]
       54 SETTABLEKS                       R4 R7 K4 ["value"]
       56 GETTABLEKS                       R8 R0 K6 ["children"]
       58 CALL                             R5 3 -1
       59 RETURN                           R5 -1

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["AssistantUI"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETTABLEKS                       R1 R0 K4 ["Parent"]
        9 GETIMPORT                        R2 K6 [require]
       11 GETTABLEKS                       R3 R1 K7 ["Bin"]
       13 CALL                             R2 1 1
       14 GETIMPORT                        R3 K6 [require]
       16 GETTABLEKS                       R4 R1 K8 ["DMNetworking"]
       18 CALL                             R3 1 1
       19 GETIMPORT                        R4 K6 [require]
       21 GETTABLEKS                       R5 R1 K9 ["React"]
       23 CALL                             R4 1 1
       24 GETIMPORT                        R5 K6 [require]
       26 GETTABLEKS                       R6 R0 K10 ["Util"]
       28 GETTABLEKS                       R6 R6 K11 ["DataModelType"]
       30 CALL                             R5 1 1
       31 GETIMPORT                        R6 K6 [require]
       33 GETTABLEKS                       R7 R0 K12 ["Remotes"]
       35 GETTABLEKS                       R7 R7 K13 ["InstanceRemotes"]
       37 CALL                             R6 1 1
       38 GETIMPORT                        R7 K6 [require]
       40 GETTABLEKS                       R8 R0 K10 ["Util"]
       42 GETTABLEKS                       R8 R8 K14 ["NetworkingIdentity"]
       44 CALL                             R7 1 1
       45 GETIMPORT                        R8 K6 [require]
       47 GETTABLEKS                       R9 R0 K15 ["Hooks"]
       49 GETTABLEKS                       R9 R9 K16 ["useNetworking"]
       51 CALL                             R8 1 1
       52 GETTABLEKS                       R9 R4 K17 ["createElement"]
       54 GETTABLEKS                       R10 R4 K18 ["createContext"]
       56 LOADNIL                          R11
       57 CALL                             R10 1 1
       58 NEWTABLE                         R11 0 0
       60 DUPCLOSURE                       R12 K19 [PROTO_1]
       61 CAPTURE                          VAL R11
       62 DUPCLOSURE                       R13 K20 [PROTO_2]
       63 CAPTURE                          VAL R11
       64 DUPCLOSURE                       R14 K21 [PROTO_6]
       65 CAPTURE                          VAL R4
       66 CAPTURE                          VAL R10
       67 CAPTURE                          VAL R7
       68 CAPTURE                          VAL R11
       69 DUPCLOSURE                       R15 K22 [PROTO_15]
       70 CAPTURE                          VAL R8
       71 CAPTURE                          VAL R4
       72 CAPTURE                          VAL R6
       73 CAPTURE                          VAL R2
       74 CAPTURE                          VAL R11
       75 CAPTURE                          VAL R13
       76 CAPTURE                          VAL R3
       77 CAPTURE                          VAL R9
       78 CAPTURE                          VAL R10
       79 DUPTABLE                         R16 K27 [{"Context", "Provider", "useTag", "_tests"}]
       80 SETTABLEKS                       R10 R16 K23 ["Context"]
       82 SETTABLEKS                       R15 R16 K24 ["Provider"]
       84 SETTABLEKS                       R14 R16 K25 ["useTag"]
       86 DUPTABLE                         R17 K29 [{"dispatchTagChanged"}]
       87 SETTABLEKS                       R13 R17 K28 ["dispatchTagChanged"]
       89 SETTABLEKS                       R17 R16 K26 ["_tests"]
       91 RETURN                           R16 1
