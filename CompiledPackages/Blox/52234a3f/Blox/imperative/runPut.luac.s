PROTO_0:
        0 GETUPVAL                         R0 0
        1 JUMPIFNOT                        R0 ; [+4]
        2 GETUPVAL                         R0 0
        3 CALL                             R0 0 0
        4 LOADNIL                          R0
        5 SETUPVAL                         R0 0
        6 GETUPVAL                         R0 1
        7 JUMPIFNOT                        R0 ; [+11]
        8 GETUPVAL                         R0 1
        9 LOADNIL                          R1
       10 LOADNIL                          R2
       11 FORGPREP                         R0
       12 NAMECALL                         R5 R4 K0 ["Destroy"]
       14 CALL                             R5 1 0
       15 FORGLOOP                         R0 2 ; [-4]
       17 LOADNIL                          R0
       18 SETUPVAL                         R0 1
       19 RETURN                           R0 0

PROTO_1:
        0 GETUPVAL                         R2 0
        1 MOVE                             R3 R0
        2 MOVE                             R4 R1
        3 GETUPVAL                         R5 1
        4 GETUPVAL                         R6 2
        5 GETUPVAL                         R7 3
        6 CALL                             R2 5 0
        7 LOADNIL                          R2
        8 LOADNIL                          R3
        9 RETURN                           R2 2

PROTO_2:
        0 GETUPVAL                         R6 0
        1 MOVE                             R7 R1
        2 MOVE                             R8 R2
        3 MOVE                             R9 R3
        4 MOVE                             R10 R4
        5 MOVE                             R11 R5
        6 CALL                             R6 5 0
        7 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R1 0
        1 GETTABLEKS                       R1 R1 K0 ["use"]
        3 MOVE                             R2 R0
        4 GETUPVAL                         R3 1
        5 GETTABLEKS                       R3 R3 K1 ["componentOf"]
        7 GETUPVAL                         R4 2
        8 GETTABLEKS                       R4 R4 K2 ["templateFn"]
       10 CALL                             R3 1 -1
       11 CALL                             R1 -1 1
       12 GETUPVAL                         R2 3
       13 JUMPIFNOT                        R2 ; [+4]
       14 GETUPVAL                         R2 3
       15 CALL                             R2 0 0
       16 LOADNIL                          R2
       17 SETUPVAL                         R2 3
       18 GETUPVAL                         R2 4
       19 JUMPIFNOT                        R2 ; [+11]
       20 GETUPVAL                         R2 4
       21 LOADNIL                          R3
       22 LOADNIL                          R4
       23 FORGPREP                         R2
       24 NAMECALL                         R7 R6 K3 ["Destroy"]
       26 CALL                             R7 1 0
       27 FORGLOOP                         R2 2 ; [-4]
       29 LOADNIL                          R2
       30 SETUPVAL                         R2 4
       31 JUMPIFNOT                        R1 ; [+19]
       32 GETUPVAL                         R2 5
       33 MOVE                             R3 R1
       34 GETUPVAL                         R4 2
       35 GETTABLEKS                       R4 R4 K4 ["templateProps"]
       37 JUMPIF                           R4 ; [+2]
       38 NEWTABLE                         R4 0 0
       40 GETUPVAL                         R5 2
       41 GETTABLEKS                       R5 R5 K5 ["parent"]
       43 GETUPVAL                         R6 2
       44 GETTABLEKS                       R6 R6 K6 ["childOrder"]
       46 GETUPVAL                         R7 6
       47 GETUPVAL                         R8 7
       48 GETUPVAL                         R9 8
       49 CALL                             R2 7 1
       50 SETUPVAL                         R2 3
       51 RETURN                           R0 0

PROTO_4:
        0 LOADNIL                          R4
        1 LOADNIL                          R5
        2 NEWCLOSURE                       R6 P0
        3 CAPTURE                          REF R4
        4 CAPTURE                          REF R5
        5 GETTABLEKS                       R7 R0 K0 ["children"]
        7 JUMPIFEQKNIL                     R7 ; [+9]
        9 GETTABLEKS                       R7 R0 K1 ["childFn"]
       11 JUMPIFEQKNIL                     R7 ; [+5]
       13 GETIMPORT                        R7 K3 [error]
       15 LOADK                            R8 K4 ["blox.runtime.runPut: received both children and childFn. Provide exactly one."]
       16 CALL                             R7 1 0
       17 GETTABLEKS                       R7 R0 K5 ["templateFn"]
       19 JUMPIFEQKNIL                     R7 ; [+13]
       21 GETTABLEKS                       R7 R0 K0 ["children"]
       23 JUMPIFNOTEQKNIL                  R7 ; [+5]
       25 GETTABLEKS                       R7 R0 K1 ["childFn"]
       27 JUMPIFEQKNIL                     R7 ; [+5]
       29 GETIMPORT                        R7 K3 [error]
       31 LOADK                            R8 K6 ["blox.runtime.runPut: templateFn cannot be combined with children/childFn."]
       32 CALL                             R7 1 0
       33 GETTABLEKS                       R7 R0 K1 ["childFn"]
       35 GETTABLEKS                       R8 R0 K0 ["children"]
       37 JUMPIFEQKNIL                     R8 ; [+58]
       39 GETTABLEKS                       R9 R0 K0 ["children"]
       41 FASTCALL1                        TYPE R9 ; [+2]
       42 GETIMPORT                        R8 K8 [type]
       44 CALL                             R8 1 1
       45 JUMPIFEQKS                       R8 K9 ["function"] ; [+14]
       47 GETIMPORT                        R8 K3 [error]
       49 LOADK                            R9 K10 ["blox.runtime.runPut: children must be a function, got %*"]
       50 GETTABLEKS                       R12 R0 K0 ["children"]
       52 FASTCALL1                        TYPEOF R12 ; [+2]
       53 GETIMPORT                        R11 K12 [typeof]
       55 CALL                             R11 1 1
       56 NAMECALL                         R9 R9 K13 ["format"]
       58 CALL                             R9 2 1
       59 CALL                             R8 1 0
       60 GETTABLEKS                       R8 R0 K0 ["children"]
       62 GETTABLEKS                       R9 R0 K14 ["immediate"]
       64 JUMPIFNOT                        R9 ; [+6]
       65 NEWCLOSURE                       R7 P1
       66 CAPTURE                          VAL R8
       67 CAPTURE                          VAL R1
       68 CAPTURE                          VAL R2
       69 CAPTURE                          VAL R3
       70 JUMP                             ; [+46]
       71 LOADNIL                          R7
       72 GETUPVAL                         R9 0
       73 NEWCLOSURE                       R10 P2
       74 CAPTURE                          VAL R8
       75 NEWTABLE                         R11 0 0
       77 GETTABLEKS                       R12 R0 K15 ["parent"]
       79 GETTABLEKS                       R13 R0 K16 ["childOrder"]
       81 MOVE                             R14 R1
       82 MOVE                             R15 R2
       83 MOVE                             R16 R3
       84 CALL                             R9 7 1
       85 MOVE                             R4 R9
       86 FASTCALL2                        TABLE_INSERT R2 R6 ; [+5]
       88 MOVE                             R10 R2
       89 MOVE                             R11 R6
       90 GETIMPORT                        R9 K19 [table.insert]
       92 CALL                             R9 2 0
       93 CLOSEUPVALS                      R4
       94 RETURN                           R0 0
       95 JUMP                             ; [+21]
       96 JUMPIFEQKNIL                     R7 ; [+20]
       98 FASTCALL1                        TYPE R7 ; [+3]
       99 MOVE                             R9 R7
      100 GETIMPORT                        R8 K8 [type]
      102 CALL                             R8 1 1
      103 JUMPIFEQKS                       R8 K9 ["function"] ; [+13]
      105 GETIMPORT                        R8 K3 [error]
      107 LOADK                            R9 K20 ["blox.runtime.runPut: childFn must be a function, got %*"]
      108 FASTCALL1                        TYPEOF R7 ; [+3]
      109 MOVE                             R12 R7
      110 GETIMPORT                        R11 K12 [typeof]
      112 CALL                             R11 1 1
      113 NAMECALL                         R9 R9 K13 ["format"]
      115 CALL                             R9 2 1
      116 CALL                             R8 1 0
      117 JUMPIFNOT                        R7 ; [+16]
      118 MOVE                             R8 R7
      119 GETTABLEKS                       R9 R0 K15 ["parent"]
      121 GETTABLEKS                       R10 R0 K16 ["childOrder"]
      123 CALL                             R8 2 2
      124 MOVE                             R4 R8
      125 MOVE                             R5 R9
      126 FASTCALL2                        TABLE_INSERT R2 R6 ; [+5]
      128 MOVE                             R9 R2
      129 MOVE                             R10 R6
      130 GETIMPORT                        R8 K19 [table.insert]
      132 CALL                             R8 2 0
      133 JUMP                             ; [+25]
      134 GETTABLEKS                       R8 R0 K5 ["templateFn"]
      136 JUMPIFNOT                        R8 ; [+22]
      137 GETUPVAL                         R8 1
      138 MOVE                             R9 R1
      139 MOVE                             R10 R2
      140 NEWCLOSURE                       R11 P3
      141 CAPTURE                          UPVAL U2
      142 CAPTURE                          UPVAL U3
      143 CAPTURE                          VAL R0
      144 CAPTURE                          REF R4
      145 CAPTURE                          REF R5
      146 CAPTURE                          UPVAL U0
      147 CAPTURE                          VAL R1
      148 CAPTURE                          VAL R2
      149 CAPTURE                          VAL R3
      150 LOADK                            R12 K21 ["runPut"]
      151 CALL                             R8 4 0
      152 FASTCALL2                        TABLE_INSERT R2 R6 ; [+5]
      154 MOVE                             R9 R2
      155 MOVE                             R10 R6
      156 GETIMPORT                        R8 K19 [table.insert]
      158 CALL                             R8 2 0
      159 CLOSEUPVALS                      R4
      160 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETIMPORT                        R1 K4 [require]
        9 GETTABLEKS                       R2 R0 K5 ["runtime"]
       11 GETTABLEKS                       R2 R2 K6 ["Api"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K4 [require]
       16 GETIMPORT                        R3 K1 [script]
       18 GETTABLEKS                       R3 R3 K2 ["Parent"]
       20 GETTABLEKS                       R3 R3 K7 ["Scope"]
       22 CALL                             R2 1 1
       23 GETIMPORT                        R3 K4 [require]
       25 GETIMPORT                        R4 K1 [script]
       27 GETTABLEKS                       R4 R4 K2 ["Parent"]
       29 GETTABLEKS                       R4 R4 K8 ["Handle"]
       31 CALL                             R3 1 1
       32 GETIMPORT                        R4 K4 [require]
       34 GETIMPORT                        R5 K1 [script]
       36 GETTABLEKS                       R5 R5 K2 ["Parent"]
       38 GETTABLEKS                       R5 R5 K9 ["Component"]
       40 CALL                             R4 1 1
       41 GETTABLEKS                       R5 R2 K10 ["scopedEffect"]
       43 GETTABLEKS                       R6 R3 K11 ["schedule"]
       45 DUPCLOSURE                       R7 K12 [PROTO_4]
       46 CAPTURE                          VAL R6
       47 CAPTURE                          VAL R5
       48 CAPTURE                          VAL R1
       49 CAPTURE                          VAL R4
       50 RETURN                           R7 1
