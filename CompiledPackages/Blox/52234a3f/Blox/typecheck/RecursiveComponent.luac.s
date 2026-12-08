PROTO_0:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 GETUPVAL                         R4 1
        3 GETTABLEKS                       R4 R4 K0 ["depth"]
        5 CALL                             R2 2 1
        6 LOADN                            R3 0
        7 JUMPIFLT                         R3 R2 ; [+2]
        9 LOADB                            R1 0 +1
       10 LOADB                            R1 1
       11 RETURN                           R1 1

PROTO_1:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 GETUPVAL                         R4 1
        3 GETTABLEKS                       R4 R4 K1 ["depth"]
        5 CALL                             R2 2 1
        6 SUBK                             R1 R2 K0 [1]
        7 RETURN                           R1 1

PROTO_2:
        0 GETUPVAL                         R0 0
        1 LOADNIL                          R1
        2 LOADNIL                          R2
        3 FORGPREP                         R0
        4 MOVE                             R5 R4
        5 CALL                             R5 0 0
        6 FORGLOOP                         R0 2 ; [-3]
        8 RETURN                           R0 0

PROTO_3:
        0 NEWTABLE                         R2 0 0
        2 GETUPVAL                         R3 0
        3 GETUPVAL                         R4 1
        4 DUPTABLE                         R5 K1 [{"depth"}]
        5 GETUPVAL                         R6 2
        6 NEWCLOSURE                       R7 P0
        7 CAPTURE                          UPVAL U3
        8 CAPTURE                          UPVAL U4
        9 CALL                             R6 1 1
       10 SETTABLEKS                       R6 R5 K0 ["depth"]
       12 MOVE                             R6 R0
       13 MOVE                             R7 R1
       14 GETUPVAL                         R8 5
       15 MOVE                             R9 R2
       16 GETUPVAL                         R10 6
       17 LOADB                            R11 0
       18 CALL                             R3 8 0
       19 NEWCLOSURE                       R3 P1
       20 CAPTURE                          VAL R2
       21 LOADNIL                          R4
       22 RETURN                           R3 2

PROTO_4:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Destroy"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_5:
        0 GETIMPORT                        R6 K2 [Instance.new]
        2 LOADK                            R7 K3 ["Frame"]
        3 CALL                             R6 1 1
        4 SETTABLEKS                       R2 R6 K4 ["LayoutOrder"]
        6 GETUPVAL                         R7 0
        7 DUPTABLE                         R8 K10 [{["when"], ["thenFn"], ["parent"], ["childOrder"] = 1}]
        8 GETUPVAL                         R9 1
        9 NEWCLOSURE                       R10 P0
       10 CAPTURE                          UPVAL U2
       11 CAPTURE                          VAL R0
       12 CALL                             R9 1 1
       13 SETTABLEKS                       R9 R8 K5 ["when"]
       15 NEWCLOSURE                       R9 P1
       16 CAPTURE                          UPVAL U3
       17 CAPTURE                          UPVAL U4
       18 CAPTURE                          UPVAL U1
       19 CAPTURE                          UPVAL U2
       20 CAPTURE                          VAL R0
       21 CAPTURE                          VAL R3
       22 CAPTURE                          VAL R5
       23 SETTABLEKS                       R9 R8 K6 ["thenFn"]
       25 SETTABLEKS                       R6 R8 K7 ["parent"]
       27 MOVE                             R9 R3
       28 MOVE                             R10 R4
       29 MOVE                             R11 R5
       30 CALL                             R7 4 0
       31 SETTABLEKS                       R1 R6 K11 ["Parent"]
       33 NEWCLOSURE                       R9 P2
       34 CAPTURE                          VAL R6
       35 FASTCALL2                        TABLE_INSERT R4 R9 ; [+4]
       37 MOVE                             R8 R4
       38 GETIMPORT                        R7 K14 [table.insert]
       40 CALL                             R7 2 0
       41 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 LOADK                            R2 K2 ["Blox"]
        4 NAMECALL                         R0 R0 K3 ["FindFirstAncestor"]
        6 CALL                             R0 2 1
        7 GETIMPORT                        R1 K5 [require]
        9 MOVE                             R2 R0
       10 CALL                             R1 1 1
       11 GETTABLEKS                       R2 R1 K6 ["runtime"]
       13 GETTABLEKS                       R3 R2 K7 ["component"]
       15 GETTABLEKS                       R4 R2 K8 ["mountComponent"]
       17 GETTABLEKS                       R5 R2 K9 ["runIf"]
       19 GETTABLEKS                       R6 R1 K10 ["use"]
       21 GETTABLEKS                       R7 R1 K11 ["memo"]
       23 LOADNIL                          R8
       24 MOVE                             R9 R3
       25 NEWCLOSURE                       R10 P0
       26 CAPTURE                          VAL R5
       27 CAPTURE                          VAL R7
       28 CAPTURE                          VAL R6
       29 CAPTURE                          VAL R4
       30 CAPTURE                          REF R8
       31 DUPTABLE                         R11 K14 [{["tier"] = 1}]
       32 CALL                             R9 2 1
       33 MOVE                             R8 R9
       34 CLOSEUPVALS                      R8
       35 RETURN                           R8 1
