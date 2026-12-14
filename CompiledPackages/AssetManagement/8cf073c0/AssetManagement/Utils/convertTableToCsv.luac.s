PROTO_0:
        0 NEWTABLE                         R1 0 0
        2 MOVE                             R2 R0
        3 LOADNIL                          R3
        4 LOADNIL                          R4
        5 FORGPREP                         R2
        6 FASTCALL1                        TOSTRING R6 ; [+3]
        7 MOVE                             R8 R6
        8 GETIMPORT                        R7 K1 [tostring]
       10 CALL                             R7 1 1
       11 FASTCALL2                        TABLE_INSERT R1 R7 ; [+5]
       13 MOVE                             R9 R1
       14 MOVE                             R10 R7
       15 GETIMPORT                        R8 K4 [table.insert]
       17 CALL                             R8 2 0
       18 FORGLOOP                         R2 2 ; [-13]
       20 RETURN                           R1 1

PROTO_1:
        0 JUMPIFEQKNIL                     R0 ; [+4]
        2 LENGTH                           R1 R0
        3 JUMPIFNOTEQKN                    R1 K0 [0] ; [+3]
        5 LOADK                            R1 K1 [""]
        6 RETURN                           R1 1
        7 LENGTH                           R1 R0
        8 GETTABLEN                        R3 R0 1
        9 LENGTH                           R2 R3
       10 LOADN                            R5 0
       11 JUMPIFLT                         R5 R2 ; [+2]
       13 LOADB                            R4 0 +1
       14 LOADB                            R4 1
       15 FASTCALL2K                       ASSERT R4 K2 ; [+4]
       17 LOADK                            R5 K2 ["CSV data must have at least one column"]
       18 GETIMPORT                        R3 K4 [assert]
       20 CALL                             R3 2 0
       21 LOADK                            R3 K1 [""]
       22 MOVE                             R4 R0
       23 LOADNIL                          R5
       24 LOADNIL                          R6
       25 FORGPREP                         R4
       26 LENGTH                           R11 R8
       27 JUMPIFEQ                         R11 R2 ; [+2]
       29 LOADB                            R10 0 +1
       30 LOADB                            R10 1
       31 FASTCALL2K                       ASSERT R10 K5 ; [+4]
       33 LOADK                            R11 K5 ["All CSV rows must have the same number of columns"]
       34 GETIMPORT                        R9 K4 [assert]
       36 CALL                             R9 2 0
       37 NEWTABLE                         R9 0 0
       39 MOVE                             R10 R8
       40 LOADNIL                          R11
       41 LOADNIL                          R12
       42 FORGPREP                         R10
       43 FASTCALL1                        TOSTRING R14 ; [+3]
       44 MOVE                             R16 R14
       45 GETIMPORT                        R15 K7 [tostring]
       47 CALL                             R15 1 1
       48 FASTCALL2                        TABLE_INSERT R9 R15 ; [+5]
       50 MOVE                             R17 R9
       51 MOVE                             R18 R15
       52 GETIMPORT                        R16 K10 [table.insert]
       54 CALL                             R16 2 0
       55 FORGLOOP                         R10 2 ; [-13]
       57 MOVE                             R10 R3
       58 GETIMPORT                        R11 K12 [table.concat]
       60 MOVE                             R12 R9
       61 LOADK                            R13 K13 [","]
       62 CALL                             R11 2 1
       63 CONCAT                           R3 R10 R11
       64 JUMPIFEQ                         R7 R1 ; [+4]
       66 MOVE                             R10 R3
       67 LOADK                            R11 K14 ["\n"]
       68 CONCAT                           R3 R10 R11
       69 FORGLOOP                         R4 2 ; [-44]
       71 RETURN                           R3 1

MAIN:
        0 PREPVARARGS                      0
        1 DUPCLOSURE                       R0 K0 [PROTO_0]
        2 DUPCLOSURE                       R1 K1 [PROTO_1]
        3 RETURN                           R1 1
