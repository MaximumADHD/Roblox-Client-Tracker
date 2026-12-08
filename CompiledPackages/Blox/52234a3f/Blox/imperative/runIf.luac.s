PROTO_0:
        0 LOADB                            R1 0
        1 FASTCALL1                        TYPE R0 ; [+3]
        2 MOVE                             R3 R0
        3 GETIMPORT                        R2 K1 [type]
        5 CALL                             R2 1 1
        6 JUMPIFNOTEQKS                    R2 K2 ["table"] ; [+17]
        8 LOADB                            R1 1
        9 GETTABLEKS                       R2 R0 K3 ["when"]
       11 JUMPIFNOTEQKNIL                  R2 ; [+12]
       13 LOADB                            R1 1
       14 GETTABLEKS                       R2 R0 K4 ["thenFn"]
       16 JUMPIFNOTEQKNIL                  R2 ; [+7]
       18 GETTABLEKS                       R2 R0 K5 ["elseFn"]
       20 JUMPIFNOTEQKNIL                  R2 ; [+2]
       22 LOADB                            R1 0 +1
       23 LOADB                            R1 1
       24 RETURN                           R1 1

PROTO_1:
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

PROTO_2:
        0 LOADNIL                          R0
        1 LOADNIL                          R1
        2 GETUPVAL                         R2 0
        3 LOADNIL                          R3
        4 LOADNIL                          R4
        5 FORGPREP                         R2
        6 GETTABLEKS                       R7 R6 K0 ["elseFn"]
        8 JUMPIFNOT                        R7 ; [+2]
        9 GETTABLEKS                       R1 R6 K0 ["elseFn"]
       11 GETTABLEKS                       R7 R6 K1 ["when"]
       13 JUMPIFEQKNIL                     R7 ; [+12]
       15 GETUPVAL                         R7 1
       16 GETTABLEKS                       R7 R7 K2 ["use"]
       18 LOADB                            R8 0
       19 GETTABLEKS                       R9 R6 K1 ["when"]
       21 CALL                             R7 2 1
       22 JUMPIFNOT                        R7 ; [+3]
       23 GETTABLEKS                       R0 R6 K3 ["thenFn"]
       25 JUMP                             ; [+2]
       26 FORGLOOP                         R2 2 ; [-21]
       28 OR                               R0 R0 R1
       29 JUMPIFNOT                        R0 ; [+10]
       30 MOVE                             R2 R0
       31 GETUPVAL                         R3 4
       32 GETTABLEKS                       R3 R3 K4 ["parent"]
       34 GETUPVAL                         R4 4
       35 GETTABLEKS                       R4 R4 K5 ["childOrder"]
       37 CALL                             R2 2 2
       38 SETUPVAL                         R2 2
       39 SETUPVAL                         R3 3
       40 RETURN                           R0 0

PROTO_3:
        0 LOADNIL                          R1
        1 LOADNIL                          R2
        2 GETUPVAL                         R3 0
        3 LOADNIL                          R4
        4 LOADNIL                          R5
        5 FORGPREP                         R3
        6 GETTABLEKS                       R8 R7 K0 ["elseFn"]
        8 JUMPIFNOT                        R8 ; [+2]
        9 GETTABLEKS                       R2 R7 K0 ["elseFn"]
       11 GETTABLEKS                       R8 R7 K1 ["when"]
       13 JUMPIFEQKNIL                     R8 ; [+12]
       15 GETUPVAL                         R8 1
       16 GETTABLEKS                       R8 R8 K2 ["use"]
       18 MOVE                             R9 R0
       19 GETTABLEKS                       R10 R7 K1 ["when"]
       21 CALL                             R8 2 1
       22 JUMPIFNOT                        R8 ; [+3]
       23 GETTABLEKS                       R1 R7 K3 ["thenFn"]
       25 JUMP                             ; [+2]
       26 FORGLOOP                         R3 2 ; [-21]
       28 GETUPVAL                         R3 2
       29 JUMPIFNOT                        R3 ; [+4]
       30 GETUPVAL                         R3 2
       31 CALL                             R3 0 0
       32 LOADNIL                          R3
       33 SETUPVAL                         R3 2
       34 GETUPVAL                         R3 3
       35 JUMPIFNOT                        R3 ; [+11]
       36 GETUPVAL                         R3 3
       37 LOADNIL                          R4
       38 LOADNIL                          R5
       39 FORGPREP                         R3
       40 NAMECALL                         R8 R7 K4 ["Destroy"]
       42 CALL                             R8 1 0
       43 FORGLOOP                         R3 2 ; [-4]
       45 LOADNIL                          R3
       46 SETUPVAL                         R3 3
       47 OR                               R1 R1 R2
       48 JUMPIFNOT                        R1 ; [+10]
       49 MOVE                             R3 R1
       50 GETUPVAL                         R4 4
       51 GETTABLEKS                       R4 R4 K5 ["parent"]
       53 GETUPVAL                         R5 4
       54 GETTABLEKS                       R5 R5 K6 ["childOrder"]
       56 CALL                             R3 2 2
       57 SETUPVAL                         R3 2
       58 SETUPVAL                         R4 3
       59 RETURN                           R0 0

PROTO_4:
        0 PREPVARARGS                      0
        1 NEWTABLE                         R0 0 0
        3 GETVARARGS                       R1 -1
        4 SETLIST                          R0 R1 -1 [1]
        6 NEWTABLE                         R1 0 0
        8 LOADN                            R2 1
        9 GETTABLE                         R4 R0 R2
       10 LOADB                            R3 0
       11 FASTCALL1                        TYPE R4 ; [+3]
       12 MOVE                             R6 R4
       13 GETIMPORT                        R5 K1 [type]
       15 CALL                             R5 1 1
       16 JUMPIFNOTEQKS                    R5 K2 ["table"] ; [+17]
       18 LOADB                            R3 1
       19 GETTABLEKS                       R5 R4 K3 ["when"]
       21 JUMPIFNOTEQKNIL                  R5 ; [+12]
       23 LOADB                            R3 1
       24 GETTABLEKS                       R5 R4 K4 ["thenFn"]
       26 JUMPIFNOTEQKNIL                  R5 ; [+7]
       28 GETTABLEKS                       R5 R4 K5 ["elseFn"]
       30 JUMPIFNOTEQKNIL                  R5 ; [+2]
       32 LOADB                            R3 0 +1
       33 LOADB                            R3 1
       34 JUMPIFNOT                        R3 ; [+9]
       35 GETTABLE                         R5 R0 R2
       36 FASTCALL2                        TABLE_INSERT R1 R5 ; [+4]
       38 MOVE                             R4 R1
       39 GETIMPORT                        R3 K7 [table.insert]
       41 CALL                             R3 2 0
       42 ADDK                             R2 R2 K8 [1]
       43 JUMPBACK                         ; [-35]
       44 GETTABLE                         R3 R0 R2
       45 ADDK                             R5 R2 K8 [1]
       46 GETTABLE                         R4 R0 R5
       47 GETTABLEN                        R5 R1 1
       48 FASTCALL2K                       ASSERT R5 K9 ; [+5]
       50 MOVE                             R7 R5
       51 LOADK                            R8 K9 ["Blox: runIf requires at least one branch"]
       52 GETIMPORT                        R6 K11 [assert]
       54 CALL                             R6 2 0
       55 LOADNIL                          R6
       56 LOADNIL                          R7
       57 NEWCLOSURE                       R8 P0
       58 CAPTURE                          REF R6
       59 CAPTURE                          REF R7
       60 GETUPVAL                         R9 0
       61 GETTABLEKS                       R9 R9 K12 ["CONST_RUNIF"]
       63 JUMPIFNOT                        R9 ; [+61]
       64 GETTABLEKS                       R9 R3 K13 ["lazy"]
       66 JUMPIF                           R9 ; [+58]
       67 GETTABLEKS                       R9 R3 K14 ["deferUpdates"]
       69 JUMPIF                           R9 ; [+55]
       70 LOADB                            R9 1
       71 GETTABLEKS                       R13 R5 K15 ["constant"]
       73 JUMPIFNOT                        R13 ; [+3]
       74 NEWTABLE                         R10 0 0
       76 JUMP                             ; [+1]
       77 MOVE                             R10 R1
       78 LOADNIL                          R11
       79 LOADNIL                          R12
       80 FORGPREP                         R10
       81 GETTABLEKS                       R15 R14 K3 ["when"]
       83 JUMPIFEQKNIL                     R15 ; [+10]
       85 GETUPVAL                         R15 1
       86 GETTABLEKS                       R15 R15 K16 ["isStaticRead"]
       88 GETTABLEKS                       R16 R14 K3 ["when"]
       90 CALL                             R15 1 1
       91 JUMPIF                           R15 ; [+2]
       92 LOADB                            R9 0
       93 JUMP                             ; [+2]
       94 FORGLOOP                         R10 2 ; [-14]
       96 JUMPIFNOT                        R9 ; [+28]
       97 GETUPVAL                         R10 0
       98 GETTABLEKS                       R10 R10 K17 ["PROFILE"]
      100 JUMPIFNOT                        R10 ; [+4]
      101 GETUPVAL                         R10 2
      102 GETTABLEKS                       R10 R10 K18 ["onConstRunIf"]
      104 CALL                             R10 0 0
      105 GETUPVAL                         R10 3
      106 MOVE                             R11 R3
      107 MOVE                             R12 R4
      108 NEWCLOSURE                       R13 P1
      109 CAPTURE                          VAL R1
      110 CAPTURE                          UPVAL U1
      111 CAPTURE                          REF R6
      112 CAPTURE                          REF R7
      113 CAPTURE                          VAL R5
      114 LOADK                            R14 K19 ["runIf"]
      115 CALL                             R10 4 0
      116 FASTCALL2                        TABLE_INSERT R4 R8 ; [+5]
      118 MOVE                             R11 R4
      119 MOVE                             R12 R8
      120 GETIMPORT                        R10 K7 [table.insert]
      122 CALL                             R10 2 0
      123 CLOSEUPVALS                      R6
      124 RETURN                           R0 0
      125 GETUPVAL                         R9 4
      126 MOVE                             R10 R3
      127 MOVE                             R11 R4
      128 NEWCLOSURE                       R12 P2
      129 CAPTURE                          VAL R1
      130 CAPTURE                          UPVAL U1
      131 CAPTURE                          REF R6
      132 CAPTURE                          REF R7
      133 CAPTURE                          VAL R5
      134 LOADK                            R13 K19 ["runIf"]
      135 CALL                             R9 4 0
      136 FASTCALL2                        TABLE_INSERT R4 R8 ; [+5]
      138 MOVE                             R10 R4
      139 MOVE                             R11 R8
      140 GETIMPORT                        R9 K7 [table.insert]
      142 CALL                             R9 2 0
      143 CLOSEUPVALS                      R6
      144 RETURN                           R0 0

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
       16 GETTABLEKS                       R3 R0 K7 ["Debug"]
       18 CALL                             R2 1 1
       19 GETIMPORT                        R3 K4 [require]
       21 GETTABLEKS                       R4 R0 K8 ["monitor"]
       23 GETTABLEKS                       R4 R4 K9 ["Profiler"]
       25 CALL                             R3 1 1
       26 GETIMPORT                        R4 K4 [require]
       28 GETIMPORT                        R5 K1 [script]
       30 GETTABLEKS                       R5 R5 K2 ["Parent"]
       32 GETTABLEKS                       R5 R5 K10 ["Scope"]
       34 CALL                             R4 1 1
       35 GETTABLEKS                       R5 R4 K11 ["scopedEffect"]
       37 GETTABLEKS                       R6 R4 K12 ["scopedOnce"]
       39 DUPCLOSURE                       R7 K13 [PROTO_0]
       40 DUPCLOSURE                       R8 K14 [PROTO_4]
       41 CAPTURE                          VAL R2
       42 CAPTURE                          VAL R1
       43 CAPTURE                          VAL R3
       44 CAPTURE                          VAL R6
       45 CAPTURE                          VAL R5
       46 RETURN                           R8 1
