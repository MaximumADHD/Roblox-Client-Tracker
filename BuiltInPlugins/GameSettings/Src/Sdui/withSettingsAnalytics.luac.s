PROTO_0:
        0 PREPVARARGS                      0
        1 GETUPVAL                         R1 0
        2 GETTABLEKS                       R1 R1 K0 ["onPageLoadAttempt"]
        4 GETUPVAL                         R2 1
        5 FASTPCALL                        pcall 2 ; [+2]
        6 GETIMPORT                        R0 K2 [pcall]
        8 CALL                             R0 2 0
        9 GETIMPORT                        R0 K5 [os.clock]
       11 CALL                             R0 0 1
       12 GETUPVAL                         R2 2
       13 GETTABLEKS                       R2 R2 K6 ["fetch"]
       15 GETVARARGS                       R3 -1
       16 FASTPCALL                        pcall 1 ; [+2]
       17 GETIMPORT                        R1 K2 [pcall]
       19 CALL                             R1 -1 2
       20 JUMPIFNOT                        R1 ; [+4]
       21 GETUPVAL                         R4 0
       22 GETTABLEKS                       R4 R4 K7 ["onPageLoadSuccess"]
       24 JUMP                             ; [+3]
       25 GETUPVAL                         R4 0
       26 GETTABLEKS                       R4 R4 K8 ["onPageLoadError"]
       28 GETUPVAL                         R5 1
       29 GETIMPORT                        R7 K5 [os.clock]
       31 CALL                             R7 0 1
       32 SUB                              R6 R7 R0
       33 FASTPCALL                        pcall 3 ; [+2]
       34 GETIMPORT                        R3 K2 [pcall]
       36 CALL                             R3 3 0
       37 JUMPIF                           R1 ; [+5]
       38 GETIMPORT                        R3 K10 [error]
       40 MOVE                             R4 R2
       41 LOADN                            R5 0
       42 CALL                             R3 2 0
       43 RETURN                           R2 1

PROTO_1:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["onSaveAttempt"]
        3 FASTPCALL                        pcall 1 ; [+2]
        4 GETIMPORT                        R1 K2 [pcall]
        6 CALL                             R1 1 0
        7 GETIMPORT                        R1 K5 [os.clock]
        9 CALL                             R1 0 1
       10 GETUPVAL                         R2 1
       11 LOADNIL                          R3
       12 LOADNIL                          R4
       13 FORGPREP                         R2
       14 GETTABLEKS                       R8 R0 K6 ["diff"]
       16 JUMPIF                           R8 ; [+2]
       17 NEWTABLE                         R8 0 0
       19 GETTABLE                         R7 R8 R5
       20 JUMPIFEQKNIL                     R7 ; [+19]
       22 MOVE                             R8 R6
       23 LOADNIL                          R9
       24 LOADNIL                          R10
       25 FORGPREP                         R8
       26 GETTABLE                         R13 R7 R11
       27 JUMPIFEQKNIL                     R13 ; [+10]
       29 GETUPVAL                         R14 0
       30 GETTABLEKS                       R14 R14 K7 ["onSettingSaved"]
       32 MOVE                             R15 R12
       33 GETTABLE                         R16 R7 R11
       34 FASTPCALL                        pcall 3 ; [+2]
       35 GETIMPORT                        R13 K2 [pcall]
       37 CALL                             R13 3 0
       38 FORGLOOP                         R8 2 ; [-13]
       40 FORGLOOP                         R2 2 ; [-27]
       42 GETUPVAL                         R3 2
       43 GETTABLEKS                       R3 R3 K8 ["save"]
       45 MOVE                             R4 R0
       46 FASTPCALL                        pcall 2 ; [+2]
       47 GETIMPORT                        R2 K2 [pcall]
       49 CALL                             R2 2 2
       50 MOVE                             R4 R2
       51 JUMPIFNOT                        R4 ; [+15]
       52 LOADB                            R4 0
       53 GETTABLEKS                       R5 R3 K9 ["status"]
       55 JUMPIFNOTEQKN                    R5 K10 [200] ; [+11]
       57 GETTABLEKS                       R6 R3 K11 ["writeErrors"]
       59 JUMPIF                           R6 ; [+2]
       60 NEWTABLE                         R6 0 0
       62 LENGTH                           R5 R6
       63 JUMPIFEQKN                       R5 K12 [0] ; [+2]
       65 LOADB                            R4 0 +1
       66 LOADB                            R4 1
       67 JUMPIFNOT                        R4 ; [+4]
       68 GETUPVAL                         R6 0
       69 GETTABLEKS                       R6 R6 K13 ["onSaveSuccess"]
       71 JUMP                             ; [+3]
       72 GETUPVAL                         R6 0
       73 GETTABLEKS                       R6 R6 K14 ["onSaveError"]
       75 GETIMPORT                        R8 K5 [os.clock]
       77 CALL                             R8 0 1
       78 SUB                              R7 R8 R1
       79 FASTPCALL                        pcall 2 ; [+2]
       80 GETIMPORT                        R5 K2 [pcall]
       82 CALL                             R5 2 0
       83 JUMPIF                           R4 ; [+8]
       84 GETUPVAL                         R6 0
       85 GETTABLEKS                       R6 R6 K15 ["onPageSaveError"]
       87 GETUPVAL                         R7 3
       88 FASTPCALL                        pcall 2 ; [+2]
       89 GETIMPORT                        R5 K2 [pcall]
       91 CALL                             R5 2 0
       92 JUMPIF                           R2 ; [+5]
       93 GETIMPORT                        R5 K17 [error]
       95 MOVE                             R6 R3
       96 LOADN                            R7 0
       97 CALL                             R5 2 0
       98 RETURN                           R3 1

PROTO_2:
        0 MOVE                             R4 R3
        1 JUMPIF                           R4 ; [+2]
        2 NEWTABLE                         R4 0 0
        4 DUPTABLE                         R5 K2 [{"fetch", "save"}]
        5 NEWCLOSURE                       R6 P0
        6 CAPTURE                          VAL R1
        7 CAPTURE                          VAL R2
        8 CAPTURE                          VAL R0
        9 SETTABLEKS                       R6 R5 K0 ["fetch"]
       11 NEWCLOSURE                       R6 P1
       12 CAPTURE                          VAL R1
       13 CAPTURE                          VAL R4
       14 CAPTURE                          VAL R0
       15 CAPTURE                          VAL R2
       16 SETTABLEKS                       R6 R5 K1 ["save"]
       18 RETURN                           R5 1

MAIN:
        0 PREPVARARGS                      0
        1 DUPCLOSURE                       R0 K0 [PROTO_2]
        2 RETURN                           R0 1
