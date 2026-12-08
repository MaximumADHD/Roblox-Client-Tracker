PROTO_0:
        0 MOVE                             R2 R0
        1 MOVE                             R3 R1
        2 LOADNIL                          R4
        3 LOADNIL                          R5
        4 FORGPREP                         R3
        5 FASTCALL1                        TYPE R2 ; [+3]
        6 MOVE                             R9 R2
        7 GETIMPORT                        R8 K1 [type]
        9 CALL                             R8 1 1
       10 JUMPIFNOTEQKS                    R8 K2 ["table"] ; [+4]
       12 GETTABLE                         R8 R2 R7
       13 JUMPIFNOTEQKNIL                  R8 ; [+4]
       15 LOADB                            R8 0
       16 LOADNIL                          R9
       17 RETURN                           R8 2
       18 GETTABLE                         R2 R2 R7
       19 FORGLOOP                         R3 2 ; [-15]
       21 LOADB                            R3 1
       22 MOVE                             R4 R2
       23 RETURN                           R3 2

PROTO_1:
        0 FASTCALL1                        TYPE R0 ; [+3]
        1 MOVE                             R3 R0
        2 GETIMPORT                        R2 K1 [type]
        4 CALL                             R2 1 1
        5 JUMPIFNOTEQKS                    R2 K2 ["table"] ; [+8]
        7 FASTCALL1                        TYPE R1 ; [+3]
        8 MOVE                             R3 R1
        9 GETIMPORT                        R2 K1 [type]
       11 CALL                             R2 1 1
       12 JUMPIFEQKS                       R2 K2 ["table"] ; [+2]
       14 RETURN                           R1 1
       15 GETIMPORT                        R2 K4 [table.clone]
       17 MOVE                             R3 R0
       18 CALL                             R2 1 1
       19 MOVE                             R3 R1
       20 LOADNIL                          R4
       21 LOADNIL                          R5
       22 FORGPREP                         R3
       23 GETUPVAL                         R8 0
       24 GETTABLE                         R9 R0 R6
       25 MOVE                             R10 R7
       26 CALL                             R8 2 1
       27 SETTABLE                         R8 R2 R6
       28 FORGLOOP                         R3 2 ; [-6]
       30 RETURN                           R2 1

PROTO_2:
        0 LENGTH                           R2 R1
        1 JUMPIFNOTEQKN                    R2 K0 [0] ; [+3]
        3 LOADNIL                          R2
        4 RETURN                           R2 1
        5 GETTABLEN                        R2 R1 1
        6 NEWTABLE                         R3 0 0
        8 LOADN                            R6 2
        9 LENGTH                           R4 R1
       10 LOADN                            R5 1
       11 FORNPREP                         R4
       12 GETTABLE                         R9 R1 R6
       13 FASTCALL2                        TABLE_INSERT R3 R9 ; [+4]
       15 MOVE                             R8 R3
       16 GETIMPORT                        R7 K3 [table.insert]
       18 CALL                             R7 2 0
       19 FORNLOOP                         R4
       20 JUMPIFNOTEQKS                    R2 K4 ["data"] ; [+93]
       22 GETTABLEKS                       R4 R0 K5 ["staged"]
       24 JUMPIFEQKNIL                     R4 ; [+60]
       26 GETTABLEKS                       R6 R0 K5 ["staged"]
       28 MOVE                             R7 R6
       29 MOVE                             R8 R3
       30 LOADNIL                          R9
       31 LOADNIL                          R10
       32 FORGPREP                         R8
       33 FASTCALL1                        TYPE R7 ; [+3]
       34 MOVE                             R14 R7
       35 GETIMPORT                        R13 K7 [type]
       37 CALL                             R13 1 1
       38 JUMPIFNOTEQKS                    R13 K1 ["table"] ; [+4]
       40 GETTABLE                         R13 R7 R12
       41 JUMPIFNOTEQKNIL                  R13 ; [+4]
       43 LOADB                            R4 0
       44 LOADNIL                          R5
       45 JUMP                             ; [+5]
       46 GETTABLE                         R7 R7 R12
       47 FORGLOOP                         R8 2 ; [-15]
       49 LOADB                            R4 1
       50 MOVE                             R5 R7
       51 JUMPIFNOT                        R4 ; [+33]
       52 GETTABLEKS                       R8 R0 K4 ["data"]
       54 JUMPIF                           R8 ; [+2]
       55 NEWTABLE                         R8 0 0
       57 MOVE                             R9 R8
       58 MOVE                             R10 R3
       59 LOADNIL                          R11
       60 LOADNIL                          R12
       61 FORGPREP                         R10
       62 FASTCALL1                        TYPE R9 ; [+3]
       63 MOVE                             R16 R9
       64 GETIMPORT                        R15 K7 [type]
       66 CALL                             R15 1 1
       67 JUMPIFNOTEQKS                    R15 K1 ["table"] ; [+4]
       69 GETTABLE                         R15 R9 R14
       70 JUMPIFNOTEQKNIL                  R15 ; [+4]
       72 LOADB                            R6 0
       73 LOADNIL                          R7
       74 JUMP                             ; [+5]
       75 GETTABLE                         R9 R9 R14
       76 FORGLOOP                         R10 2 ; [-15]
       78 LOADB                            R6 1
       79 MOVE                             R7 R9
       80 GETUPVAL                         R8 0
       81 MOVE                             R9 R7
       82 MOVE                             R10 R5
       83 CALL                             R8 2 1
       84 RETURN                           R8 1
       85 GETTABLEKS                       R6 R0 K4 ["data"]
       87 JUMPIF                           R6 ; [+2]
       88 NEWTABLE                         R6 0 0
       90 MOVE                             R7 R6
       91 MOVE                             R8 R3
       92 LOADNIL                          R9
       93 LOADNIL                          R10
       94 FORGPREP                         R8
       95 FASTCALL1                        TYPE R7 ; [+3]
       96 MOVE                             R14 R7
       97 GETIMPORT                        R13 K7 [type]
       99 CALL                             R13 1 1
      100 JUMPIFNOTEQKS                    R13 K1 ["table"] ; [+4]
      102 GETTABLE                         R13 R7 R12
      103 JUMPIFNOTEQKNIL                  R13 ; [+4]
      105 LOADB                            R4 0
      106 LOADNIL                          R5
      107 RETURN                           R5 1
      108 GETTABLE                         R7 R7 R12
      109 FORGLOOP                         R8 2 ; [-15]
      111 LOADB                            R4 1
      112 MOVE                             R5 R7
      113 RETURN                           R5 1
      114 JUMPIFNOTEQKS                    R2 K8 ["saved"] ; [+30]
      116 GETTABLEKS                       R6 R0 K8 ["saved"]
      118 JUMPIF                           R6 ; [+2]
      119 NEWTABLE                         R6 0 0
      121 MOVE                             R7 R6
      122 MOVE                             R8 R3
      123 LOADNIL                          R9
      124 LOADNIL                          R10
      125 FORGPREP                         R8
      126 FASTCALL1                        TYPE R7 ; [+3]
      127 MOVE                             R14 R7
      128 GETIMPORT                        R13 K7 [type]
      130 CALL                             R13 1 1
      131 JUMPIFNOTEQKS                    R13 K1 ["table"] ; [+4]
      133 GETTABLE                         R13 R7 R12
      134 JUMPIFNOTEQKNIL                  R13 ; [+4]
      136 LOADB                            R4 0
      137 LOADNIL                          R5
      138 RETURN                           R5 1
      139 GETTABLE                         R7 R7 R12
      140 FORGLOOP                         R8 2 ; [-15]
      142 LOADB                            R4 1
      143 MOVE                             R5 R7
      144 RETURN                           R5 1
      145 GETTABLE                         R4 R0 R2
      146 MOVE                             R7 R4
      147 JUMPIF                           R7 ; [+2]
      148 NEWTABLE                         R7 0 0
      150 MOVE                             R8 R7
      151 MOVE                             R9 R3
      152 LOADNIL                          R10
      153 LOADNIL                          R11
      154 FORGPREP                         R9
      155 FASTCALL1                        TYPE R8 ; [+3]
      156 MOVE                             R15 R8
      157 GETIMPORT                        R14 K7 [type]
      159 CALL                             R14 1 1
      160 JUMPIFNOTEQKS                    R14 K1 ["table"] ; [+4]
      162 GETTABLE                         R14 R8 R13
      163 JUMPIFNOTEQKNIL                  R14 ; [+4]
      165 LOADB                            R5 0
      166 LOADNIL                          R6
      167 RETURN                           R6 1
      168 GETTABLE                         R8 R8 R13
      169 FORGLOOP                         R9 2 ; [-15]
      171 LOADB                            R5 1
      172 MOVE                             R6 R8
      173 RETURN                           R6 1

PROTO_3:
        0 NEWTABLE                         R1 0 0
        2 MOVE                             R2 R0
        3 FASTCALL1                        TYPE R2 ; [+3]
        4 MOVE                             R4 R2
        5 GETIMPORT                        R3 K1 [type]
        7 CALL                             R3 1 1
        8 JUMPIFNOTEQKS                    R3 K2 ["table"] ; [+57]
       10 GETTABLEKS                       R3 R2 K3 ["kind"]
       12 JUMPIFNOTEQKS                    R3 K4 ["member"] ; [+23]
       14 GETTABLEKS                       R4 R2 K5 ["value"]
       16 FASTCALL1                        TYPE R4 ; [+2]
       17 GETIMPORT                        R3 K1 [type]
       19 CALL                             R3 1 1
       20 JUMPIFEQKS                       R3 K6 ["string"] ; [+3]
       22 LOADNIL                          R3
       23 RETURN                           R3 1
       24 LOADN                            R5 1
       25 GETTABLEKS                       R6 R2 K5 ["value"]
       27 FASTCALL3                        TABLE_INSERT R1 R5 R6
       29 MOVE                             R4 R1
       30 GETIMPORT                        R3 K8 [table.insert]
       32 CALL                             R3 3 0
       33 GETTABLEKS                       R2 R2 K9 ["base"]
       35 JUMP                             ; [+29]
       36 GETTABLEKS                       R3 R2 K3 ["kind"]
       38 JUMPIFNOTEQKS                    R3 K10 ["ref"] ; [+24]
       40 GETTABLEKS                       R3 R2 K11 ["path"]
       42 JUMPIFEQKNIL                     R3 ; [+4]
       44 LENGTH                           R4 R3
       45 JUMPIFNOTEQKN                    R4 K12 [0] ; [+3]
       47 LOADNIL                          R4
       48 RETURN                           R4 1
       49 LENGTH                           R6 R3
       50 LOADN                            R4 1
       51 LOADN                            R5 -1
       52 FORNPREP                         R4
       53 LOADN                            R9 1
       54 GETTABLE                         R10 R3 R6
       55 FASTCALL3                        TABLE_INSERT R1 R9 R10
       57 MOVE                             R8 R1
       58 GETIMPORT                        R7 K8 [table.insert]
       60 CALL                             R7 3 0
       61 FORNLOOP                         R4
       62 RETURN                           R1 1
       63 LOADNIL                          R3
       64 RETURN                           R3 1
       65 JUMPBACK                         ; [-63]
       66 LOADNIL                          R3
       67 RETURN                           R3 1

PROTO_4:
        0 FASTCALL1                        MATH_FLOOR R0 ; [+3]
        1 MOVE                             R2 R0
        2 GETIMPORT                        R1 K2 [math.floor]
        4 CALL                             R1 1 1
        5 RETURN                           R1 1

PROTO_5:
        0 FASTCALL1                        TYPE R0 ; [+3]
        1 MOVE                             R3 R0
        2 GETIMPORT                        R2 K1 [type]
        4 CALL                             R2 1 1
        5 JUMPIFEQKS                       R2 K2 ["table"] ; [+3]
        7 LOADB                            R2 0
        8 RETURN                           R2 1
        9 MOVE                             R2 R0
       10 LOADNIL                          R3
       11 LOADNIL                          R4
       12 FORGPREP                         R2
       13 JUMPIFNOTEQ                      R6 R1 ; [+3]
       15 LOADB                            R7 1
       16 RETURN                           R7 1
       17 FORGLOOP                         R2 2 ; [-5]
       19 LOADB                            R2 0
       20 RETURN                           R2 1

PROTO_6:
        0 FASTCALL1                        TYPE R0 ; [+3]
        1 MOVE                             R3 R0
        2 GETIMPORT                        R2 K1 [type]
        4 CALL                             R2 1 1
        5 JUMPIFNOTEQKS                    R2 K2 ["table"] ; [+8]
        7 FASTCALL1                        TYPE R1 ; [+3]
        8 MOVE                             R3 R1
        9 GETIMPORT                        R2 K1 [type]
       11 CALL                             R2 1 1
       12 JUMPIFEQKS                       R2 K3 ["string"] ; [+3]
       14 LOADB                            R2 0
       15 RETURN                           R2 1
       16 MOVE                             R2 R0
       17 LOADNIL                          R3
       18 LOADNIL                          R4
       19 FORGPREP                         R2
       20 FASTCALL1                        TYPE R6 ; [+3]
       21 MOVE                             R8 R6
       22 GETIMPORT                        R7 K1 [type]
       24 CALL                             R7 1 1
       25 JUMPIFNOTEQKS                    R7 K2 ["table"] ; [+22]
       27 GETTABLEKS                       R7 R6 K4 ["contains"]
       29 JUMPIFNOTEQKB                    R7 TRUE ; [+18]
       31 GETTABLEKS                       R8 R6 K5 ["name"]
       33 FASTCALL1                        TYPE R8 ; [+2]
       34 GETIMPORT                        R7 K1 [type]
       36 CALL                             R7 1 1
       37 JUMPIFNOTEQKS                    R7 K3 ["string"] ; [+10]
       39 GETIMPORT                        R7 K7 [string.lower]
       41 GETTABLEKS                       R8 R6 K5 ["name"]
       43 CALL                             R7 1 1
       44 JUMPIFNOTEQ                      R7 R1 ; [+3]
       46 LOADB                            R7 1
       47 RETURN                           R7 1
       48 FORGLOOP                         R2 2 ; [-29]
       50 LOADB                            R2 0
       51 RETURN                           R2 1

PROTO_7:
        0 NEWTABLE                         R2 0 0
        2 FASTCALL1                        TYPE R1 ; [+3]
        3 MOVE                             R4 R1
        4 GETIMPORT                        R3 K1 [type]
        6 CALL                             R3 1 1
        7 JUMPIFNOTEQKS                    R3 K2 ["table"] ; [+9]
        9 MOVE                             R3 R1
       10 LOADNIL                          R4
       11 LOADNIL                          R5
       12 FORGPREP                         R3
       13 LOADB                            R8 1
       14 SETTABLE                         R8 R2 R7
       15 FORGLOOP                         R3 2 ; [-3]
       17 NEWTABLE                         R3 0 0
       19 FASTCALL1                        TYPE R0 ; [+3]
       20 MOVE                             R5 R0
       21 GETIMPORT                        R4 K1 [type]
       23 CALL                             R4 1 1
       24 JUMPIFNOTEQKS                    R4 K2 ["table"] ; [+16]
       26 MOVE                             R4 R0
       27 LOADNIL                          R5
       28 LOADNIL                          R6
       29 FORGPREP                         R4
       30 GETTABLE                         R9 R2 R8
       31 JUMPIF                           R9 ; [+7]
       32 FASTCALL2                        TABLE_INSERT R3 R8 ; [+5]
       34 MOVE                             R10 R3
       35 MOVE                             R11 R8
       36 GETIMPORT                        R9 K4 [table.insert]
       38 CALL                             R9 2 0
       39 FORGLOOP                         R4 2 ; [-10]
       41 RETURN                           R3 1

PROTO_8:
        0 FASTCALL1                        TYPE R0 ; [+3]
        1 MOVE                             R4 R0
        2 GETIMPORT                        R3 K1 [type]
        4 CALL                             R3 1 1
        5 JUMPIFNOTEQKS                    R3 K2 ["table"] ; [+6]
        7 GETIMPORT                        R2 K4 [table.clone]
        9 MOVE                             R3 R0
       10 CALL                             R2 1 1
       11 JUMP                             ; [+2]
       12 NEWTABLE                         R2 0 0
       14 MOVE                             R3 R2
       15 LOADNIL                          R4
       16 LOADNIL                          R5
       17 FORGPREP                         R3
       18 JUMPIFNOTEQ                      R7 R1 ; [+2]
       20 RETURN                           R2 1
       21 FORGLOOP                         R3 2 ; [-4]
       23 FASTCALL2                        TABLE_INSERT R2 R1 ; [+5]
       25 MOVE                             R4 R2
       26 MOVE                             R5 R1
       27 GETIMPORT                        R3 K6 [table.insert]
       29 CALL                             R3 2 0
       30 RETURN                           R2 1

PROTO_9:
        0 NEWTABLE                         R2 0 0
        2 FASTCALL1                        TYPE R0 ; [+3]
        3 MOVE                             R4 R0
        4 GETIMPORT                        R3 K1 [type]
        6 CALL                             R3 1 1
        7 JUMPIFEQKS                       R3 K2 ["table"] ; [+2]
        9 RETURN                           R2 1
       10 FASTCALL1                        TYPE R1 ; [+3]
       11 MOVE                             R4 R1
       12 GETIMPORT                        R3 K1 [type]
       14 CALL                             R3 1 1
       15 JUMPIFNOTEQKS                    R3 K3 ["string"] ; [+19]
       17 MOVE                             R3 R0
       18 LOADNIL                          R4
       19 LOADNIL                          R5
       20 FORGPREP                         R3
       21 FASTCALL1                        TYPE R7 ; [+3]
       22 MOVE                             R10 R7
       23 GETIMPORT                        R9 K1 [type]
       25 CALL                             R9 1 1
       26 JUMPIFNOTEQKS                    R9 K2 ["table"] ; [+3]
       28 GETTABLE                         R8 R7 R1
       29 JUMP                             ; [+1]
       30 LOADNIL                          R8
       31 SETTABLE                         R8 R2 R6
       32 FORGLOOP                         R3 2 ; [-12]
       34 RETURN                           R2 1
       35 FASTCALL1                        TYPE R1 ; [+3]
       36 MOVE                             R4 R1
       37 GETIMPORT                        R3 K1 [type]
       39 CALL                             R3 1 1
       40 JUMPIFNOTEQKS                    R3 K4 ["function"] ; [+12]
       42 MOVE                             R3 R0
       43 LOADNIL                          R4
       44 LOADNIL                          R5
       45 FORGPREP                         R3
       46 MOVE                             R8 R1
       47 MOVE                             R9 R7
       48 MOVE                             R10 R6
       49 CALL                             R8 2 1
       50 SETTABLE                         R8 R2 R6
       51 FORGLOOP                         R3 2 ; [-6]
       53 RETURN                           R2 1

PROTO_10:
        0 FASTCALL1                        TYPE R0 ; [+3]
        1 MOVE                             R4 R0
        2 GETIMPORT                        R3 K1 [type]
        4 CALL                             R3 1 1
        5 JUMPIFNOTEQKS                    R3 K2 ["table"] ; [+6]
        7 GETTABLE                         R2 R0 R1
        8 JUMPIF                           R2 ; [+5]
        9 NEWTABLE                         R2 0 0
       11 RETURN                           R2 1
       12 NEWTABLE                         R2 0 0
       14 RETURN                           R2 1

PROTO_11:
        0 FASTCALL1                        TYPE R0 ; [+3]
        1 MOVE                             R2 R0
        2 GETIMPORT                        R1 K1 [type]
        4 CALL                             R1 1 1
        5 JUMPIFNOTEQKS                    R1 K2 ["table"] ; [+9]
        7 GETTABLEKS                       R1 R0 K3 ["kind"]
        9 JUMPIFNOTEQKS                    R1 K4 ["ref"] ; [+5]
       11 GETTABLEKS                       R1 R0 K5 ["path"]
       13 JUMPIFNOTEQKNIL                  R1 ; [+3]
       15 LOADNIL                          R1
       16 RETURN                           R1 1
       17 GETTABLEKS                       R2 R0 K5 ["path"]
       19 GETTABLEKS                       R4 R0 K5 ["path"]
       21 LENGTH                           R3 R4
       22 GETTABLE                         R1 R2 R3
       23 RETURN                           R1 1

PROTO_12:
        0 FASTCALL1                        TYPE R0 ; [+3]
        1 MOVE                             R2 R0
        2 GETIMPORT                        R1 K1 [type]
        4 CALL                             R1 1 1
        5 JUMPIFNOTEQKS                    R1 K2 ["table"] ; [+9]
        7 GETTABLEKS                       R2 R0 K3 ["ref"]
        9 FASTCALL1                        TYPE R2 ; [+2]
       10 GETIMPORT                        R1 K1 [type]
       12 CALL                             R1 1 1
       13 JUMPIFEQKS                       R1 K4 ["string"] ; [+3]
       15 LOADB                            R1 0
       16 RETURN                           R1 1
       17 MOVE                             R1 R0
       18 LOADNIL                          R2
       19 LOADNIL                          R3
       20 FORGPREP                         R1
       21 JUMPIFEQKS                       R4 K3 ["ref"] ; [+3]
       23 LOADB                            R6 0
       24 RETURN                           R6 1
       25 FORGLOOP                         R1 1 ; [-5]
       27 LOADB                            R1 1
       28 RETURN                           R1 1

PROTO_13:
        0 FASTCALL1                        TYPE R0 ; [+3]
        1 MOVE                             R4 R0
        2 GETIMPORT                        R3 K1 [type]
        4 CALL                             R3 1 1
        5 JUMPIFNOTEQKS                    R3 K2 ["table"] ; [+9]
        7 GETTABLEKS                       R4 R0 K3 ["ref"]
        9 FASTCALL1                        TYPE R4 ; [+2]
       10 GETIMPORT                        R3 K1 [type]
       12 CALL                             R3 1 1
       13 JUMPIFEQKS                       R3 K4 ["string"] ; [+3]
       15 LOADB                            R2 0
       16 JUMP                             ; [+11]
       17 MOVE                             R3 R0
       18 LOADNIL                          R4
       19 LOADNIL                          R5
       20 FORGPREP                         R3
       21 JUMPIFEQKS                       R6 K3 ["ref"] ; [+3]
       23 LOADB                            R2 0
       24 JUMP                             ; [+3]
       25 FORGLOOP                         R3 1 ; [-5]
       27 LOADB                            R2 1
       28 JUMPIFNOT                        R2 ; [+12]
       29 GETUPVAL                         R2 0
       30 GETTABLEKS                       R2 R2 K5 ["readPath"]
       32 MOVE                             R3 R1
       33 GETIMPORT                        R4 K7 [string.split]
       35 GETTABLEKS                       R5 R0 K3 ["ref"]
       37 LOADK                            R6 K8 ["."]
       38 CALL                             R4 2 -1
       39 CALL                             R2 -1 -1
       40 RETURN                           R2 -1
       41 FASTCALL1                        TYPE R0 ; [+3]
       42 MOVE                             R3 R0
       43 GETIMPORT                        R2 K1 [type]
       45 CALL                             R2 1 1
       46 JUMPIFNOTEQKS                    R2 K2 ["table"] ; [+9]
       48 GETTABLEKS                       R3 R0 K9 ["kind"]
       50 FASTCALL1                        TYPE R3 ; [+2]
       51 GETIMPORT                        R2 K1 [type]
       53 CALL                             R2 1 1
       54 JUMPIFEQKS                       R2 K4 ["string"] ; [+2]
       56 RETURN                           R0 1
       57 GETTABLEKS                       R2 R0 K9 ["kind"]
       59 JUMPIFNOTEQKS                    R2 K10 ["literal"] ; [+4]
       61 GETTABLEKS                       R3 R0 K11 ["value"]
       63 RETURN                           R3 1
       64 JUMPIFNOTEQKS                    R2 K12 ["nil"] ; [+3]
       66 LOADNIL                          R3
       67 RETURN                           R3 1
       68 JUMPIFEQKS                       R2 K3 ["ref"] ; [+3]
       70 JUMPIFNOTEQKS                    R2 K13 ["member"] ; [+61]
       72 GETUPVAL                         R3 1
       73 MOVE                             R4 R0
       74 CALL                             R3 1 1
       75 JUMPIFNOTEQKNIL                  R3 ; [+31]
       77 JUMPIFNOTEQKS                    R2 K13 ["member"] ; [+29]
       79 GETUPVAL                         R4 0
       80 GETTABLEKS                       R4 R4 K14 ["evaluate"]
       82 GETTABLEKS                       R5 R0 K15 ["base"]
       84 MOVE                             R6 R1
       85 CALL                             R4 2 1
       86 FASTCALL1                        TYPE R4 ; [+3]
       87 MOVE                             R7 R4
       88 GETIMPORT                        R6 K1 [type]
       90 CALL                             R6 1 1
       91 JUMPIFNOTEQKS                    R6 K2 ["table"] ; [+13]
       93 GETTABLEKS                       R7 R0 K11 ["value"]
       95 FASTCALL1                        TYPE R7 ; [+2]
       96 GETIMPORT                        R6 K1 [type]
       98 CALL                             R6 1 1
       99 JUMPIFNOTEQKS                    R6 K4 ["string"] ; [+5]
      101 GETTABLEKS                       R6 R0 K11 ["value"]
      103 GETTABLE                         R5 R4 R6
      104 RETURN                           R5 1
      105 LOADNIL                          R5
      106 RETURN                           R5 1
      107 JUMPIFNOTEQKNIL                  R3 ; [+5]
      109 GETIMPORT                        R4 K17 [error]
      111 LOADK                            R5 K18 ["LayoutEvaluator: cannot resolve path"]
      112 CALL                             R4 1 0
      113 LENGTH                           R4 R3
      114 JUMPIFNOTEQKN                    R4 K19 [1] ; [+10]
      116 GETUPVAL                         R5 2
      117 GETTABLEN                        R6 R3 1
      118 GETTABLE                         R4 R5 R6
      119 JUMPIFEQKNIL                     R4 ; [+5]
      121 GETUPVAL                         R5 2
      122 GETTABLEN                        R6 R3 1
      123 GETTABLE                         R4 R5 R6
      124 RETURN                           R4 1
      125 GETUPVAL                         R4 0
      126 GETTABLEKS                       R4 R4 K5 ["readPath"]
      128 MOVE                             R5 R1
      129 MOVE                             R6 R3
      130 CALL                             R4 2 -1
      131 RETURN                           R4 -1
      132 JUMPIFNOTEQKS                    R2 K20 ["index"] ; [+33]
      134 GETUPVAL                         R3 0
      135 GETTABLEKS                       R3 R3 K14 ["evaluate"]
      137 GETTABLEKS                       R4 R0 K15 ["base"]
      139 MOVE                             R5 R1
      140 CALL                             R3 2 1
      141 GETUPVAL                         R4 0
      142 GETTABLEKS                       R4 R4 K14 ["evaluate"]
      144 GETTABLEKS                       R5 R0 K21 ["key"]
      146 MOVE                             R6 R1
      147 CALL                             R4 2 1
      148 FASTCALL1                        TYPE R3 ; [+3]
      149 MOVE                             R7 R3
      150 GETIMPORT                        R6 K1 [type]
      152 CALL                             R6 1 1
      153 JUMPIFNOTEQKS                    R6 K2 ["table"] ; [+10]
      155 FASTCALL1                        TYPE R4 ; [+3]
      156 MOVE                             R7 R4
      157 GETIMPORT                        R6 K1 [type]
      159 CALL                             R6 1 1
      160 JUMPIFNOTEQKS                    R6 K4 ["string"] ; [+3]
      162 GETTABLE                         R5 R3 R4
      163 RETURN                           R5 1
      164 LOADNIL                          R5
      165 RETURN                           R5 1
      166 JUMPIFNOTEQKS                    R2 K22 ["unary"] ; [+45]
      168 GETUPVAL                         R3 0
      169 GETTABLEKS                       R3 R3 K14 ["evaluate"]
      171 GETTABLEKS                       R4 R0 K23 ["lhs"]
      173 MOVE                             R5 R1
      174 CALL                             R3 2 1
      175 GETTABLEKS                       R4 R0 K24 ["op"]
      177 JUMPIFNOTEQKS                    R4 K25 ["not"] ; [+3]
      179 NOT                              R4 R3
      180 RETURN                           R4 1
      181 GETTABLEKS                       R4 R0 K24 ["op"]
      183 JUMPIFNOTEQKS                    R4 K26 ["#"] ; [+17]
      185 FASTCALL1                        TYPE R3 ; [+3]
      186 MOVE                             R5 R3
      187 GETIMPORT                        R4 K1 [type]
      189 CALL                             R4 1 1
      190 JUMPIFNOTEQKS                    R4 K4 ["string"] ; [+8]
      192 GETIMPORT                        R4 K29 [utf8.len]
      194 MOVE                             R5 R3
      195 CALL                             R4 1 1
      196 JUMPIF                           R4 ; [+1]
      197 LENGTH                           R4 R3
      198 RETURN                           R4 1
      199 LENGTH                           R4 R3
      200 RETURN                           R4 1
      201 GETTABLEKS                       R4 R0 K24 ["op"]
      203 JUMPIFNOTEQKS                    R4 K30 ["-"] ; [+3]
      205 MINUS                            R4 R3
      206 RETURN                           R4 1
      207 GETIMPORT                        R4 K17 [error]
      209 LOADK                            R5 K31 ["LayoutEvaluator: unsupported unary"]
      210 CALL                             R4 1 0
      211 JUMP                             ; [+309]
      212 JUMPIFNOTEQKS                    R2 K32 ["binary"] ; [+116]
      214 GETUPVAL                         R3 0
      215 GETTABLEKS                       R3 R3 K14 ["evaluate"]
      217 GETTABLEKS                       R4 R0 K23 ["lhs"]
      219 MOVE                             R5 R1
      220 CALL                             R3 2 1
      221 GETTABLEKS                       R4 R0 K24 ["op"]
      223 JUMPIFNOTEQKS                    R4 K33 ["and"] ; [+11]
      225 MOVE                             R5 R3
      226 JUMPIFNOT                        R5 ; [+7]
      227 GETUPVAL                         R5 0
      228 GETTABLEKS                       R5 R5 K14 ["evaluate"]
      230 GETTABLEKS                       R6 R0 K34 ["rhs"]
      232 MOVE                             R7 R1
      233 CALL                             R5 2 1
      234 RETURN                           R5 1
      235 JUMPIFNOTEQKS                    R4 K35 ["or"] ; [+11]
      237 MOVE                             R5 R3
      238 JUMPIF                           R5 ; [+7]
      239 GETUPVAL                         R5 0
      240 GETTABLEKS                       R5 R5 K14 ["evaluate"]
      242 GETTABLEKS                       R6 R0 K34 ["rhs"]
      244 MOVE                             R7 R1
      245 CALL                             R5 2 1
      246 RETURN                           R5 1
      247 GETUPVAL                         R5 0
      248 GETTABLEKS                       R5 R5 K14 ["evaluate"]
      250 GETTABLEKS                       R6 R0 K34 ["rhs"]
      252 MOVE                             R7 R1
      253 CALL                             R5 2 1
      254 JUMPIFNOTEQKS                    R4 K36 ["=="] ; [+6]
      256 JUMPIFEQ                         R3 R5 ; [+2]
      258 LOADB                            R6 0 +1
      259 LOADB                            R6 1
      260 RETURN                           R6 1
      261 JUMPIFNOTEQKS                    R4 K37 ["~="] ; [+6]
      263 JUMPIFNOTEQ                      R3 R5 ; [+2]
      265 LOADB                            R6 0 +1
      266 LOADB                            R6 1
      267 RETURN                           R6 1
      268 JUMPIFNOTEQKS                    R4 K38 ["+"] ; [+3]
      270 ADD                              R6 R3 R5
      271 RETURN                           R6 1
      272 JUMPIFNOTEQKS                    R4 K30 ["-"] ; [+3]
      274 SUB                              R6 R3 R5
      275 RETURN                           R6 1
      276 JUMPIFNOTEQKS                    R4 K39 ["*"] ; [+3]
      278 MUL                              R6 R3 R5
      279 RETURN                           R6 1
      280 JUMPIFNOTEQKS                    R4 K40 ["/"] ; [+3]
      282 DIV                              R6 R3 R5
      283 RETURN                           R6 1
      284 JUMPIFNOTEQKS                    R4 K41 ["<"] ; [+6]
      286 JUMPIFLT                         R3 R5 ; [+2]
      288 LOADB                            R6 0 +1
      289 LOADB                            R6 1
      290 RETURN                           R6 1
      291 JUMPIFNOTEQKS                    R4 K42 ["<="] ; [+6]
      293 JUMPIFLE                         R3 R5 ; [+2]
      295 LOADB                            R6 0 +1
      296 LOADB                            R6 1
      297 RETURN                           R6 1
      298 JUMPIFNOTEQKS                    R4 K43 [">"] ; [+6]
      300 JUMPIFLT                         R5 R3 ; [+2]
      302 LOADB                            R6 0 +1
      303 LOADB                            R6 1
      304 RETURN                           R6 1
      305 JUMPIFNOTEQKS                    R4 K44 [">="] ; [+6]
      307 JUMPIFLE                         R5 R3 ; [+2]
      309 LOADB                            R6 0 +1
      310 LOADB                            R6 1
      311 RETURN                           R6 1
      312 JUMPIFNOTEQKS                    R4 K45 [".."] ; [+5]
      314 MOVE                             R7 R3
      315 MOVE                             R8 R5
      316 CONCAT                           R6 R7 R8
      317 RETURN                           R6 1
      318 GETIMPORT                        R6 K17 [error]
      320 LOADK                            R8 K46 ["LayoutEvaluator: unsupported binary "]
      321 FASTCALL1                        TOSTRING R4 ; [+3]
      322 MOVE                             R10 R4
      323 GETIMPORT                        R9 K48 [tostring]
      325 CALL                             R9 1 1
      326 CONCAT                           R7 R8 R9
      327 CALL                             R6 1 0
      328 JUMP                             ; [+192]
      329 JUMPIFNOTEQKS                    R2 K49 ["call"] ; [+79]
      331 GETTABLEKS                       R4 R0 K50 ["callee"]
      333 FASTCALL1                        TYPE R4 ; [+3]
      334 MOVE                             R6 R4
      335 GETIMPORT                        R5 K1 [type]
      337 CALL                             R5 1 1
      338 JUMPIFNOTEQKS                    R5 K2 ["table"] ; [+9]
      340 GETTABLEKS                       R5 R4 K9 ["kind"]
      342 JUMPIFNOTEQKS                    R5 K3 ["ref"] ; [+5]
      344 GETTABLEKS                       R5 R4 K51 ["path"]
      346 JUMPIFNOTEQKNIL                  R5 ; [+3]
      348 LOADNIL                          R3
      349 JUMP                             ; [+6]
      350 GETTABLEKS                       R5 R4 K51 ["path"]
      352 GETTABLEKS                       R7 R4 K51 ["path"]
      354 LENGTH                           R6 R7
      355 GETTABLE                         R3 R5 R6
      356 JUMPIFNOT                        R3 ; [+3]
      357 GETUPVAL                         R5 2
      358 GETTABLE                         R4 R5 R3
      359 JUMP                             ; [+7]
      360 GETUPVAL                         R4 0
      361 GETTABLEKS                       R4 R4 K14 ["evaluate"]
      363 GETTABLEKS                       R5 R0 K50 ["callee"]
      365 MOVE                             R6 R1
      366 CALL                             R4 2 1
      367 FASTCALL1                        TYPE R4 ; [+3]
      368 MOVE                             R6 R4
      369 GETIMPORT                        R5 K1 [type]
      371 CALL                             R5 1 1
      372 JUMPIFEQKS                       R5 K52 ["function"] ; [+5]
      374 GETIMPORT                        R5 K17 [error]
      376 LOADK                            R6 K53 ["LayoutEvaluator: call target is not a function"]
      377 CALL                             R5 1 0
      378 NEWTABLE                         R5 0 0
      380 GETTABLEKS                       R6 R0 K54 ["args"]
      382 JUMPIF                           R6 ; [+2]
      383 NEWTABLE                         R6 0 0
      385 MOVE                             R7 R6
      386 LOADNIL                          R8
      387 LOADNIL                          R9
      388 FORGPREP                         R7
      389 GETUPVAL                         R12 0
      390 GETTABLEKS                       R12 R12 K14 ["evaluate"]
      392 MOVE                             R13 R11
      393 MOVE                             R14 R1
      394 CALL                             R12 2 1
      395 SETTABLE                         R12 R5 R10
      396 FORGLOOP                         R7 2 ; [-8]
      398 MOVE                             R7 R4
      399 LOADN                            R10 1
      400 LENGTH                           R11 R6
      401 FASTCALL3                        TABLE_UNPACK R5 R10 R11
      403 MOVE                             R9 R5
      404 GETIMPORT                        R8 K56 [table.unpack]
      406 CALL                             R8 3 -1
      407 CALL                             R7 -1 -1
      408 RETURN                           R7 -1
      409 JUMPIFNOTEQKS                    R2 K57 ["conditional"] ; [+25]
      411 GETUPVAL                         R3 0
      412 GETTABLEKS                       R3 R3 K14 ["evaluate"]
      414 GETTABLEKS                       R4 R0 K58 ["when"]
      416 MOVE                             R5 R1
      417 CALL                             R3 2 1
      418 JUMPIFNOT                        R3 ; [+8]
      419 GETUPVAL                         R3 0
      420 GETTABLEKS                       R3 R3 K14 ["evaluate"]
      422 GETTABLEKS                       R4 R0 K59 ["thenExpr"]
      424 MOVE                             R5 R1
      425 CALL                             R3 2 -1
      426 RETURN                           R3 -1
      427 GETUPVAL                         R3 0
      428 GETTABLEKS                       R3 R3 K14 ["evaluate"]
      430 GETTABLEKS                       R4 R0 K60 ["elseExpr"]
      432 MOVE                             R5 R1
      433 CALL                             R3 2 -1
      434 RETURN                           R3 -1
      435 JUMPIFNOTEQKS                    R2 K2 ["table"] ; [+85]
      437 NEWTABLE                         R3 0 0
      439 GETTABLEKS                       R4 R0 K61 ["entries"]
      441 JUMPIF                           R4 ; [+2]
      442 NEWTABLE                         R4 0 0
      444 LOADNIL                          R5
      445 LOADNIL                          R6
      446 FORGPREP                         R4
      447 GETTABLEKS                       R9 R8 K9 ["kind"]
      449 JUMPIFNOTEQKS                    R9 K62 ["field"] ; [+20]
      451 GETTABLEKS                       R10 R8 K63 ["name"]
      453 FASTCALL1                        TYPE R10 ; [+2]
      454 GETIMPORT                        R9 K1 [type]
      456 CALL                             R9 1 1
      457 JUMPIFNOTEQKS                    R9 K4 ["string"] ; [+12]
      459 GETTABLEKS                       R9 R8 K63 ["name"]
      461 GETUPVAL                         R10 0
      462 GETTABLEKS                       R10 R10 K14 ["evaluate"]
      464 GETTABLEKS                       R11 R8 K11 ["value"]
      466 MOVE                             R12 R1
      467 CALL                             R10 2 1
      468 SETTABLE                         R10 R3 R9
      469 JUMP                             ; [+48]
      470 GETTABLEKS                       R9 R8 K9 ["kind"]
      472 JUMPIFNOTEQKS                    R9 K64 ["computed"] ; [+17]
      474 GETUPVAL                         R9 0
      475 GETTABLEKS                       R9 R9 K14 ["evaluate"]
      477 GETTABLEKS                       R10 R8 K21 ["key"]
      479 MOVE                             R11 R1
      480 CALL                             R9 2 1
      481 GETUPVAL                         R10 0
      482 GETTABLEKS                       R10 R10 K14 ["evaluate"]
      484 GETTABLEKS                       R11 R8 K11 ["value"]
      486 MOVE                             R12 R1
      487 CALL                             R10 2 1
      488 SETTABLE                         R10 R3 R9
      489 JUMP                             ; [+28]
      490 GETTABLEKS                       R9 R8 K9 ["kind"]
      492 JUMPIFNOTEQKS                    R9 K65 ["item"] ; [+14]
      494 MOVE                             R10 R3
      495 GETUPVAL                         R11 0
      496 GETTABLEKS                       R11 R11 K14 ["evaluate"]
      498 GETTABLEKS                       R12 R8 K11 ["value"]
      500 MOVE                             R13 R1
      501 CALL                             R11 2 -1
      502 FASTCALL                         TABLE_INSERT ; [+2]
      503 GETIMPORT                        R9 K67 [table.insert]
      505 CALL                             R9 -1 0
      506 JUMP                             ; [+11]
      507 GETIMPORT                        R9 K17 [error]
      509 LOADK                            R11 K68 ["LayoutEvaluator: unsupported table entry "]
      510 GETTABLEKS                       R13 R8 K9 ["kind"]
      512 FASTCALL1                        TOSTRING R13 ; [+2]
      513 GETIMPORT                        R12 K48 [tostring]
      515 CALL                             R12 1 1
      516 CONCAT                           R10 R11 R12
      517 CALL                             R9 1 0
      518 FORGLOOP                         R4 2 ; [-72]
      520 RETURN                           R3 1
      521 GETIMPORT                        R3 K17 [error]
      523 LOADK                            R5 K69 ["LayoutEvaluator: unsupported kind "]
      524 MOVE                             R6 R2
      525 CONCAT                           R4 R5 R6
      526 CALL                             R3 1 0
      527 RETURN                           R0 0

PROTO_14:
        0 FASTCALL1                        TYPE R0 ; [+3]
        1 MOVE                             R3 R0
        2 GETIMPORT                        R2 K1 [type]
        4 CALL                             R2 1 1
        5 JUMPIFNOTEQKS                    R2 K2 ["table"] ; [+9]
        7 GETTABLEKS                       R3 R0 K3 ["ref"]
        9 FASTCALL1                        TYPE R3 ; [+2]
       10 GETIMPORT                        R2 K1 [type]
       12 CALL                             R2 1 1
       13 JUMPIFEQKS                       R2 K4 ["string"] ; [+3]
       15 LOADB                            R1 0
       16 JUMP                             ; [+11]
       17 MOVE                             R2 R0
       18 LOADNIL                          R3
       19 LOADNIL                          R4
       20 FORGPREP                         R2
       21 JUMPIFEQKS                       R5 K3 ["ref"] ; [+3]
       23 LOADB                            R1 0
       24 JUMP                             ; [+3]
       25 FORGLOOP                         R2 1 ; [-5]
       27 LOADB                            R1 1
       28 JUMPIF                           R1 ; [+25]
       29 LOADB                            R1 0
       30 FASTCALL1                        TYPE R0 ; [+3]
       31 MOVE                             R3 R0
       32 GETIMPORT                        R2 K1 [type]
       34 CALL                             R2 1 1
       35 JUMPIFNOTEQKS                    R2 K2 ["table"] ; [+18]
       37 LOADB                            R1 0
       38 GETTABLEKS                       R3 R0 K5 ["kind"]
       40 FASTCALL1                        TYPE R3 ; [+2]
       41 GETIMPORT                        R2 K1 [type]
       43 CALL                             R2 1 1
       44 JUMPIFNOTEQKS                    R2 K4 ["string"] ; [+9]
       46 GETUPVAL                         R3 0
       47 GETTABLEKS                       R4 R0 K5 ["kind"]
       49 GETTABLE                         R2 R3 R4
       50 JUMPIFEQKB                       R2 TRUE ; [+2]
       52 LOADB                            R1 0 +1
       53 LOADB                            R1 1
       54 RETURN                           R1 1

PROTO_15:
        0 GETUPVAL                         R2 0
        1 GETTABLEKS                       R2 R2 K0 ["isExpr"]
        3 MOVE                             R3 R0
        4 CALL                             R2 1 1
        5 JUMPIFNOT                        R2 ; [+7]
        6 GETUPVAL                         R2 0
        7 GETTABLEKS                       R2 R2 K1 ["evaluate"]
        9 MOVE                             R3 R0
       10 MOVE                             R4 R1
       11 CALL                             R2 2 -1
       12 RETURN                           R2 -1
       13 FASTCALL1                        TYPE R0 ; [+3]
       14 MOVE                             R3 R0
       15 GETIMPORT                        R2 K3 [type]
       17 CALL                             R2 1 1
       18 JUMPIFEQKS                       R2 K4 ["table"] ; [+2]
       20 RETURN                           R0 1
       21 GETTABLEKS                       R3 R0 K5 ["kind"]
       23 FASTCALL1                        TYPE R3 ; [+2]
       24 GETIMPORT                        R2 K3 [type]
       26 CALL                             R2 1 1
       27 JUMPIFNOTEQKS                    R2 K6 ["string"] ; [+80]
       29 GETUPVAL                         R3 1
       30 GETTABLEKS                       R4 R0 K5 ["kind"]
       32 GETTABLE                         R2 R3 R4
       33 JUMPIFNOT                        R2 ; [+74]
       34 GETIMPORT                        R2 K8 [table.clone]
       36 MOVE                             R3 R0
       37 CALL                             R2 1 1
       38 MOVE                             R3 R0
       39 LOADNIL                          R4
       40 LOADNIL                          R5
       41 FORGPREP                         R3
       42 JUMPIFEQKS                       R6 K5 ["kind"] ; [+62]
       44 FASTCALL1                        TYPE R7 ; [+3]
       45 MOVE                             R9 R7
       46 GETIMPORT                        R8 K3 [type]
       48 CALL                             R8 1 1
       49 JUMPIFNOTEQKS                    R8 K4 ["table"] ; [+55]
       51 GETUPVAL                         R8 0
       52 GETTABLEKS                       R8 R8 K0 ["isExpr"]
       54 MOVE                             R9 R7
       55 CALL                             R8 1 1
       56 JUMPIFNOT                        R8 ; [+8]
       57 GETUPVAL                         R8 0
       58 GETTABLEKS                       R8 R8 K1 ["evaluate"]
       60 MOVE                             R9 R7
       61 MOVE                             R10 R1
       62 CALL                             R8 2 1
       63 SETTABLE                         R8 R2 R6
       64 JUMP                             ; [+40]
       65 JUMPIFEQKS                       R6 K9 ["children"] ; [+11]
       67 JUMPIFEQKS                       R6 K10 ["footer"] ; [+9]
       69 JUMPIFEQKS                       R6 K11 ["validate"] ; [+7]
       71 JUMPIFEQKS                       R6 K12 ["confirm"] ; [+5]
       73 JUMPIFEQKS                       R6 K13 ["effects"] ; [+3]
       75 JUMPIFNOTEQKS                    R6 K14 ["dialogs"] ; [+22]
       77 NEWTABLE                         R8 0 0
       79 MOVE                             R9 R7
       80 LOADNIL                          R10
       81 LOADNIL                          R11
       82 FORGPREP                         R9
       83 MOVE                             R15 R8
       84 GETUPVAL                         R16 0
       85 GETTABLEKS                       R16 R16 K15 ["evaluateTree"]
       87 MOVE                             R17 R13
       88 MOVE                             R18 R1
       89 CALL                             R16 2 -1
       90 FASTCALL                         TABLE_INSERT ; [+2]
       91 GETIMPORT                        R14 K17 [table.insert]
       93 CALL                             R14 -1 0
       94 FORGLOOP                         R9 2 ; [-12]
       96 SETTABLE                         R8 R2 R6
       97 JUMP                             ; [+7]
       98 GETUPVAL                         R8 0
       99 GETTABLEKS                       R8 R8 K15 ["evaluateTree"]
      101 MOVE                             R9 R7
      102 MOVE                             R10 R1
      103 CALL                             R8 2 1
      104 SETTABLE                         R8 R2 R6
      105 FORGLOOP                         R3 2 ; [-64]
      107 RETURN                           R2 1
      108 LENGTH                           R2 R0
      109 LOADN                            R3 0
      110 JUMPIFNOTLT                      R3 R2 ; [+21]
      112 NEWTABLE                         R2 0 0
      114 MOVE                             R3 R0
      115 LOADNIL                          R4
      116 LOADNIL                          R5
      117 FORGPREP                         R3
      118 MOVE                             R9 R2
      119 GETUPVAL                         R10 0
      120 GETTABLEKS                       R10 R10 K15 ["evaluateTree"]
      122 MOVE                             R11 R7
      123 MOVE                             R12 R1
      124 CALL                             R10 2 -1
      125 FASTCALL                         TABLE_INSERT ; [+2]
      126 GETIMPORT                        R8 K17 [table.insert]
      128 CALL                             R8 -1 0
      129 FORGLOOP                         R3 2 ; [-12]
      131 RETURN                           R2 1
      132 NEWTABLE                         R2 0 0
      134 MOVE                             R3 R0
      135 LOADNIL                          R4
      136 LOADNIL                          R5
      137 FORGPREP                         R3
      138 GETUPVAL                         R8 0
      139 GETTABLEKS                       R8 R8 K15 ["evaluateTree"]
      141 MOVE                             R9 R7
      142 MOVE                             R10 R1
      143 CALL                             R8 2 1
      144 SETTABLE                         R8 R2 R6
      145 FORGLOOP                         R3 2 ; [-8]
      147 RETURN                           R2 1

MAIN:
        0 PREPVARARGS                      0
        1 NEWTABLE                         R0 8 0
        3 DUPCLOSURE                       R1 K0 [PROTO_0]
        4 DUPCLOSURE                       R2 K1 [PROTO_1]
        5 CAPTURE                          VAL R2
        6 DUPCLOSURE                       R3 K2 [PROTO_2]
        7 CAPTURE                          VAL R2
        8 SETTABLEKS                       R3 R0 K3 ["readPath"]
       10 DUPCLOSURE                       R3 K4 [PROTO_3]
       11 DUPCLOSURE                       R4 K5 [PROTO_4]
       12 DUPTABLE                         R5 K15 [{"tostring", "floor", "Floor", "includes", "hasDescriptor", "complement", "including", "map", "lookup"}]
       13 GETIMPORT                        R6 K16 [tostring]
       15 SETTABLEKS                       R6 R5 K6 ["tostring"]
       17 SETTABLEKS                       R4 R5 K7 ["floor"]
       19 SETTABLEKS                       R4 R5 K8 ["Floor"]
       21 DUPCLOSURE                       R6 K17 [PROTO_5]
       22 SETTABLEKS                       R6 R5 K9 ["includes"]
       24 DUPCLOSURE                       R6 K18 [PROTO_6]
       25 SETTABLEKS                       R6 R5 K10 ["hasDescriptor"]
       27 DUPCLOSURE                       R6 K19 [PROTO_7]
       28 SETTABLEKS                       R6 R5 K11 ["complement"]
       30 DUPCLOSURE                       R6 K20 [PROTO_8]
       31 SETTABLEKS                       R6 R5 K12 ["including"]
       33 DUPCLOSURE                       R6 K21 [PROTO_9]
       34 SETTABLEKS                       R6 R5 K13 ["map"]
       36 DUPCLOSURE                       R6 K22 [PROTO_10]
       37 SETTABLEKS                       R6 R5 K14 ["lookup"]
       39 DUPCLOSURE                       R6 K23 [PROTO_11]
       40 DUPCLOSURE                       R7 K24 [PROTO_12]
       41 DUPCLOSURE                       R8 K25 [PROTO_13]
       42 CAPTURE                          VAL R0
       43 CAPTURE                          VAL R3
       44 CAPTURE                          VAL R5
       45 SETTABLEKS                       R8 R0 K26 ["evaluate"]
       47 NEWTABLE                         R8 16 0
       49 LOADB                            R9 1
       50 SETTABLEKS                       R9 R8 K27 ["literal"]
       52 LOADB                            R9 1
       53 SETTABLEKS                       R9 R8 K28 ["nil"]
       55 LOADB                            R9 1
       56 SETTABLEKS                       R9 R8 K29 ["ref"]
       58 LOADB                            R9 1
       59 SETTABLEKS                       R9 R8 K30 ["member"]
       61 LOADB                            R9 1
       62 SETTABLEKS                       R9 R8 K31 ["index"]
       64 LOADB                            R9 1
       65 SETTABLEKS                       R9 R8 K32 ["binary"]
       67 LOADB                            R9 1
       68 SETTABLEKS                       R9 R8 K33 ["unary"]
       70 LOADB                            R9 1
       71 SETTABLEKS                       R9 R8 K34 ["call"]
       73 LOADB                            R9 1
       74 SETTABLEKS                       R9 R8 K35 ["conditional"]
       76 LOADB                            R9 1
       77 SETTABLEKS                       R9 R8 K36 ["table"]
       79 LOADB                            R9 1
       80 SETTABLEKS                       R9 R8 K37 ["lambda"]
       82 LOADB                            R9 1
       83 SETTABLEKS                       R9 R8 K38 ["memo"]
       85 LOADB                            R9 1
       86 SETTABLEKS                       R9 R8 K39 ["use"]
       88 DUPTABLE                         R9 K59 [{["Layout"] = True, ["Group"] = True, ["Table"] = True, ["Tabs"] = True, ["Tab"] = True, ["Choice"] = True, ["Switch"] = True, ["Toggle"] = True, ["Money"] = True, ["Countries"] = True, ["Note"] = True, ["Action"] = True, ["Effect"] = True, ["Expect"] = True, ["Confirm"] = True, ["Alert"] = True, ["Dialog"] = True, ["DialogRequirement"] = True}]
       89 DUPCLOSURE                       R10 K60 [PROTO_14]
       90 CAPTURE                          VAL R8
       91 SETTABLEKS                       R10 R0 K61 ["isExpr"]
       93 DUPCLOSURE                       R10 K62 [PROTO_15]
       94 CAPTURE                          VAL R0
       95 CAPTURE                          VAL R9
       96 SETTABLEKS                       R10 R0 K63 ["evaluateTree"]
       98 SETTABLEKS                       R5 R0 K64 ["OPERATORS"]
      100 SETTABLEKS                       R9 R0 K65 ["UI_KINDS"]
      102 RETURN                           R0 1
