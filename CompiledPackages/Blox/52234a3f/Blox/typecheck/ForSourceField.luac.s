PROTO_0:
        0 GETUPVAL                         R1 0
        1 MOVE                             R2 R0
        2 GETUPVAL                         R3 1
        3 LOADK                            R4 K0 ["entries"]
        4 CALL                             R1 3 -1
        5 RETURN                           R1 -1

PROTO_1:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R3 1
        2 MOVE                             R4 R0
        3 GETUPVAL                         R5 2
        4 CALL                             R3 2 -1
        5 FASTCALL                         TOSTRING ; [+2]
        6 GETIMPORT                        R2 K1 [tostring]
        8 CALL                             R2 -1 1
        9 SETTABLEKS                       R2 R1 K2 ["Text"]
       11 RETURN                           R0 0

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
        0 GETIMPORT                        R5 K2 [Instance.new]
        2 LOADK                            R6 K3 ["TextLabel"]
        3 CALL                             R5 1 1
        4 SETTABLEKS                       R3 R5 K4 ["LayoutOrder"]
        6 GETUPVAL                         R6 0
        7 GETUPVAL                         R7 1
        8 MOVE                             R8 R4
        9 NEWCLOSURE                       R9 P0
       10 CAPTURE                          VAL R5
       11 CAPTURE                          UPVAL U2
       12 CAPTURE                          VAL R1
       13 MOVE                             R10 R1
       14 CALL                             R6 4 0
       15 SETTABLEKS                       R2 R5 K5 ["Parent"]
       17 NEWCLOSURE                       R6 P1
       18 CAPTURE                          VAL R4
       19 NEWTABLE                         R7 0 1
       21 MOVE                             R8 R5
       22 SETLIST                          R7 R8 1 [1]
       24 LOADNIL                          R8
       25 RETURN                           R6 3

PROTO_4:
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Destroy"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_5:
        0 GETTABLEKS                       R6 R0 K0 ["status"]
        2 GETIMPORT                        R7 K3 [Instance.new]
        4 LOADK                            R8 K4 ["Frame"]
        5 CALL                             R7 1 1
        6 SETTABLEKS                       R2 R7 K5 ["LayoutOrder"]
        8 GETUPVAL                         R8 0
        9 DUPTABLE                         R9 K11 [{["items"], ["each"], ["parent"], ["childOrder"] = 1}]
       10 GETUPVAL                         R11 1
       11 GETTABLEKS                       R11 R11 K12 ["Debug"]
       13 GETTABLEKS                       R11 R11 K13 ["STATIC_READS"]
       15 JUMPIFNOT                        R11 ; [+11]
       16 GETUPVAL                         R11 2
       17 MOVE                             R12 R6
       18 LOADK                            R13 K14 ["entries"]
       19 CALL                             R11 2 1
       20 JUMPIFNOT                        R11 ; [+6]
       21 GETUPVAL                         R10 3
       22 LOADB                            R11 0
       23 MOVE                             R12 R6
       24 LOADK                            R13 K14 ["entries"]
       25 CALL                             R10 3 1
       26 JUMP                             ; [+3]
       27 NEWCLOSURE                       R10 P0
       28 CAPTURE                          UPVAL U3
       29 CAPTURE                          VAL R6
       30 SETTABLEKS                       R10 R9 K6 ["items"]
       32 NEWCLOSURE                       R10 P1
       33 CAPTURE                          UPVAL U4
       34 CAPTURE                          VAL R3
       35 CAPTURE                          UPVAL U3
       36 SETTABLEKS                       R10 R9 K7 ["each"]
       38 SETTABLEKS                       R7 R9 K8 ["parent"]
       40 MOVE                             R10 R3
       41 MOVE                             R11 R4
       42 MOVE                             R12 R5
       43 CALL                             R8 4 0
       44 SETTABLEKS                       R1 R7 K15 ["Parent"]
       46 NEWCLOSURE                       R10 P2
       47 CAPTURE                          VAL R7
       48 FASTCALL2                        TABLE_INSERT R4 R10 ; [+4]
       50 MOVE                             R9 R4
       51 GETIMPORT                        R8 K18 [table.insert]
       53 CALL                             R8 2 0
       54 RETURN                           R0 0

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
       15 GETTABLEKS                       R4 R2 K8 ["scopedReadEffect"]
       17 GETTABLEKS                       R5 R2 K9 ["runFor"]
       19 GETTABLEKS                       R6 R1 K10 ["use"]
       21 GETTABLEKS                       R7 R1 K11 ["isStaticRead"]
       23 MOVE                             R8 R3
       24 DUPCLOSURE                       R9 K12 [PROTO_5]
       25 CAPTURE                          VAL R5
       26 CAPTURE                          VAL R1
       27 CAPTURE                          VAL R7
       28 CAPTURE                          VAL R6
       29 CAPTURE                          VAL R4
       30 DUPTABLE                         R10 K15 [{["tier"] = 1}]
       31 CALL                             R8 2 1
       32 RETURN                           R8 1
