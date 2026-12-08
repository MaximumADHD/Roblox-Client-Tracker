PROTO_0:
        0 GETIMPORT                        R1 K2 [utf8.len]
        2 MOVE                             R2 R0
        3 CALL                             R1 1 1
        4 JUMPIFNOTEQKNIL                  R1 ; [+3]
        6 LOADNIL                          R1
        7 RETURN                           R1 1
        8 NEWTABLE                         R1 0 0
       10 GETIMPORT                        R2 K4 [utf8.codes]
       12 MOVE                             R3 R0
       13 CALL                             R2 1 3
       14 FORGPREP                         R2
       15 FASTCALL2                        TABLE_INSERT R1 R6 ; [+5]
       17 MOVE                             R8 R1
       18 MOVE                             R9 R6
       19 GETIMPORT                        R7 K7 [table.insert]
       21 CALL                             R7 2 0
       22 FORGLOOP                         R2 2 ; [-8]
       24 RETURN                           R1 1

PROTO_1:
        0 MOVE                             R1 R0
        1 GETUPVAL                         R2 0
        2 LOADNIL                          R3
        3 LOADNIL                          R4
        4 FORGPREP                         R2
        5 GETIMPORT                        R7 K2 [string.gsub]
        7 MOVE                             R8 R1
        8 MOVE                             R9 R6
        9 LOADK                            R10 K3 [" "]
       10 CALL                             R7 3 1
       11 MOVE                             R1 R7
       12 FORGLOOP                         R2 2 ; [-8]
       14 RETURN                           R1 1

PROTO_2:
        0 GETIMPORT                        R2 K2 [utf8.len]
        2 MOVE                             R3 R0
        3 CALL                             R2 1 1
        4 JUMPIFEQKNIL                     R2 ; [+6]
        6 GETIMPORT                        R1 K4 [utf8.nfcnormalize]
        8 MOVE                             R2 R0
        9 CALL                             R1 1 1
       10 JUMP                             ; [+1]
       11 MOVE                             R1 R0
       12 GETIMPORT                        R2 K7 [string.gsub]
       14 MOVE                             R3 R1
       15 GETUPVAL                         R4 0
       16 LOADNIL                          R5
       17 LOADNIL                          R6
       18 FORGPREP                         R4
       19 GETIMPORT                        R9 K7 [string.gsub]
       21 MOVE                             R10 R3
       22 MOVE                             R11 R8
       23 LOADK                            R12 K8 [" "]
       24 CALL                             R9 3 1
       25 MOVE                             R3 R9
       26 FORGLOOP                         R4 2 ; [-8]
       28 LOADK                            R4 K9 ["%s+"]
       29 LOADK                            R5 K8 [" "]
       30 CALL                             R2 3 1
       31 GETIMPORT                        R4 K11 [string.match]
       33 MOVE                             R5 R2
       34 LOADK                            R6 K12 ["^ ?(.-) ?$"]
       35 CALL                             R4 2 1
       36 OR                               R3 R4 R2
       37 GETIMPORT                        R4 K14 [string.lower]
       39 MOVE                             R5 R3
       40 CALL                             R4 1 -1
       41 RETURN                           R4 -1

PROTO_3:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["normalize"]
        3 MOVE                             R4 R0
        4 CALL                             R3 1 1
        5 GETUPVAL                         R4 0
        6 GETTABLEKS                       R4 R4 K0 ["normalize"]
        8 MOVE                             R5 R1
        9 CALL                             R4 1 1
       10 JUMPIFEQ                         R3 R4 ; [+2]
       12 LOADB                            R2 0 +1
       13 LOADB                            R2 1
       14 RETURN                           R2 1

PROTO_4:
        0 NEWTABLE                         R3 0 0
        2 MOVE                             R6 R1
        3 MOVE                             R4 R2
        4 LOADN                            R5 1
        5 FORNPREP                         R4
        6 MOVE                             R8 R3
        7 GETIMPORT                        R9 K2 [utf8.char]
        9 GETTABLE                         R10 R0 R6
       10 CALL                             R9 1 -1
       11 FASTCALL                         TABLE_INSERT ; [+2]
       12 GETIMPORT                        R7 K5 [table.insert]
       14 CALL                             R7 -1 0
       15 FORNLOOP                         R4
       16 GETIMPORT                        R4 K7 [table.concat]
       18 MOVE                             R5 R3
       19 CALL                             R4 1 -1
       20 RETURN                           R4 -1

PROTO_5:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["normalize"]
        3 MOVE                             R4 R2
        4 CALL                             R3 1 1
        5 JUMPIFNOTEQKS                    R3 K1 [""] ; [+3]
        7 LOADB                            R4 0
        8 RETURN                           R4 1
        9 GETUPVAL                         R4 1
       10 MOVE                             R5 R0
       11 CALL                             R4 1 1
       12 GETUPVAL                         R5 1
       13 MOVE                             R6 R1
       14 CALL                             R5 1 1
       15 JUMPIFEQKNIL                     R4 ; [+3]
       17 JUMPIFNOTEQKNIL                  R5 ; [+3]
       19 LOADB                            R6 1
       20 RETURN                           R6 1
       21 LENGTH                           R6 R4
       22 LENGTH                           R7 R5
       23 FASTCALL2                        MATH_MIN R6 R7 ; [+5]
       25 MOVE                             R9 R6
       26 MOVE                             R10 R7
       27 GETIMPORT                        R8 K4 [math.min]
       29 CALL                             R8 2 1
       30 LOADN                            R9 0
       31 JUMPIFNOTLT                      R9 R8 ; [+9]
       33 ADDK                             R11 R9 K5 [1]
       34 GETTABLE                         R10 R4 R11
       35 ADDK                             R12 R9 K5 [1]
       36 GETTABLE                         R11 R5 R12
       37 JUMPIFNOTEQ                      R10 R11 ; [+3]
       39 ADDK                             R9 R9 K5 [1]
       40 JUMPBACK                         ; [-10]
       41 LOADN                            R10 0
       42 ADD                              R11 R9 R10
       43 JUMPIFNOTLT                      R11 R8 ; [+9]
       45 SUB                              R12 R6 R10
       46 GETTABLE                         R11 R4 R12
       47 SUB                              R13 R7 R10
       48 GETTABLE                         R12 R5 R13
       49 JUMPIFNOTEQ                      R11 R12 ; [+3]
       51 ADDK                             R10 R10 K5 [1]
       52 JUMPBACK                         ; [-11]
       53 GETUPVAL                         R11 2
       54 MOVE                             R12 R5
       55 ADDK                             R13 R9 K5 [1]
       56 SUB                              R14 R7 R10
       57 CALL                             R11 3 1
       58 GETUPVAL                         R12 0
       59 GETTABLEKS                       R12 R12 K0 ["normalize"]
       61 MOVE                             R13 R11
       62 CALL                             R12 1 1
       63 GETIMPORT                        R14 K8 [string.find]
       65 MOVE                             R15 R12
       66 MOVE                             R16 R3
       67 LOADN                            R17 1
       68 LOADB                            R18 1
       69 CALL                             R14 4 1
       70 JUMPIFNOTEQKNIL                  R14 ; [+2]
       72 LOADB                            R13 0 +1
       73 LOADB                            R13 1
       74 RETURN                           R13 1

MAIN:
        0 PREPVARARGS                      0
        1 NEWTABLE                         R0 4 0
        3 DUPCLOSURE                       R1 K0 [PROTO_0]
        4 NEWTABLE                         R2 0 5
        6 GETIMPORT                        R3 K3 [utf8.char]
        8 LOADN                            R4 160
        9 CALL                             R3 1 1
       10 GETIMPORT                        R4 K3 [utf8.char]
       12 LOADN                            R5 5760
       13 CALL                             R4 1 1
       14 GETIMPORT                        R5 K3 [utf8.char]
       16 LOADN                            R6 8239
       17 CALL                             R5 1 1
       18 GETIMPORT                        R6 K3 [utf8.char]
       20 LOADN                            R7 8287
       21 CALL                             R6 1 1
       22 GETIMPORT                        R7 K3 [utf8.char]
       24 LOADN                            R8 12288
       25 CALL                             R7 1 -1
       26 SETLIST                          R2 R3 -1 [1]
       28 LOADN                            R5 8192
       29 LOADN                            R3 8202
       30 LOADN                            R4 1
       31 FORNPREP                         R3
       32 MOVE                             R7 R2
       33 GETIMPORT                        R8 K3 [utf8.char]
       35 MOVE                             R9 R5
       36 CALL                             R8 1 -1
       37 FASTCALL                         TABLE_INSERT ; [+2]
       38 GETIMPORT                        R6 K6 [table.insert]
       40 CALL                             R6 -1 0
       41 FORNLOOP                         R3
       42 DUPCLOSURE                       R3 K7 [PROTO_1]
       43 CAPTURE                          VAL R2
       44 DUPCLOSURE                       R4 K8 [PROTO_2]
       45 CAPTURE                          VAL R2
       46 SETTABLEKS                       R4 R0 K9 ["normalize"]
       48 DUPCLOSURE                       R4 K10 [PROTO_3]
       49 CAPTURE                          VAL R0
       50 SETTABLEKS                       R4 R0 K11 ["matches"]
       52 DUPCLOSURE                       R4 K12 [PROTO_4]
       53 DUPCLOSURE                       R5 K13 [PROTO_5]
       54 CAPTURE                          VAL R0
       55 CAPTURE                          VAL R1
       56 CAPTURE                          VAL R4
       57 SETTABLEKS                       R5 R0 K14 ["insertsWholePhrase"]
       59 GETIMPORT                        R5 K16 [table.freeze]
       61 MOVE                             R6 R0
       62 CALL                             R5 1 -1
       63 RETURN                           R5 -1
