PROTO_0:
        0 GETUPVAL                         R2 0
        1 LOADK                            R3 K0 ["blox.%*() must be called during template execution"]
        2 MOVE                             R5 R0
        3 NAMECALL                         R3 R3 K1 ["format"]
        5 CALL                             R3 2 1
        6 FASTCALL2                        ASSERT R2 R3 ; [+3]
        8 GETIMPORT                        R1 K3 [assert]
       10 CALL                             R1 2 0
       11 GETUPVAL                         R1 0
       12 RETURN                           R1 1

PROTO_1:
        0 GETTABLEKS                       R3 R0 K2 ["apiUses"]
        2 ORK                              R2 R3 K1 [0]
        3 ADDK                             R1 R2 K0 [1]
        4 SETTABLEKS                       R1 R0 K2 ["apiUses"]
        6 RETURN                           R0 1

PROTO_2:
        0 LOADB                            R1 0
        1 FASTCALL1                        TYPEOF R0 ; [+3]
        2 MOVE                             R3 R0
        3 GETIMPORT                        R2 K1 [typeof]
        5 CALL                             R2 1 1
        6 JUMPIFNOTEQKS                    R2 K2 ["table"] ; [+12]
        8 FASTCALL2K                       RAWGET R0 K3 ; [+5]
       10 MOVE                             R3 R0
       11 LOADK                            R4 K3 ["$$store"]
       12 GETIMPORT                        R2 K5 [rawget]
       14 CALL                             R2 2 1
       15 JUMPIFNOTEQKNIL                  R2 ; [+2]
       17 LOADB                            R1 0 +1
       18 LOADB                            R1 1
       19 RETURN                           R1 1

PROTO_3:
        0 GETUPVAL                         R2 0
        1 GETUPVAL                         R3 1
        2 SETUPVAL                         R0 0
        3 MOVE                             R4 R1
        4 JUMPIF                           R4 ; [+4]
        5 MOVE                             R4 R0
        6 JUMPIFNOT                        R4 ; [+2]
        7 GETTABLEKS                       R4 R0 K0 ["publish"]
        9 SETUPVAL                         R4 1
       10 RETURN                           R2 2

PROTO_4:
        0 SETUPVAL                         R0 0
        1 SETUPVAL                         R1 1
        2 RETURN                           R0 0

PROTO_5:
        0 GETUPVAL                         R0 0
        1 GETUPVAL                         R1 1
        2 RETURN                           R0 2

PROTO_6:
        0 GETUPVAL                         R1 0
        1 SETUPVAL                         R0 0
        2 RETURN                           R1 1

PROTO_7:
        0 SETUPVAL                         R0 0
        1 RETURN                           R0 0

PROTO_8:
        0 LOADB                            R1 1
        1 SETUPVAL                         R1 0
        2 GETIMPORT                        R1 K1 [error]
        4 GETUPVAL                         R2 1
        5 CALL                             R1 1 0
        6 RETURN                           R0 0

PROTO_9:
        0 GETUPVAL                         R1 0
        1 RETURN                           R1 1

PROTO_10:
        0 GETUPVAL                         R1 0
        1 LOADB                            R2 0
        2 SETUPVAL                         R2 0
        3 MOVE                             R3 R0
        4 GETUPVAL                         R4 1
        5 FASTPCALL                        pcall 2 ; [+2]
        6 GETIMPORT                        R2 K1 [pcall]
        8 CALL                             R2 2 2
        9 GETUPVAL                         R4 0
       10 SETUPVAL                         R1 0
       11 JUMPIFNOT                        R2 ; [+1]
       12 JUMPIFNOT                        R4 ; [+2]
       13 LOADNIL                          R5
       14 RETURN                           R5 1
       15 NEWCLOSURE                       R5 P0
       16 CAPTURE                          VAL R3
       17 GETUPVAL                         R6 2
       18 DUPTABLE                         R7 K3 [{"value"}]
       19 SETTABLEKS                       R3 R7 K2 ["value"]
       21 SETTABLE                         R7 R6 R5
       22 RETURN                           R5 1

PROTO_11:
        0 GETUPVAL                         R3 0
        1 GETTABLE                         R2 R3 R0
        2 JUMPIFNOTEQKNIL                  R2 ; [+2]
        4 LOADB                            R1 0 +1
        5 LOADB                            R1 1
        6 RETURN                           R1 1

PROTO_12:
        0 GETUPVAL                         R3 0
        1 GETTABLEKS                       R3 R3 K0 ["CONST_MEMOS"]
        3 JUMPIFNOT                        R3 ; [+13]
        4 GETUPVAL                         R3 1
        5 MOVE                             R4 R0
        6 CALL                             R3 1 1
        7 JUMPIFNOT                        R3 ; [+9]
        8 GETUPVAL                         R4 0
        9 GETTABLEKS                       R4 R4 K1 ["PROFILE"]
       11 JUMPIFNOT                        R4 ; [+4]
       12 GETUPVAL                         R4 2
       13 GETTABLEKS                       R4 R4 K2 ["onConstMemo"]
       15 CALL                             R4 0 0
       16 RETURN                           R3 1
       17 FASTCALL1                        TYPE R1 ; [+3]
       18 MOVE                             R4 R1
       19 GETIMPORT                        R3 K4 [type]
       21 CALL                             R3 1 1
       22 JUMPIFNOTEQKS                    R3 K5 ["string"] ; [+9]
       24 GETUPVAL                         R3 3
       25 GETTABLEKS                       R3 R3 K6 ["createComputed"]
       27 MOVE                             R4 R0
       28 LOADNIL                          R5
       29 MOVE                             R6 R1
       30 CALL                             R3 3 -1
       31 RETURN                           R3 -1
       32 GETUPVAL                         R3 3
       33 GETTABLEKS                       R3 R3 K6 ["createComputed"]
       35 MOVE                             R4 R0
       36 MOVE                             R5 R1
       37 MOVE                             R6 R2
       38 CALL                             R3 3 -1
       39 RETURN                           R3 -1

PROTO_13:
        0 JUMPIFNOTEQ                      R0 R1 ; [+3]
        2 LOADB                            R2 1
        3 RETURN                           R2 1
        4 FASTCALL1                        TYPE R0 ; [+3]
        5 MOVE                             R3 R0
        6 GETIMPORT                        R2 K1 [type]
        8 CALL                             R2 1 1
        9 JUMPIFNOTEQKS                    R2 K2 ["table"] ; [+8]
       11 FASTCALL1                        TYPE R1 ; [+3]
       12 MOVE                             R3 R1
       13 GETIMPORT                        R2 K1 [type]
       15 CALL                             R2 1 1
       16 JUMPIFEQKS                       R2 K2 ["table"] ; [+3]
       18 LOADB                            R2 0
       19 RETURN                           R2 1
       20 MOVE                             R2 R0
       21 LOADNIL                          R3
       22 LOADNIL                          R4
       23 FORGPREP                         R2
       24 GETTABLE                         R7 R1 R5
       25 JUMPIFEQ                         R7 R6 ; [+3]
       27 LOADB                            R7 0
       28 RETURN                           R7 1
       29 FORGLOOP                         R2 2 ; [-6]
       31 MOVE                             R2 R1
       32 LOADNIL                          R3
       33 LOADNIL                          R4
       34 FORGPREP                         R2
       35 GETTABLE                         R7 R0 R5
       36 JUMPIFNOTEQKNIL                  R7 ; [+3]
       38 LOADB                            R7 0
       39 RETURN                           R7 1
       40 FORGLOOP                         R2 1 ; [-6]
       42 LOADB                            R2 1
       43 RETURN                           R2 1

PROTO_14:
        0 PREPVARARGS                      1
        1 GETUPVAL                         R1 0
        2 GETTABLEKS                       R1 R1 K0 ["VERBOSE_EXPRESSIONS"]
        4 JUMPIFNOT                        R1 ; [+9]
        5 GETUPVAL                         R1 0
        6 GETTABLEKS                       R1 R1 K1 ["log"]
        8 LOADK                            R2 K2 ["Expressions"]
        9 LOADK                            R3 K3 ["peek"]
       10 GETUPVAL                         R4 1
       11 MOVE                             R5 R0
       12 CALL                             R4 1 -1
       13 CALL                             R1 -1 0
       14 GETUPVAL                         R1 2
       15 GETTABLEKS                       R1 R1 K3 ["peek"]
       17 MOVE                             R2 R0
       18 CALL                             R1 1 1
       19 LOADN                            R4 1
       20 LOADK                            R6 K4 ["#"]
       21 FASTCALL1                        SELECT_VARARG R6 ; [+3]
       22 GETIMPORT                        R5 K6 [select]
       24 GETVARARGS                       R7 -1
       25 CALL                             R5 -1 1
       26 MOVE                             R2 R5
       27 LOADN                            R3 1
       28 FORNPREP                         R2
       29 GETUPVAL                         R5 2
       30 GETTABLEKS                       R5 R5 K3 ["peek"]
       32 FASTCALL1                        SELECT_VARARG R4 ; [+4]
       33 GETIMPORT                        R7 K6 [select]
       35 MOVE                             R8 R4
       36 GETVARARGS                       R9 -1
       37 CALL                             R7 -1 1
       38 GETTABLE                         R6 R1 R7
       39 CALL                             R5 1 1
       40 MOVE                             R1 R5
       41 FORNLOOP                         R2
       42 LOADB                            R2 0
       43 FASTCALL1                        TYPEOF R1 ; [+3]
       44 MOVE                             R5 R1
       45 GETIMPORT                        R4 K8 [typeof]
       47 CALL                             R4 1 1
       48 JUMPIFNOTEQKS                    R4 K9 ["table"] ; [+12]
       50 FASTCALL2K                       RAWGET R1 K10 ; [+5]
       52 MOVE                             R5 R1
       53 LOADK                            R6 K10 ["$$store"]
       54 GETIMPORT                        R4 K12 [rawget]
       56 CALL                             R4 2 1
       57 JUMPIFNOTEQKNIL                  R4 ; [+2]
       59 LOADB                            R2 0 +1
       60 LOADB                            R2 1
       61 JUMPIFNOT                        R2 ; [+6]
       62 GETUPVAL                         R2 2
       63 GETTABLEKS                       R2 R2 K3 ["peek"]
       65 MOVE                             R3 R1
       66 CALL                             R2 1 -1
       67 RETURN                           R2 -1
       68 RETURN                           R1 1

PROTO_15:
        0 JUMPIFNOTEQKS                    R0 K0 ["FAST_READS"] ; [+3]
        2 SETUPVAL                         R1 0
        3 JUMP                             ; [+3]
        4 JUMPIFNOTEQKS                    R0 K1 ["VERBOSE_EXPRESSIONS"] ; [+2]
        6 SETUPVAL                         R1 1
        7 GETUPVAL                         R2 2
        8 JUMPIFNOT                        R2 ; [+4]
        9 GETUPVAL                         R2 2
       10 MOVE                             R3 R0
       11 MOVE                             R4 R1
       12 CALL                             R2 2 0
       13 RETURN                           R0 0

PROTO_16:
        0 PREPVARARGS                      2
        1 GETUPVAL                         R2 0
        2 JUMPIFNOT                        R2 ; [+30]
        3 GETUPVAL                         R2 1
        4 JUMPIFNOT                        R2 ; [+9]
        5 GETUPVAL                         R2 2
        6 GETTABLEKS                       R2 R2 K0 ["log"]
        8 LOADK                            R3 K1 ["Expressions"]
        9 LOADK                            R4 K2 ["use"]
       10 GETUPVAL                         R5 3
       11 MOVE                             R6 R1
       12 CALL                             R5 1 -1
       13 CALL                             R2 -1 0
       14 FASTCALL1                        TYPE R1 ; [+3]
       15 MOVE                             R3 R1
       16 GETIMPORT                        R2 K4 [type]
       18 CALL                             R2 1 1
       19 JUMPIFEQKS                       R2 K5 ["function"] ; [+26]
       21 JUMPIFEQKS                       R2 K6 ["table"] ; [+24]
       23 LOADK                            R4 K7 ["#"]
       24 FASTCALL1                        SELECT_VARARG R4 ; [+3]
       25 GETIMPORT                        R3 K9 [select]
       27 GETVARARGS                       R5 -1
       28 CALL                             R3 -1 1
       29 JUMPIFNOTEQKN                    R3 K10 [0] ; [+16]
       31 RETURN                           R1 1
       32 JUMP                             ; [+13]
       33 GETUPVAL                         R2 2
       34 GETTABLEKS                       R2 R2 K11 ["VERBOSE_EXPRESSIONS"]
       36 JUMPIFNOT                        R2 ; [+9]
       37 GETUPVAL                         R2 2
       38 GETTABLEKS                       R2 R2 K0 ["log"]
       40 LOADK                            R3 K1 ["Expressions"]
       41 LOADK                            R4 K2 ["use"]
       42 GETUPVAL                         R5 3
       43 MOVE                             R6 R1
       44 CALL                             R5 1 -1
       45 CALL                             R2 -1 0
       46 LOADB                            R2 0
       47 FASTCALL1                        TYPEOF R1 ; [+3]
       48 MOVE                             R4 R1
       49 GETIMPORT                        R3 K13 [typeof]
       51 CALL                             R3 1 1
       52 JUMPIFNOTEQKS                    R3 K6 ["table"] ; [+12]
       54 FASTCALL2K                       RAWGET R1 K14 ; [+5]
       56 MOVE                             R4 R1
       57 LOADK                            R5 K14 ["$$store"]
       58 GETIMPORT                        R3 K16 [rawget]
       60 CALL                             R3 2 1
       61 JUMPIFNOTEQKNIL                  R3 ; [+2]
       63 LOADB                            R2 0 +1
       64 LOADB                            R2 1
       65 JUMPIFNOT                        R2 ; [+12]
       66 LOADK                            R3 K7 ["#"]
       67 FASTCALL1                        SELECT_VARARG R3 ; [+3]
       68 GETIMPORT                        R2 K9 [select]
       70 GETVARARGS                       R4 -1
       71 CALL                             R2 -1 1
       72 JUMPIFNOTEQKN                    R2 K10 [0] ; [+5]
       74 MOVE                             R2 R1
       75 MOVE                             R3 R0
       76 CALL                             R2 1 -1
       77 RETURN                           R2 -1
       78 FASTCALL1                        TYPE R1 ; [+3]
       79 MOVE                             R4 R1
       80 GETIMPORT                        R3 K4 [type]
       82 CALL                             R3 1 1
       83 JUMPIFNOTEQKS                    R3 K5 ["function"] ; [+5]
       85 MOVE                             R2 R1
       86 MOVE                             R3 R0
       87 CALL                             R2 1 1
       88 JUMP                             ; [+1]
       89 MOVE                             R2 R1
       90 LOADK                            R4 K7 ["#"]
       91 FASTCALL1                        SELECT_VARARG R4 ; [+3]
       92 GETIMPORT                        R3 K9 [select]
       94 GETVARARGS                       R5 -1
       95 CALL                             R3 -1 1
       96 LOADN                            R6 1
       97 MOVE                             R4 R3
       98 LOADN                            R5 1
       99 FORNPREP                         R4
      100 JUMPIFNOTEQKNIL                  R2 ; [+3]
      102 LOADNIL                          R7
      103 RETURN                           R7 1
      104 FASTCALL1                        SELECT_VARARG R6 ; [+4]
      105 GETIMPORT                        R7 K9 [select]
      107 MOVE                             R8 R6
      108 GETVARARGS                       R9 -1
      109 CALL                             R7 -1 1
      110 GETTABLE                         R2 R2 R7
      111 FASTCALL1                        TYPE R2 ; [+3]
      112 MOVE                             R8 R2
      113 GETIMPORT                        R7 K4 [type]
      115 CALL                             R7 1 1
      116 JUMPIFNOTEQKS                    R7 K5 ["function"] ; [+5]
      118 MOVE                             R7 R2
      119 MOVE                             R8 R0
      120 CALL                             R7 1 1
      121 MOVE                             R2 R7
      122 FORNLOOP                         R4
      123 LOADB                            R4 0
      124 FASTCALL1                        TYPEOF R2 ; [+3]
      125 MOVE                             R7 R2
      126 GETIMPORT                        R6 K13 [typeof]
      128 CALL                             R6 1 1
      129 JUMPIFNOTEQKS                    R6 K6 ["table"] ; [+12]
      131 FASTCALL2K                       RAWGET R2 K14 ; [+5]
      133 MOVE                             R7 R2
      134 LOADK                            R8 K14 ["$$store"]
      135 GETIMPORT                        R6 K16 [rawget]
      137 CALL                             R6 2 1
      138 JUMPIFNOTEQKNIL                  R6 ; [+2]
      140 LOADB                            R4 0 +1
      141 LOADB                            R4 1
      142 JUMPIFNOT                        R4 ; [+4]
      143 MOVE                             R4 R2
      144 MOVE                             R5 R0
      145 CALL                             R4 1 -1
      146 RETURN                           R4 -1
      147 RETURN                           R2 1

PROTO_17:
        0 PREPVARARGS                      1
        1 GETUPVAL                         R1 0
        2 JUMPIFNOT                        R1 ; [+19]
        3 FASTCALL1                        TYPE R0 ; [+3]
        4 MOVE                             R2 R0
        5 GETIMPORT                        R1 K1 [type]
        7 CALL                             R1 1 1
        8 JUMPIFEQKS                       R1 K2 ["function"] ; [+13]
       10 JUMPIFEQKS                       R1 K3 ["table"] ; [+11]
       12 LOADK                            R3 K4 ["#"]
       13 FASTCALL1                        SELECT_VARARG R3 ; [+3]
       14 GETIMPORT                        R2 K6 [select]
       16 GETVARARGS                       R4 -1
       17 CALL                             R2 -1 1
       18 JUMPIFNOTEQKN                    R2 K7 [0] ; [+3]
       20 LOADB                            R2 1
       21 RETURN                           R2 1
       22 FASTCALL1                        TYPE R0 ; [+3]
       23 MOVE                             R3 R0
       24 GETIMPORT                        R2 K1 [type]
       26 CALL                             R2 1 1
       27 JUMPIFNOTEQKS                    R2 K2 ["function"] ; [+4]
       29 GETUPVAL                         R2 1
       30 GETTABLE                         R1 R2 R0
       31 JUMP                             ; [+1]
       32 LOADNIL                          R1
       33 JUMPIFNOT                        R1 ; [+2]
       34 GETTABLEKS                       R0 R1 K8 ["value"]
       36 FASTCALL1                        TYPE R0 ; [+3]
       37 MOVE                             R3 R0
       38 GETIMPORT                        R2 K1 [type]
       40 CALL                             R2 1 1
       41 JUMPIFEQKS                       R2 K2 ["function"] ; [+21]
       43 LOADB                            R2 0
       44 FASTCALL1                        TYPEOF R0 ; [+3]
       45 MOVE                             R5 R0
       46 GETIMPORT                        R4 K10 [typeof]
       48 CALL                             R4 1 1
       49 JUMPIFNOTEQKS                    R4 K3 ["table"] ; [+12]
       51 FASTCALL2K                       RAWGET R0 K11 ; [+5]
       53 MOVE                             R5 R0
       54 LOADK                            R6 K11 ["$$store"]
       55 GETIMPORT                        R4 K13 [rawget]
       57 CALL                             R4 2 1
       58 JUMPIFNOTEQKNIL                  R4 ; [+2]
       60 LOADB                            R2 0 +1
       61 LOADB                            R2 1
       62 JUMPIFNOT                        R2 ; [+2]
       63 LOADB                            R2 0
       64 RETURN                           R2 1
       65 MOVE                             R2 R0
       66 LOADN                            R5 1
       67 LOADK                            R7 K4 ["#"]
       68 FASTCALL1                        SELECT_VARARG R7 ; [+3]
       69 GETIMPORT                        R6 K6 [select]
       71 GETVARARGS                       R8 -1
       72 CALL                             R6 -1 1
       73 MOVE                             R3 R6
       74 LOADN                            R4 1
       75 FORNPREP                         R3
       76 JUMPIFNOTEQKNIL                  R2 ; [+3]
       78 LOADB                            R6 1
       79 RETURN                           R6 1
       80 FASTCALL1                        TYPE R2 ; [+3]
       81 MOVE                             R7 R2
       82 GETIMPORT                        R6 K1 [type]
       84 CALL                             R6 1 1
       85 JUMPIFNOTEQKS                    R6 K3 ["table"] ; [+8]
       87 FASTCALL1                        GETMETATABLE R2 ; [+3]
       88 MOVE                             R7 R2
       89 GETIMPORT                        R6 K15 [getmetatable]
       91 CALL                             R6 1 1
       92 JUMPIFEQKNIL                     R6 ; [+3]
       94 LOADB                            R6 0
       95 RETURN                           R6 1
       96 FASTCALL1                        SELECT_VARARG R5 ; [+4]
       97 GETIMPORT                        R6 K6 [select]
       99 MOVE                             R7 R5
      100 GETVARARGS                       R8 -1
      101 CALL                             R6 -1 1
      102 GETTABLE                         R2 R2 R6
      103 FASTCALL1                        TYPE R2 ; [+3]
      104 MOVE                             R7 R2
      105 GETIMPORT                        R6 K1 [type]
      107 CALL                             R6 1 1
      108 JUMPIFNOTEQKS                    R6 K2 ["function"] ; [+8]
      110 GETUPVAL                         R7 1
      111 GETTABLE                         R6 R7 R2
      112 JUMPIF                           R6 ; [+2]
      113 LOADB                            R7 0
      114 RETURN                           R7 1
      115 GETTABLEKS                       R2 R6 K8 ["value"]
      117 FORNLOOP                         R3
      118 LOADB                            R4 0
      119 FASTCALL1                        TYPEOF R2 ; [+3]
      120 MOVE                             R7 R2
      121 GETIMPORT                        R6 K10 [typeof]
      123 CALL                             R6 1 1
      124 JUMPIFNOTEQKS                    R6 K3 ["table"] ; [+12]
      126 FASTCALL2K                       RAWGET R2 K11 ; [+5]
      128 MOVE                             R7 R2
      129 LOADK                            R8 K11 ["$$store"]
      130 GETIMPORT                        R6 K13 [rawget]
      132 CALL                             R6 2 1
      133 JUMPIFNOTEQKNIL                  R6 ; [+2]
      135 LOADB                            R4 0 +1
      136 LOADB                            R4 1
      137 NOT                              R3 R4
      138 RETURN                           R3 1

PROTO_18:
        0 GETUPVAL                         R2 0
        1 GETTABLE                         R1 R2 R0
        2 JUMPIFNOTEQKNIL                  R1 ; [+26]
        4 SETUPVAL                         R0 1
        5 GETUPVAL                         R3 2
        6 GETTABLEKS                       R3 R3 K2 ["effectCount"]
        8 ORK                              R2 R3 K1 [0]
        9 ADDK                             R1 R2 K0 [1]
       10 GETUPVAL                         R2 2
       11 SETTABLEKS                       R1 R2 K2 ["effectCount"]
       13 GETUPVAL                         R2 3
       14 SETTABLE                         R0 R2 R1
       15 GETUPVAL                         R2 4
       16 JUMPIFNOT                        R2 ; [+18]
       17 GETUPVAL                         R2 2
       18 GETTABLEKS                       R2 R2 K3 ["effectNames"]
       20 JUMPIF                           R2 ; [+5]
       21 NEWTABLE                         R2 0 0
       23 GETUPVAL                         R3 2
       24 SETTABLEKS                       R2 R3 K3 ["effectNames"]
       26 GETUPVAL                         R3 4
       27 SETTABLE                         R3 R2 R0
       28 JUMP                             ; [+6]
       29 FASTCALL1                        MATH_ABS R1 ; [+3]
       30 MOVE                             R3 R1
       31 GETIMPORT                        R2 K6 [math.abs]
       33 CALL                             R2 1 1
       34 MOVE                             R1 R2
       35 GETUPVAL                         R2 0
       36 SETTABLE                         R1 R2 R0
       37 GETUPVAL                         R2 2
       38 GETTABLEKS                       R2 R2 K7 ["firstDirty"]
       40 JUMPIFEQKNIL                     R2 ; [+6]
       42 GETUPVAL                         R2 2
       43 GETTABLEKS                       R2 R2 K7 ["firstDirty"]
       45 JUMPIFNOTLT                      R1 R2 ; [+4]
       47 GETUPVAL                         R2 2
       48 SETTABLEKS                       R1 R2 K7 ["firstDirty"]
       50 GETUPVAL                         R2 2
       51 GETTABLEKS                       R2 R2 K8 ["lastDirty"]
       53 JUMPIFEQKNIL                     R2 ; [+6]
       55 GETUPVAL                         R2 2
       56 GETTABLEKS                       R2 R2 K8 ["lastDirty"]
       58 JUMPIFNOTLT                      R2 R1 ; [+4]
       60 GETUPVAL                         R2 2
       61 SETTABLEKS                       R1 R2 K8 ["lastDirty"]
       63 GETUPVAL                         R2 2
       64 GETTABLEKS                       R2 R2 K9 ["dirty"]
       66 JUMPIF                           R2 ; [+7]
       67 GETUPVAL                         R2 2
       68 LOADB                            R3 1
       69 SETTABLEKS                       R3 R2 K9 ["dirty"]
       71 GETUPVAL                         R2 5
       72 GETUPVAL                         R3 2
       73 CALL                             R2 1 0
       74 RETURN                           R0 0

PROTO_19:
        0 GETUPVAL                         R0 0
        1 CALL                             R0 0 0
        2 GETUPVAL                         R0 1
        3 JUMPIFNOT                        R0 ; [+6]
        4 GETUPVAL                         R0 2
        5 GETTABLEKS                       R0 R0 K0 ["remove"]
        7 GETUPVAL                         R1 3
        8 GETUPVAL                         R2 1
        9 CALL                             R0 2 0
       10 RETURN                           R0 0

PROTO_20:
        0 GETUPVAL                         R4 0
        1 FASTCALL2K                       ASSERT R4 K0 ; [+4]
        3 LOADK                            R5 K0 ["blox.effect() must be called during template execution"]
        4 GETIMPORT                        R3 K2 [assert]
        6 CALL                             R3 2 0
        7 GETUPVAL                         R2 0
        8 GETTABLEKS                       R3 R2 K3 ["publish"]
       10 GETTABLEKS                       R4 R2 K4 ["effects"]
       12 JUMPIF                           R4 ; [+8]
       13 NEWTABLE                         R4 0 0
       15 SETTABLEKS                       R4 R2 K4 ["effects"]
       17 NEWTABLE                         R5 0 0
       19 SETTABLEKS                       R5 R2 K5 ["effectsDirty"]
       21 GETTABLEKS                       R5 R2 K5 ["effectsDirty"]
       23 GETTABLEKS                       R6 R2 K6 ["disposal"]
       25 LOADNIL                          R7
       26 NEWCLOSURE                       R8 P0
       27 CAPTURE                          VAL R5
       28 CAPTURE                          REF R7
       29 CAPTURE                          VAL R2
       30 CAPTURE                          REF R4
       31 CAPTURE                          VAL R1
       32 CAPTURE                          VAL R3
       33 GETUPVAL                         R9 1
       34 GETTABLEKS                       R9 R9 K7 ["PROFILE"]
       36 JUMPIFNOT                        R9 ; [+4]
       37 GETUPVAL                         R9 2
       38 GETTABLEKS                       R9 R9 K8 ["onEffectCreate"]
       40 CALL                             R9 0 0
       41 GETUPVAL                         R9 3
       42 GETTABLEKS                       R9 R9 K9 ["createEffect"]
       44 MOVE                             R10 R0
       45 MOVE                             R11 R8
       46 MOVE                             R12 R1
       47 CALL                             R9 3 1
       48 NEWCLOSURE                       R12 P1
       49 CAPTURE                          VAL R9
       50 CAPTURE                          REF R7
       51 CAPTURE                          UPVAL U4
       52 CAPTURE                          VAL R2
       53 FASTCALL2                        TABLE_INSERT R6 R12 ; [+4]
       55 MOVE                             R11 R6
       56 GETIMPORT                        R10 K12 [table.insert]
       58 CALL                             R10 2 0
       59 CLOSEUPVALS                      R4
       60 RETURN                           R0 0

PROTO_21:
        0 GETUPVAL                         R4 0
        1 FASTCALL2K                       ASSERT R4 K0 ; [+4]
        3 LOADK                            R5 K0 ["blox.createDeferredEffect() must be called during template execution"]
        4 GETIMPORT                        R3 K2 [assert]
        6 CALL                             R3 2 0
        7 GETUPVAL                         R2 0
        8 GETTABLEKS                       R5 R2 K5 ["apiUses"]
       10 ORK                              R4 R5 K4 [0]
       11 ADDK                             R3 R4 K3 [1]
       12 SETTABLEKS                       R3 R2 K5 ["apiUses"]
       14 GETTABLEKS                       R3 R2 K6 ["deferredEffects"]
       16 JUMPIF                           R3 ; [+4]
       17 NEWTABLE                         R3 0 0
       19 SETTABLEKS                       R3 R2 K6 ["deferredEffects"]
       21 GETTABLEKS                       R4 R2 K6 ["deferredEffects"]
       23 DUPTABLE                         R5 K9 [{"fn", "debugName"}]
       24 SETTABLEKS                       R0 R5 K7 ["fn"]
       26 SETTABLEKS                       R1 R5 K8 ["debugName"]
       28 FASTCALL2                        TABLE_INSERT R4 R5 ; [+3]
       30 GETIMPORT                        R3 K12 [table.insert]
       32 CALL                             R3 2 0
       33 RETURN                           R0 0

PROTO_22:
        0 GETUPVAL                         R3 0
        1 FASTCALL2K                       ASSERT R3 K0 ; [+4]
        3 LOADK                            R4 K0 ["blox.createRef() must be called during template execution"]
        4 GETIMPORT                        R2 K2 [assert]
        6 CALL                             R2 2 0
        7 GETUPVAL                         R1 0
        8 GETTABLEKS                       R4 R1 K5 ["apiUses"]
       10 ORK                              R3 R4 K4 [0]
       11 ADDK                             R2 R3 K3 [1]
       12 SETTABLEKS                       R2 R1 K5 ["apiUses"]
       14 GETTABLEKS                       R2 R1 K6 ["refSetters"]
       16 JUMPIF                           R2 ; [+4]
       17 NEWTABLE                         R2 0 0
       19 SETTABLEKS                       R2 R1 K6 ["refSetters"]
       21 GETUPVAL                         R2 1
       22 GETTABLEKS                       R2 R2 K7 ["createSignal"]
       24 LOADNIL                          R3
       25 CALL                             R2 1 2
       26 GETTABLEKS                       R4 R1 K6 ["refSetters"]
       28 SETTABLE                         R3 R4 R0
       29 RETURN                           R2 1

PROTO_23:
        0 GETUPVAL                         R2 0
        1 JUMPIFNOT                        R2 ; [+13]
        2 GETTABLEKS                       R3 R2 K0 ["refSetters"]
        4 JUMPIFNOT                        R3 ; [+7]
        5 GETTABLE                         R4 R3 R0
        6 JUMPIFNOT                        R4 ; [+5]
        7 GETTABLE                         R4 R3 R0
        8 MOVE                             R5 R1
        9 CALL                             R4 1 0
       10 LOADB                            R4 1
       11 RETURN                           R4 1
       12 GETTABLEKS                       R2 R2 K1 ["parent"]
       14 JUMPBACK                         ; [-14]
       15 GETUPVAL                         R3 1
       16 JUMPIFNOT                        R3 ; [+13]
       17 GETTABLEKS                       R4 R3 K0 ["refSetters"]
       19 JUMPIFNOT                        R4 ; [+7]
       20 GETTABLE                         R5 R4 R0
       21 JUMPIFNOT                        R5 ; [+5]
       22 GETTABLE                         R5 R4 R0
       23 MOVE                             R6 R1
       24 CALL                             R5 1 0
       25 LOADB                            R5 1
       26 RETURN                           R5 1
       27 GETTABLEKS                       R3 R3 K1 ["parent"]
       29 JUMPBACK                         ; [-14]
       30 GETUPVAL                         R4 2
       31 GETTABLEKS                       R4 R4 K2 ["warn"]
       33 LOADK                            R5 K3 ["Blox: setRef(\"%*\") called but no matching ref setter exists"]
       34 MOVE                             R7 R0
       35 NAMECALL                         R5 R5 K4 ["format"]
       37 CALL                             R5 2 1
       38 CALL                             R4 1 0
       39 LOADB                            R4 0
       40 RETURN                           R4 1

PROTO_24:
        0 GETUPVAL                         R3 0
        1 FASTCALL2K                       ASSERT R3 K0 ; [+4]
        3 LOADK                            R4 K0 ["blox.provide() must be called during template execution"]
        4 GETIMPORT                        R2 K2 [assert]
        6 CALL                             R2 2 0
        7 GETUPVAL                         R1 0
        8 GETTABLEKS                       R4 R1 K5 ["apiUses"]
       10 ORK                              R3 R4 K4 [0]
       11 ADDK                             R2 R3 K3 [1]
       12 SETTABLEKS                       R2 R1 K5 ["apiUses"]
       14 GETTABLEKS                       R2 R1 K6 ["parent"]
       16 JUMPIFNOT                        R2 ; [+13]
       17 GETTABLEKS                       R3 R2 K7 ["providers"]
       19 JUMPIFNOT                        R3 ; [+7]
       20 GETTABLE                         R4 R3 R0
       21 JUMPIFNOT                        R4 ; [+5]
       22 GETTABLEKS                       R5 R4 K8 ["getter"]
       24 GETTABLEKS                       R6 R4 K9 ["setter"]
       26 RETURN                           R5 2
       27 GETTABLEKS                       R2 R2 K6 ["parent"]
       29 JUMPBACK                         ; [-14]
       30 GETUPVAL                         R3 1
       31 GETTABLEKS                       R3 R3 K10 ["WARN_PROVIDER_MISS"]
       33 JUMPIFNOT                        R3 ; [+5]
       34 GETUPVAL                         R3 1
       35 GETTABLEKS                       R3 R3 K11 ["warn"]
       37 LOADK                            R4 K12 ["Blox: provide() found no ancestor provider; falling back to the token's defaultValue"]
       38 CALL                             R3 1 0
       39 GETUPVAL                         R3 2
       40 GETTABLEKS                       R3 R3 K13 ["createSignal"]
       42 GETTABLEKS                       R4 R0 K14 ["defaultValue"]
       44 CALL                             R3 1 -1
       45 RETURN                           R3 -1

PROTO_25:
        0 GETUPVAL                         R5 0
        1 FASTCALL2K                       ASSERT R5 K0 ; [+4]
        3 LOADK                            R6 K0 ["blox._registerProvider() must be called during template execution"]
        4 GETIMPORT                        R4 K2 [assert]
        6 CALL                             R4 2 0
        7 GETUPVAL                         R3 0
        8 GETTABLEKS                       R6 R3 K5 ["apiUses"]
       10 ORK                              R5 R6 K4 [0]
       11 ADDK                             R4 R5 K3 [1]
       12 SETTABLEKS                       R4 R3 K5 ["apiUses"]
       14 GETTABLEKS                       R4 R3 K6 ["providers"]
       16 JUMPIF                           R4 ; [+4]
       17 NEWTABLE                         R4 0 0
       19 SETTABLEKS                       R4 R3 K6 ["providers"]
       21 GETTABLEKS                       R4 R3 K6 ["providers"]
       23 DUPTABLE                         R5 K9 [{"getter", "setter"}]
       24 SETTABLEKS                       R1 R5 K7 ["getter"]
       26 SETTABLEKS                       R2 R5 K8 ["setter"]
       28 SETTABLE                         R5 R4 R0
       29 RETURN                           R0 0

PROTO_26:
        0 GETUPVAL                         R3 0
        1 FASTCALL2K                       ASSERT R3 K0 ; [+4]
        3 LOADK                            R4 K0 ["blox.getChild() must be called during template execution"]
        4 GETIMPORT                        R2 K2 [assert]
        6 CALL                             R2 2 0
        7 GETUPVAL                         R1 0
        8 GETTABLEKS                       R2 R1 K3 ["children"]
       10 JUMPIFNOT                        R2 ; [+20]
       11 MOVE                             R3 R2
       12 LOADNIL                          R4
       13 LOADNIL                          R5
       14 FORGPREP                         R3
       15 FASTCALL1                        TYPEOF R7 ; [+3]
       16 MOVE                             R9 R7
       17 GETIMPORT                        R8 K5 [typeof]
       19 CALL                             R8 1 1
       20 JUMPIFNOTEQKS                    R8 K6 ["Instance"] ; [+6]
       22 GETTABLEKS                       R8 R7 K7 ["Name"]
       24 JUMPIFNOTEQ                      R8 R0 ; [+2]
       26 RETURN                           R7 1
       27 FORGLOOP                         R3 2 ; [-13]
       29 LOADNIL                          R3
       30 RETURN                           R3 1
       31 GETTABLEKS                       R3 R1 K8 ["host"]
       33 JUMPIFNOT                        R3 ; [+5]
       34 MOVE                             R6 R0
       35 NAMECALL                         R4 R3 K9 ["FindFirstChild"]
       37 CALL                             R4 2 1
       38 RETURN                           R4 1
       39 LOADNIL                          R4
       40 RETURN                           R4 1

PROTO_27:
        0 GETUPVAL                         R2 0
        1 FASTCALL2K                       ASSERT R2 K0 ; [+4]
        3 LOADK                            R3 K0 ["blox.publish() must be called during template execution"]
        4 GETIMPORT                        R1 K2 [assert]
        6 CALL                             R1 2 0
        7 GETUPVAL                         R1 0
        8 MOVE                             R2 R0
        9 CALL                             R1 1 0
       10 RETURN                           R0 0

PROTO_28:
        0 GETUPVAL                         R2 0
        1 FASTCALL2K                       ASSERT R2 K0 ; [+4]
        3 LOADK                            R3 K0 ["blox.getOrder() must be called during template execution"]
        4 GETIMPORT                        R1 K2 [assert]
        6 CALL                             R1 2 0
        7 GETUPVAL                         R0 0
        8 GETTABLEKS                       R0 R0 K3 ["childOrder"]
       10 RETURN                           R0 1

PROTO_29:
        0 GETUPVAL                         R2 0
        1 FASTCALL2K                       ASSERT R2 K0 ; [+4]
        3 LOADK                            R3 K0 ["blox.host() must be called during template execution"]
        4 GETIMPORT                        R1 K2 [assert]
        6 CALL                             R1 2 0
        7 GETUPVAL                         R0 0
        8 GETTABLEKS                       R0 R0 K3 ["host"]
       10 RETURN                           R0 1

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
       16 GETTABLEKS                       R3 R0 K5 ["state"]
       18 GETTABLEKS                       R3 R3 K7 ["FastSignals"]
       20 CALL                             R2 1 1
       21 GETIMPORT                        R3 K4 [require]
       23 GETTABLEKS                       R4 R0 K8 ["util"]
       25 GETTABLEKS                       R4 R4 K9 ["Color"]
       27 CALL                             R3 1 1
       28 GETIMPORT                        R4 K4 [require]
       30 GETTABLEKS                       R5 R0 K10 ["Debug"]
       32 CALL                             R4 1 1
       33 GETIMPORT                        R5 K4 [require]
       35 GETTABLEKS                       R6 R0 K8 ["util"]
       37 GETTABLEKS                       R6 R6 K11 ["pretty"]
       39 CALL                             R5 1 1
       40 GETIMPORT                        R6 K4 [require]
       42 GETTABLEKS                       R7 R0 K5 ["state"]
       44 GETTABLEKS                       R7 R7 K12 ["StoreMatchers"]
       46 CALL                             R6 1 1
       47 GETIMPORT                        R7 K4 [require]
       49 GETTABLEKS                       R8 R0 K5 ["state"]
       51 GETTABLEKS                       R8 R8 K13 ["createStore"]
       53 CALL                             R7 1 1
       54 GETIMPORT                        R8 K4 [require]
       56 GETTABLEKS                       R9 R0 K14 ["imperative"]
       58 GETTABLEKS                       R9 R9 K15 ["EffectRegistry"]
       60 CALL                             R8 1 1
       61 GETIMPORT                        R9 K4 [require]
       63 GETTABLEKS                       R10 R0 K16 ["monitor"]
       65 GETTABLEKS                       R10 R10 K17 ["Profiler"]
       67 CALL                             R9 1 1
       68 LOADNIL                          R10
       69 LOADNIL                          R11
       70 LOADNIL                          R12
       71 NEWCLOSURE                       R13 P0
       72 CAPTURE                          REF R10
       73 DUPCLOSURE                       R14 K18 [PROTO_1]
       74 DUPCLOSURE                       R15 K19 [PROTO_2]
       75 NEWCLOSURE                       R16 P3
       76 CAPTURE                          REF R10
       77 CAPTURE                          REF R11
       78 NEWCLOSURE                       R17 P4
       79 CAPTURE                          REF R10
       80 CAPTURE                          REF R11
       81 NEWCLOSURE                       R18 P5
       82 CAPTURE                          REF R10
       83 CAPTURE                          REF R11
       84 NEWCLOSURE                       R19 P6
       85 CAPTURE                          REF R12
       86 NEWCLOSURE                       R20 P7
       87 CAPTURE                          REF R12
       88 DUPTABLE                         R21 K44 [{"setContext", "restoreContext", "getContext", "setImperativeContext", "restoreImperativeContext", "source", "batch", "store", "isCallable", "isStore", "log", "lighten", "darken", "hueRotate", "all", "deep", "filter", "find", "findIndex", "first", "last", "length", "select", "where"}]
       89 SETTABLEKS                       R16 R21 K20 ["setContext"]
       91 SETTABLEKS                       R17 R21 K21 ["restoreContext"]
       93 SETTABLEKS                       R18 R21 K22 ["getContext"]
       95 SETTABLEKS                       R19 R21 K23 ["setImperativeContext"]
       97 SETTABLEKS                       R20 R21 K24 ["restoreImperativeContext"]
       99 GETTABLEKS                       R22 R2 K45 ["createSignal"]
      101 SETTABLEKS                       R22 R21 K25 ["source"]
      103 GETTABLEKS                       R22 R2 K26 ["batch"]
      105 SETTABLEKS                       R22 R21 K26 ["batch"]
      107 SETTABLEKS                       R7 R21 K27 ["store"]
      109 GETTABLEKS                       R22 R1 K28 ["isCallable"]
      111 SETTABLEKS                       R22 R21 K28 ["isCallable"]
      113 SETTABLEKS                       R15 R21 K29 ["isStore"]
      115 GETTABLEKS                       R22 R4 K30 ["log"]
      117 SETTABLEKS                       R22 R21 K30 ["log"]
      119 GETTABLEKS                       R22 R3 K31 ["lighten"]
      121 SETTABLEKS                       R22 R21 K31 ["lighten"]
      123 GETTABLEKS                       R22 R3 K32 ["darken"]
      125 SETTABLEKS                       R22 R21 K32 ["darken"]
      127 GETTABLEKS                       R22 R3 K33 ["hueRotate"]
      129 SETTABLEKS                       R22 R21 K33 ["hueRotate"]
      131 GETTABLEKS                       R22 R6 K34 ["all"]
      133 SETTABLEKS                       R22 R21 K34 ["all"]
      135 GETTABLEKS                       R22 R6 K35 ["deep"]
      137 SETTABLEKS                       R22 R21 K35 ["deep"]
      139 GETTABLEKS                       R22 R6 K36 ["filter"]
      141 SETTABLEKS                       R22 R21 K36 ["filter"]
      143 GETTABLEKS                       R22 R6 K37 ["find"]
      145 SETTABLEKS                       R22 R21 K37 ["find"]
      147 GETTABLEKS                       R22 R6 K38 ["findIndex"]
      149 SETTABLEKS                       R22 R21 K38 ["findIndex"]
      151 GETTABLEKS                       R22 R6 K39 ["first"]
      153 SETTABLEKS                       R22 R21 K39 ["first"]
      155 GETTABLEKS                       R22 R6 K40 ["last"]
      157 SETTABLEKS                       R22 R21 K40 ["last"]
      159 GETTABLEKS                       R22 R6 K41 ["length"]
      161 SETTABLEKS                       R22 R21 K41 ["length"]
      163 GETTABLEKS                       R22 R6 K42 ["select"]
      165 SETTABLEKS                       R22 R21 K42 ["select"]
      167 GETTABLEKS                       R22 R6 K43 ["where"]
      169 SETTABLEKS                       R22 R21 K43 ["where"]
      171 NEWTABLE                         R23 0 0
      173 DUPTABLE                         R24 K48 [{["__mode"] = "k"}]
      174 FASTCALL2                        SETMETATABLE R23 R24 ; [+3]
      176 GETIMPORT                        R22 K50 [setmetatable]
      178 CALL                             R22 2 1
      179 LOADB                            R23 0
      180 NEWTABLE                         R24 0 0
      182 NEWCLOSURE                       R25 P8
      183 CAPTURE                          REF R23
      184 CAPTURE                          VAL R24
      185 NEWCLOSURE                       R26 P9
      186 CAPTURE                          REF R23
      187 CAPTURE                          VAL R25
      188 CAPTURE                          VAL R22
      189 DUPCLOSURE                       R27 K51 [PROTO_11]
      190 CAPTURE                          VAL R22
      191 SETTABLEKS                       R27 R21 K52 ["isConstGetter"]
      193 DUPCLOSURE                       R27 K53 [PROTO_12]
      194 CAPTURE                          VAL R4
      195 CAPTURE                          VAL R26
      196 CAPTURE                          VAL R9
      197 CAPTURE                          VAL R1
      198 SETTABLEKS                       R27 R21 K54 ["memo"]
      200 DUPCLOSURE                       R28 K55 [PROTO_13]
      201 SETTABLEKS                       R28 R21 K56 ["shallowEquals"]
      203 DUPCLOSURE                       R28 K57 [PROTO_14]
      204 CAPTURE                          VAL R4
      205 CAPTURE                          VAL R5
      206 CAPTURE                          VAL R1
      207 SETTABLEKS                       R28 R21 K58 ["peek"]
      209 GETTABLEKS                       R28 R4 K59 ["FAST_READS"]
      211 GETTABLEKS                       R29 R4 K60 ["VERBOSE_EXPRESSIONS"]
      213 GETTABLEKS                       R30 R4 K61 ["onFlagChange"]
      215 NEWCLOSURE                       R31 P14
      216 CAPTURE                          REF R28
      217 CAPTURE                          REF R29
      218 CAPTURE                          VAL R30
      219 SETTABLEKS                       R31 R4 K61 ["onFlagChange"]
      221 NEWCLOSURE                       R30 P15
      222 CAPTURE                          REF R28
      223 CAPTURE                          REF R29
      224 CAPTURE                          VAL R4
      225 CAPTURE                          VAL R5
      226 SETTABLEKS                       R30 R21 K62 ["use"]
      228 NEWCLOSURE                       R30 P16
      229 CAPTURE                          REF R28
      230 CAPTURE                          VAL R22
      231 SETTABLEKS                       R30 R21 K63 ["isStaticRead"]
      233 NEWCLOSURE                       R30 P17
      234 CAPTURE                          REF R10
      235 CAPTURE                          VAL R4
      236 CAPTURE                          VAL R9
      237 CAPTURE                          VAL R1
      238 CAPTURE                          VAL R8
      239 SETTABLEKS                       R30 R21 K64 ["effect"]
      241 NEWCLOSURE                       R30 P18
      242 CAPTURE                          REF R10
      243 SETTABLEKS                       R30 R21 K65 ["createDeferredEffect"]
      245 NEWCLOSURE                       R30 P19
      246 CAPTURE                          REF R10
      247 CAPTURE                          VAL R1
      248 SETTABLEKS                       R30 R21 K66 ["createRef"]
      250 NEWCLOSURE                       R30 P20
      251 CAPTURE                          REF R12
      252 CAPTURE                          REF R10
      253 CAPTURE                          VAL R4
      254 SETTABLEKS                       R30 R21 K67 ["setRef"]
      256 NEWCLOSURE                       R30 P21
      257 CAPTURE                          REF R10
      258 CAPTURE                          VAL R4
      259 CAPTURE                          VAL R1
      260 SETTABLEKS                       R30 R21 K68 ["provide"]
      262 NEWCLOSURE                       R30 P22
      263 CAPTURE                          REF R10
      264 SETTABLEKS                       R30 R21 K69 ["_registerProvider"]
      266 NEWCLOSURE                       R30 P23
      267 CAPTURE                          REF R10
      268 SETTABLEKS                       R30 R21 K70 ["getChild"]
      270 NEWCLOSURE                       R30 P24
      271 CAPTURE                          REF R11
      272 SETTABLEKS                       R30 R21 K71 ["publish"]
      274 NEWCLOSURE                       R30 P25
      275 CAPTURE                          REF R10
      276 SETTABLEKS                       R30 R21 K72 ["getOrder"]
      278 NEWCLOSURE                       R30 P26
      279 CAPTURE                          REF R10
      280 SETTABLEKS                       R30 R21 K73 ["host"]
      282 CLOSEUPVALS                      R10
      283 RETURN                           R21 1
