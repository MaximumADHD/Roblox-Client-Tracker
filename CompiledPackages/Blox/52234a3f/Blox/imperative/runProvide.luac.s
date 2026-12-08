PROTO_0:
        0 GETUPVAL                         R1 0
        1 GETUPVAL                         R2 1
        2 GETTABLEKS                       R2 R2 K0 ["use"]
        4 MOVE                             R3 R0
        5 GETUPVAL                         R4 2
        6 GETTABLEKS                       R4 R4 K1 ["value"]
        8 CALL                             R2 2 -1
        9 CALL                             R1 -1 0
       10 RETURN                           R0 0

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
        0 GETUPVAL                         R0 0
        1 NAMECALL                         R0 R0 K0 ["Destroy"]
        3 CALL                             R0 1 0
        4 RETURN                           R0 0

PROTO_3:
        0 GETUPVAL                         R4 0
        1 GETTABLEKS                       R4 R4 K0 ["peek"]
        3 GETTABLEKS                       R5 R0 K1 ["provider"]
        5 CALL                             R4 1 1
        6 GETUPVAL                         R5 0
        7 GETTABLEKS                       R5 R5 K0 ["peek"]
        9 GETTABLEKS                       R6 R0 K2 ["value"]
       11 CALL                             R5 1 1
       12 GETUPVAL                         R6 1
       13 GETTABLEKS                       R6 R6 K3 ["createSignal"]
       15 MOVE                             R7 R5
       16 CALL                             R6 1 2
       17 GETTABLEKS                       R8 R1 K4 ["providers"]
       19 JUMPIF                           R8 ; [+4]
       20 NEWTABLE                         R8 0 0
       22 SETTABLEKS                       R8 R1 K4 ["providers"]
       24 GETTABLEKS                       R8 R1 K4 ["providers"]
       26 DUPTABLE                         R9 K7 [{"getter", "setter"}]
       27 SETTABLEKS                       R6 R9 K5 ["getter"]
       29 SETTABLEKS                       R7 R9 K6 ["setter"]
       31 SETTABLE                         R9 R8 R4
       32 GETUPVAL                         R8 0
       33 GETTABLEKS                       R8 R8 K8 ["isCallable"]
       35 GETTABLEKS                       R9 R0 K2 ["value"]
       37 CALL                             R8 1 1
       38 JUMPIFNOT                        R8 ; [+8]
       39 GETUPVAL                         R9 2
       40 MOVE                             R10 R1
       41 NEWCLOSURE                       R11 P0
       42 CAPTURE                          VAL R7
       43 CAPTURE                          UPVAL U0
       44 CAPTURE                          VAL R0
       45 LOADK                            R12 K9 ["runProvide-sync"]
       46 CALL                             R9 3 0
       47 GETTABLEKS                       R9 R0 K10 ["children"]
       49 JUMPIFEQKNIL                     R9 ; [+9]
       51 GETTABLEKS                       R9 R0 K11 ["childFn"]
       53 JUMPIFEQKNIL                     R9 ; [+5]
       55 GETIMPORT                        R9 K13 [error]
       57 LOADK                            R10 K14 ["blox.runtime.runProvide: received both children and childFn. Provide exactly one."]
       58 CALL                             R9 1 0
       59 GETTABLEKS                       R9 R0 K11 ["childFn"]
       61 GETTABLEKS                       R10 R0 K10 ["children"]
       63 JUMPIFEQKNIL                     R10 ; [+30]
       65 GETTABLEKS                       R11 R0 K10 ["children"]
       67 FASTCALL1                        TYPE R11 ; [+2]
       68 GETIMPORT                        R10 K16 [type]
       70 CALL                             R10 1 1
       71 JUMPIFEQKS                       R10 K17 ["function"] ; [+14]
       73 GETIMPORT                        R10 K13 [error]
       75 LOADK                            R11 K18 ["blox.runtime.runProvide: children must be a function, got %*"]
       76 GETTABLEKS                       R14 R0 K10 ["children"]
       78 FASTCALL1                        TYPEOF R14 ; [+2]
       79 GETIMPORT                        R13 K20 [typeof]
       81 CALL                             R13 1 1
       82 NAMECALL                         R11 R11 K21 ["format"]
       84 CALL                             R11 2 1
       85 CALL                             R10 1 0
       86 GETTABLEKS                       R10 R0 K10 ["children"]
       88 NEWCLOSURE                       R9 P1
       89 CAPTURE                          VAL R10
       90 CAPTURE                          VAL R1
       91 CAPTURE                          VAL R2
       92 CAPTURE                          VAL R3
       93 JUMP                             ; [+21]
       94 JUMPIFEQKNIL                     R9 ; [+20]
       96 FASTCALL1                        TYPE R9 ; [+3]
       97 MOVE                             R11 R9
       98 GETIMPORT                        R10 K16 [type]
      100 CALL                             R10 1 1
      101 JUMPIFEQKS                       R10 K17 ["function"] ; [+13]
      103 GETIMPORT                        R10 K13 [error]
      105 LOADK                            R11 K22 ["blox.runtime.runProvide: childFn must be a function, got %*"]
      106 FASTCALL1                        TYPEOF R9 ; [+3]
      107 MOVE                             R14 R9
      108 GETIMPORT                        R13 K20 [typeof]
      110 CALL                             R13 1 1
      111 NAMECALL                         R11 R11 K21 ["format"]
      113 CALL                             R11 2 1
      114 CALL                             R10 1 0
      115 JUMPIFNOT                        R9 ; [+29]
      116 MOVE                             R10 R9
      117 GETTABLEKS                       R11 R0 K23 ["parent"]
      119 GETTABLEKS                       R12 R0 K24 ["childOrder"]
      121 CALL                             R10 2 2
      122 JUMPIFNOT                        R10 ; [+7]
      123 FASTCALL2                        TABLE_INSERT R2 R10 ; [+5]
      125 MOVE                             R13 R2
      126 MOVE                             R14 R10
      127 GETIMPORT                        R12 K27 [table.insert]
      129 CALL                             R12 2 0
      130 JUMPIFNOT                        R11 ; [+14]
      131 MOVE                             R12 R11
      132 LOADNIL                          R13
      133 LOADNIL                          R14
      134 FORGPREP                         R12
      135 NEWCLOSURE                       R19 P2
      136 CAPTURE                          VAL R16
      137 FASTCALL2                        TABLE_INSERT R2 R19 ; [+4]
      139 MOVE                             R18 R2
      140 GETIMPORT                        R17 K27 [table.insert]
      142 CALL                             R17 2 0
      143 FORGLOOP                         R12 2 ; [-9]
      145 RETURN                           R0 0

MAIN:
        0 PREPVARARGS                      0
        1 GETIMPORT                        R0 K1 [script]
        3 GETTABLEKS                       R0 R0 K2 ["Parent"]
        5 GETTABLEKS                       R0 R0 K2 ["Parent"]
        7 GETIMPORT                        R1 K4 [require]
        9 GETTABLEKS                       R2 R0 K5 ["state"]
       11 GETTABLEKS                       R2 R2 K6 ["Signals"]
       13 CALL                             R1 1 1
       14 GETIMPORT                        R2 K4 [require]
       16 GETTABLEKS                       R3 R0 K7 ["runtime"]
       18 GETTABLEKS                       R3 R3 K8 ["Api"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K4 [require]
       23 GETIMPORT                        R4 K1 [script]
       25 GETTABLEKS                       R4 R4 K2 ["Parent"]
       27 GETTABLEKS                       R4 R4 K9 ["Handle"]
       29 CALL                             R3 1 1
       30 GETTABLEKS                       R4 R3 K10 ["handleEffect"]
       32 DUPCLOSURE                       R5 K11 [PROTO_3]
       33 CAPTURE                          VAL R2
       34 CAPTURE                          VAL R1
       35 CAPTURE                          VAL R4
       36 RETURN                           R5 1
