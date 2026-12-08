PROTO_0:
        0 NEWTABLE                         R0 0 0
        2 GETUPVAL                         R1 0
        3 GETTABLEKS                       R1 R1 K0 ["Parent"]
        5 GETUPVAL                         R2 1
        6 LOADNIL                          R3
        7 LOADNIL                          R4
        8 FORGPREP                         R2
        9 FASTCALL1                        TYPEOF R6 ; [+3]
       10 MOVE                             R8 R6
       11 GETIMPORT                        R7 K2 [typeof]
       13 CALL                             R7 1 1
       14 JUMPIFNOTEQKS                    R7 K3 ["Instance"] ; [+14]
       16 LOADK                            R9 K4 ["StyleSheet"]
       17 NAMECALL                         R7 R6 K5 ["IsA"]
       19 CALL                             R7 2 1
       20 JUMPIFNOT                        R7 ; [+8]
       21 FASTCALL2                        TABLE_INSERT R0 R6 ; [+5]
       23 MOVE                             R8 R0
       24 MOVE                             R9 R6
       25 GETIMPORT                        R7 K8 [table.insert]
       27 CALL                             R7 2 0
       28 JUMP                             ; [+26]
       29 FASTCALL1                        TYPE R6 ; [+3]
       30 MOVE                             R8 R6
       31 GETIMPORT                        R7 K10 [type]
       33 CALL                             R7 1 1
       34 JUMPIFNOTEQKS                    R7 K11 ["string"] ; [+20]
       36 JUMPIFNOT                        R1 ; [+18]
       37 MOVE                             R9 R6
       38 LOADB                            R10 1
       39 NAMECALL                         R7 R1 K12 ["FindFirstChild"]
       41 CALL                             R7 3 1
       42 JUMPIFNOT                        R7 ; [+12]
       43 LOADK                            R10 K4 ["StyleSheet"]
       44 NAMECALL                         R8 R7 K5 ["IsA"]
       46 CALL                             R8 2 1
       47 JUMPIFNOT                        R8 ; [+7]
       48 FASTCALL2                        TABLE_INSERT R0 R7 ; [+5]
       50 MOVE                             R9 R0
       51 MOVE                             R10 R7
       52 GETIMPORT                        R8 K8 [table.insert]
       54 CALL                             R8 2 0
       55 FORGLOOP                         R2 2 ; [-47]
       57 LENGTH                           R2 R0
       58 LOADN                            R3 0
       59 JUMPIFNOTLT                      R3 R2 ; [+10]
       61 GETUPVAL                         R3 0
       62 GETTABLEKS                       R3 R3 K13 ["SetDerives"]
       64 GETUPVAL                         R4 0
       65 MOVE                             R5 R0
       66 FASTPCALL                        pcall 3 ; [+2]
       67 GETIMPORT                        R2 K15 [pcall]
       69 CALL                             R2 3 0
       70 JUMPIFNOT                        R1 ; [+15]
       71 NAMECALL                         R2 R1 K16 ["GetDescendants"]
       73 CALL                             R2 1 3
       74 FORGPREP                         R2
       75 LOADK                            R9 K17 ["StyleLink"]
       76 NAMECALL                         R7 R6 K5 ["IsA"]
       78 CALL                             R7 2 1
       79 JUMPIFNOT                        R7 ; [+4]
       80 GETUPVAL                         R7 0
       81 SETTABLEKS                       R7 R6 K4 ["StyleSheet"]
       83 RETURN                           R0 0
       84 FORGLOOP                         R2 2 ; [-10]
       86 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 DUPTABLE                         R4 K1 [{"params"}]
        3 SETTABLEKS                       R1 R4 K0 ["params"]
        5 CALL                             R2 2 0
        6 GETTABLEKS                       R2 R1 K2 ["derives"]
        8 JUMPIFNOT                        R2 ; [+17]
        9 FASTCALL1                        TYPE R2 ; [+3]
       10 MOVE                             R4 R2
       11 GETIMPORT                        R3 K4 [type]
       13 CALL                             R3 1 1
       14 JUMPIFNOTEQKS                    R3 K5 ["table"] ; [+11]
       16 LENGTH                           R3 R2
       17 LOADN                            R4 0
       18 JUMPIFNOTLT                      R4 R3 ; [+7]
       20 GETIMPORT                        R3 K8 [task.defer]
       22 NEWCLOSURE                       R4 P0
       23 CAPTURE                          VAL R0
       24 CAPTURE                          VAL R2
       25 CALL                             R3 1 0
       26 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [require]
        3 GETIMPORT                        R1 K3 [script]
        5 GETTABLEKS                       R1 R1 K4 ["Parent"]
        7 GETTABLEKS                       R1 R1 K5 ["populateStyles"]
        9 CALL                             R0 1 1
       10 DUPCLOSURE                       R1 K6 [PROTO_1]
       11 CAPTURE                          VAL R0
       12 RETURN                           R1 1
