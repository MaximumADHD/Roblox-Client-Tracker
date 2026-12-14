PROTO_0:
        0 GETIMPORT                        R0 K1 [game]
        2 LOADK                            R2 K2 ["BranchService"]
        3 NAMECALL                         R0 R0 K3 ["GetService"]
        5 CALL                             R0 2 -1
        6 RETURN                           R0 -1

PROTO_1:
        0 GETUPVAL                         R0 0
        1 GETTABLEKS                       R0 R0 K0 ["_getBranchService"]
        3 CALL                             R0 0 1
        4 GETUPVAL                         R2 1
        5 LOADB                            R3 0
        6 NAMECALL                         R0 R0 K1 ["GetBranchesAsync"]
        8 CALL                             R0 3 1
        9 GETTABLEKS                       R0 R0 K2 ["branches"]
       11 JUMPIF                           R0 ; [+2]
       12 NEWTABLE                         R0 0 0
       14 RETURN                           R0 1

PROTO_2:
        0 GETUPVAL                         R1 0
        1 JUMPIFNOT                        R1 ; [+2]
        2 LOADB                            R1 0
        3 RETURN                           R1 1
        4 GETUPVAL                         R2 1
        5 GETTABLE                         R1 R2 R0
        6 JUMPIFNOT                        R1 ; [+2]
        7 LOADB                            R1 1
        8 RETURN                           R1 1
        9 GETUPVAL                         R1 2
       10 JUMPIFNOT                        R1 ; [+7]
       11 GETUPVAL                         R1 2
       12 CALL                             R1 0 1
       13 JUMPIF                           R1 ; [+4]
       14 LOADK                            R1 K0 ["Cancelled"]
       15 SETUPVAL                         R1 0
       16 LOADB                            R1 0
       17 RETURN                           R1 1
       18 NEWCLOSURE                       R2 P0
       19 CAPTURE                          UPVAL U3
       20 CAPTURE                          VAL R0
       21 FASTPCALL                        pcall 1 ; [+2]
       22 GETIMPORT                        R1 K2 [pcall]
       24 CALL                             R1 1 2
       25 GETUPVAL                         R3 0
       26 JUMPIFNOT                        R3 ; [+2]
       27 LOADB                            R3 0
       28 RETURN                           R3 1
       29 JUMPIF                           R1 ; [+8]
       30 FASTCALL1                        TOSTRING R2 ; [+3]
       31 MOVE                             R4 R2
       32 GETIMPORT                        R3 K4 [tostring]
       34 CALL                             R3 1 1
       35 SETUPVAL                         R3 0
       36 LOADB                            R3 0
       37 RETURN                           R3 1
       38 MOVE                             R3 R2
       39 LOADNIL                          R4
       40 LOADNIL                          R5
       41 FORGPREP                         R3
       42 GETUPVAL                         R8 1
       43 GETTABLEKS                       R9 R7 K5 ["branchPlaceId"]
       45 SETTABLE                         R7 R8 R9
       46 FORGLOOP                         R3 2 ; [-5]
       48 LOADB                            R3 1
       49 RETURN                           R3 1

PROTO_3:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R2 1
        2 LENGTH                           R1 R2
        3 JUMPIFNOTLE                      R0 R1 ; [+13]
        5 GETUPVAL                         R1 1
        6 GETUPVAL                         R2 0
        7 GETTABLE                         R0 R1 R2
        8 GETUPVAL                         R1 0
        9 ADDK                             R1 R1 K0 [1]
       10 SETUPVAL                         R1 0
       11 GETUPVAL                         R1 2
       12 MOVE                             R2 R0
       13 CALL                             R1 1 1
       14 JUMPIF                           R1 ; [+1]
       15 RETURN                           R0 0
       16 JUMPBACK                         ; [-17]
       17 RETURN                           R0 0

PROTO_4:
        0 GETUPVAL                         R1 0
        1 FASTPCALL                        pcall 1 ; [+2]
        2 GETIMPORT                        R0 K1 [pcall]
        4 CALL                             R0 1 2
        5 JUMPIF                           R0 ; [+8]
        6 GETUPVAL                         R2 1
        7 JUMPIF                           R2 ; [+6]
        8 FASTCALL1                        TOSTRING R1 ; [+3]
        9 MOVE                             R3 R1
       10 GETIMPORT                        R2 K3 [tostring]
       12 CALL                             R2 1 1
       13 SETUPVAL                         R2 1
       14 GETUPVAL                         R2 2
       15 SUBK                             R2 R2 K4 [1]
       16 SETUPVAL                         R2 2
       17 GETUPVAL                         R2 2
       18 JUMPIFNOTEQKN                    R2 K5 [0] ; [+7]
       20 GETUPVAL                         R2 3
       21 JUMPIFNOT                        R2 ; [+4]
       22 GETIMPORT                        R2 K8 [task.spawn]
       24 GETUPVAL                         R3 4
       25 CALL                             R2 1 0
       26 RETURN                           R0 0

PROTO_5:
        0 NEWTABLE                         R3 0 0
        2 LOADNIL                          R4
        3 NEWCLOSURE                       R5 P0
        4 CAPTURE                          REF R4
        5 CAPTURE                          VAL R3
        6 CAPTURE                          VAL R2
        7 CAPTURE                          UPVAL U0
        8 MOVE                             R6 R5
        9 MOVE                             R7 R0
       10 CALL                             R6 1 1
       11 JUMPIF                           R6 ; [+4]
       12 LOADB                            R6 0
       13 MOVE                             R7 R4
       14 CLOSEUPVALS                      R4
       15 RETURN                           R6 2
       16 NEWTABLE                         R6 0 0
       18 NEWTABLE                         R7 1 0
       20 LOADB                            R8 1
       21 SETTABLE                         R8 R7 R0
       22 MOVE                             R8 R1
       23 LOADNIL                          R9
       24 LOADNIL                          R10
       25 FORGPREP                         R8
       26 GETTABLE                         R13 R7 R12
       27 JUMPIF                           R13 ; [+9]
       28 LOADB                            R13 1
       29 SETTABLE                         R13 R7 R12
       30 FASTCALL2                        TABLE_INSERT R6 R12 ; [+5]
       32 MOVE                             R14 R6
       33 MOVE                             R15 R12
       34 GETIMPORT                        R13 K2 [table.insert]
       36 CALL                             R13 2 0
       37 FORGLOOP                         R8 2 ; [-12]
       39 LOADN                            R8 1
       40 NEWCLOSURE                       R9 P1
       41 CAPTURE                          REF R8
       42 CAPTURE                          VAL R6
       43 CAPTURE                          VAL R5
       44 GETIMPORT                        R10 K5 [coroutine.running]
       46 CALL                             R10 0 1
       47 GETUPVAL                         R12 0
       48 GETTABLEKS                       R12 R12 K6 ["MAX_CONCURRENT_REQUESTS"]
       50 LENGTH                           R13 R6
       51 FASTCALL2                        MATH_MIN R12 R13 ; [+3]
       53 GETIMPORT                        R11 K9 [math.min]
       55 CALL                             R11 2 1
       56 MOVE                             R12 R11
       57 LOADB                            R13 0
       58 LOADN                            R16 1
       59 MOVE                             R14 R11
       60 LOADN                            R15 1
       61 FORNPREP                         R14
       62 GETIMPORT                        R17 K12 [task.spawn]
       64 NEWCLOSURE                       R18 P2
       65 CAPTURE                          VAL R9
       66 CAPTURE                          REF R4
       67 CAPTURE                          REF R12
       68 CAPTURE                          REF R13
       69 CAPTURE                          VAL R10
       70 CALL                             R17 1 0
       71 FORNLOOP                         R14
       72 LOADN                            R14 0
       73 JUMPIFNOTLT                      R14 R12 ; [+5]
       75 LOADB                            R13 1
       76 GETIMPORT                        R14 K14 [coroutine.yield]
       78 CALL                             R14 0 0
       79 JUMPIFNOT                        R4 ; [+4]
       80 LOADB                            R14 0
       81 MOVE                             R15 R4
       82 CLOSEUPVALS                      R4
       83 RETURN                           R14 2
       84 LOADB                            R14 1
       85 MOVE                             R15 R3
       86 CLOSEUPVALS                      R4
       87 RETURN                           R14 2

PROTO_6:
        0 NEWTABLE                         R2 0 0
        2 NEWTABLE                         R3 0 0
        4 MOVE                             R4 R0
        5 LOADNIL                          R5
        6 LOADNIL                          R6
        7 FORGPREP                         R4
        8 GETTABLE                         R9 R2 R8
        9 JUMPIF                           R9 ; [+9]
       10 LOADB                            R9 1
       11 SETTABLE                         R9 R2 R8
       12 FASTCALL2                        TABLE_INSERT R3 R8 ; [+5]
       14 MOVE                             R10 R3
       15 MOVE                             R11 R8
       16 GETIMPORT                        R9 K2 [table.insert]
       18 CALL                             R9 2 0
       19 FORGLOOP                         R4 2 ; [-12]
       21 NEWTABLE                         R4 0 0
       23 NEWTABLE                         R5 0 0
       25 MOVE                             R6 R3
       26 LOADNIL                          R7
       27 LOADNIL                          R8
       28 FORGPREP                         R6
       29 GETTABLE                         R11 R1 R10
       30 MOVE                             R12 R11
       31 JUMPIFNOT                        R12 ; [+2]
       32 GETTABLEKS                       R12 R11 K3 ["sourcePlaceId"]
       34 JUMPIFNOT                        R12 ; [+20]
       35 GETTABLE                         R13 R2 R12
       36 JUMPIFNOT                        R13 ; [+18]
       37 GETTABLE                         R13 R1 R12
       38 JUMPIF                           R13 ; [+16]
       39 GETTABLE                         R13 R4 R12
       40 JUMPIF                           R13 ; [+2]
       41 NEWTABLE                         R13 0 0
       43 DUPTABLE                         R16 K7 [{["id"], ["kind"] = "Branch"}]
       44 SETTABLEKS                       R10 R16 K4 ["id"]
       46 FASTCALL2                        TABLE_INSERT R13 R16 ; [+4]
       48 MOVE                             R15 R13
       49 GETIMPORT                        R14 K2 [table.insert]
       51 CALL                             R14 2 0
       52 SETTABLE                         R13 R4 R12
       53 LOADB                            R14 1
       54 SETTABLE                         R14 R5 R10
       55 FORGLOOP                         R6 2 ; [-27]
       57 NEWTABLE                         R6 0 0
       59 MOVE                             R7 R3
       60 LOADNIL                          R8
       61 LOADNIL                          R9
       62 FORGPREP                         R7
       63 GETTABLE                         R12 R5 R11
       64 JUMPIF                           R12 ; [+30]
       65 GETTABLE                         R12 R4 R11
       66 JUMPIFNOT                        R12 ; [+12]
       67 DUPTABLE                         R15 K10 [{["id"], ["kind"] = "Source", ["branches"]}]
       68 SETTABLEKS                       R11 R15 K4 ["id"]
       70 SETTABLEKS                       R12 R15 K9 ["branches"]
       72 FASTCALL2                        TABLE_INSERT R6 R15 ; [+4]
       74 MOVE                             R14 R6
       75 GETIMPORT                        R13 K2 [table.insert]
       77 CALL                             R13 2 0
       78 JUMP                             ; [+16]
       79 DUPTABLE                         R15 K11 [{"id", "kind"}]
       80 SETTABLEKS                       R11 R15 K4 ["id"]
       82 GETTABLE                         R17 R1 R11
       83 JUMPIFNOT                        R17 ; [+2]
       84 LOADK                            R16 K6 ["Branch"]
       85 JUMP                             ; [+1]
       86 LOADK                            R16 K12 ["Plain"]
       87 SETTABLEKS                       R16 R15 K5 ["kind"]
       89 FASTCALL2                        TABLE_INSERT R6 R15 ; [+4]
       91 MOVE                             R14 R6
       92 GETIMPORT                        R13 K2 [table.insert]
       94 CALL                             R13 2 0
       95 FORGLOOP                         R7 2 ; [-33]
       97 RETURN                           R6 1

MAIN:
        0 PREPVARARGS                      0
        1 NEWTABLE                         R0 4 0
        3 LOADN                            R1 4
        4 SETTABLEKS                       R1 R0 K0 ["MAX_CONCURRENT_REQUESTS"]
        6 DUPCLOSURE                       R1 K1 [PROTO_0]
        7 SETTABLEKS                       R1 R0 K2 ["_getBranchService"]
        9 DUPCLOSURE                       R1 K3 [PROTO_5]
       10 CAPTURE                          VAL R0
       11 SETTABLEKS                       R1 R0 K4 ["fetchBranchesForPlacesAsync"]
       13 DUPCLOSURE                       R1 K5 [PROTO_6]
       14 SETTABLEKS                       R1 R0 K6 ["buildPlaceTree"]
       16 RETURN                           R0 1
