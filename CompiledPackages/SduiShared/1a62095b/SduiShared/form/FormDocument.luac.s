PROTO_0:
        0 MOVE                             R2 R0
        1 GETIMPORT                        R3 K2 [string.split]
        3 MOVE                             R4 R1
        4 LOADK                            R5 K3 ["."]
        5 CALL                             R3 2 3
        6 FORGPREP                         R3
        7 FASTCALL1                        TYPE R2 ; [+3]
        8 MOVE                             R9 R2
        9 GETIMPORT                        R8 K5 [type]
       11 CALL                             R8 1 1
       12 JUMPIFEQKS                       R8 K6 ["table"] ; [+3]
       14 LOADNIL                          R8
       15 RETURN                           R8 1
       16 GETTABLE                         R2 R2 R7
       17 JUMPIFNOTEQKNIL                  R2 ; [+3]
       19 LOADNIL                          R8
       20 RETURN                           R8 1
       21 FORGLOOP                         R3 2 ; [-15]
       23 RETURN                           R2 1

PROTO_1:
        0 FASTCALL1                        TYPE R0 ; [+3]
        1 MOVE                             R3 R0
        2 GETIMPORT                        R2 K1 [type]
        4 CALL                             R2 1 1
        5 JUMPIFNOTEQKS                    R2 K2 ["string"] ; [+35]
        7 LOADN                            R4 1
        8 LOADN                            R5 1
        9 FASTCALL3                        STRING_SUB R0 R4 R5
       11 MOVE                             R3 R0
       12 GETIMPORT                        R2 K4 [string.sub]
       14 CALL                             R2 3 1
       15 JUMPIFNOTEQKS                    R2 K5 ["$"] ; [+25]
       17 FASTCALL2K                       STRING_SUB R0 K6 ; [+5]
       19 MOVE                             R3 R0
       20 LOADK                            R4 K6 [2]
       21 GETIMPORT                        R2 K4 [string.sub]
       23 CALL                             R2 2 1
       24 GETUPVAL                         R3 0
       25 GETTABLEKS                       R3 R3 K7 ["lookup"]
       27 MOVE                             R4 R1
       28 MOVE                             R5 R2
       29 CALL                             R3 2 1
       30 JUMPIFNOTEQKNIL                  R3 ; [+9]
       32 GETIMPORT                        R4 K9 [error]
       34 LOADK                            R5 K10 ["form schema references \"%*\", which names no source"]
       35 MOVE                             R7 R0
       36 NAMECALL                         R5 R5 K11 ["format"]
       38 CALL                             R5 2 1
       39 CALL                             R4 1 0
       40 RETURN                           R3 1
       41 FASTCALL1                        TYPE R0 ; [+3]
       42 MOVE                             R3 R0
       43 GETIMPORT                        R2 K1 [type]
       45 CALL                             R2 1 1
       46 JUMPIFEQKS                       R2 K12 ["table"] ; [+2]
       48 RETURN                           R0 1
       49 LENGTH                           R2 R0
       50 LOADN                            R3 0
       51 JUMPIFNOTLT                      R3 R2 ; [+21]
       53 NEWTABLE                         R2 0 0
       55 MOVE                             R3 R0
       56 LOADNIL                          R4
       57 LOADNIL                          R5
       58 FORGPREP                         R3
       59 MOVE                             R9 R2
       60 GETUPVAL                         R10 0
       61 GETTABLEKS                       R10 R10 K13 ["resolve"]
       63 MOVE                             R11 R7
       64 MOVE                             R12 R1
       65 CALL                             R10 2 -1
       66 FASTCALL                         TABLE_INSERT ; [+2]
       67 GETIMPORT                        R8 K15 [table.insert]
       69 CALL                             R8 -1 0
       70 FORGLOOP                         R3 2 ; [-12]
       72 RETURN                           R2 1
       73 GETIMPORT                        R2 K17 [table.clone]
       75 MOVE                             R3 R0
       76 CALL                             R2 1 1
       77 MOVE                             R3 R0
       78 LOADNIL                          R4
       79 LOADNIL                          R5
       80 FORGPREP                         R3
       81 GETUPVAL                         R8 0
       82 GETTABLEKS                       R8 R8 K13 ["resolve"]
       84 MOVE                             R9 R7
       85 MOVE                             R10 R1
       86 CALL                             R8 2 1
       87 SETTABLE                         R8 R2 R6
       88 FORGLOOP                         R3 2 ; [-8]
       90 RETURN                           R2 1

PROTO_2:
        0 GETUPVAL                         R3 0
        1 GETTABLE                         R2 R3 R0
        2 JUMPIFNOTEQKNIL                  R2 ; [+6]
        4 LOADK                            R2 K0 ["{"]
        5 MOVE                             R3 R0
        6 LOADK                            R4 K1 ["}"]
        7 CONCAT                           R1 R2 R4
        8 RETURN                           R1 1
        9 GETUPVAL                         R3 0
       10 GETTABLE                         R2 R3 R0
       11 FASTCALL1                        TOSTRING R2 ; [+2]
       12 GETIMPORT                        R1 K3 [tostring]
       14 CALL                             R1 1 1
       15 RETURN                           R1 1

PROTO_3:
        0 FASTCALL1                        TYPE R0 ; [+3]
        1 MOVE                             R4 R0
        2 GETIMPORT                        R3 K1 [type]
        4 CALL                             R3 1 1
        5 JUMPIFNOTEQKS                    R3 K2 ["table"] ; [+25]
        7 GETTABLEKS                       R4 R0 K3 ["namespace"]
        9 FASTCALL1                        TYPE R4 ; [+2]
       10 GETIMPORT                        R3 K1 [type]
       12 CALL                             R3 1 1
       13 JUMPIFNOTEQKS                    R3 K4 ["string"] ; [+17]
       15 GETTABLEKS                       R4 R0 K5 ["key"]
       17 FASTCALL1                        TYPE R4 ; [+2]
       18 GETIMPORT                        R3 K1 [type]
       20 CALL                             R3 1 1
       21 JUMPIFNOTEQKS                    R3 K4 ["string"] ; [+9]
       23 MOVE                             R3 R1
       24 MOVE                             R4 R0
       25 MOVE                             R5 R2
       26 JUMPIF                           R5 ; [+2]
       27 GETTABLEKS                       R5 R0 K6 ["args"]
       29 CALL                             R3 2 -1
       30 RETURN                           R3 -1
       31 FASTCALL1                        TYPE R0 ; [+3]
       32 MOVE                             R4 R0
       33 GETIMPORT                        R3 K1 [type]
       35 CALL                             R3 1 1
       36 JUMPIFEQKS                       R3 K2 ["table"] ; [+2]
       38 RETURN                           R0 1
       39 GETTABLEKS                       R4 R0 K7 ["fallback"]
       41 FASTCALL1                        TYPE R4 ; [+2]
       42 GETIMPORT                        R3 K1 [type]
       44 CALL                             R3 1 1
       45 JUMPIFNOTEQKS                    R3 K4 ["string"] ; [+25]
       47 GETTABLEKS                       R3 R0 K3 ["namespace"]
       49 JUMPIFNOTEQKNIL                  R3 ; [+21]
       51 GETTABLEKS                       R3 R0 K5 ["key"]
       53 JUMPIFNOTEQKNIL                  R3 ; [+17]
       55 MOVE                             R3 R2
       56 JUMPIF                           R3 ; [+5]
       57 GETTABLEKS                       R3 R0 K6 ["args"]
       59 JUMPIF                           R3 ; [+2]
       60 NEWTABLE                         R3 0 0
       62 GETIMPORT                        R4 K9 [string.gsub]
       64 GETTABLEKS                       R5 R0 K7 ["fallback"]
       66 LOADK                            R6 K10 ["{([%w_]+)}"]
       67 NEWCLOSURE                       R7 P0
       68 CAPTURE                          VAL R3
       69 CALL                             R4 3 1
       70 RETURN                           R4 1
       71 GETTABLEKS                       R4 R0 K11 ["textParts"]
       73 FASTCALL1                        TYPE R4 ; [+2]
       74 GETIMPORT                        R3 K1 [type]
       76 CALL                             R3 1 1
       77 JUMPIFNOTEQKS                    R3 K2 ["table"] ; [+31]
       79 NEWTABLE                         R3 0 0
       81 GETTABLEKS                       R4 R0 K11 ["textParts"]
       83 LOADNIL                          R5
       84 LOADNIL                          R6
       85 FORGPREP                         R4
       86 MOVE                             R10 R3
       87 GETUPVAL                         R11 0
       88 GETTABLEKS                       R11 R11 K12 ["localize"]
       90 MOVE                             R12 R8
       91 MOVE                             R13 R1
       92 MOVE                             R14 R2
       93 JUMPIF                           R14 ; [+2]
       94 GETTABLEKS                       R14 R0 K6 ["args"]
       96 CALL                             R11 3 -1
       97 FASTCALL                         TABLE_INSERT ; [+2]
       98 GETIMPORT                        R9 K14 [table.insert]
      100 CALL                             R9 -1 0
      101 FORGLOOP                         R4 2 ; [-16]
      103 GETIMPORT                        R4 K16 [table.concat]
      105 MOVE                             R5 R3
      106 LOADK                            R6 K17 [""]
      107 CALL                             R4 2 -1
      108 RETURN                           R4 -1
      109 LENGTH                           R3 R0
      110 LOADN                            R4 0
      111 JUMPIFNOTLT                      R4 R3 ; [+22]
      113 NEWTABLE                         R3 0 0
      115 MOVE                             R4 R0
      116 LOADNIL                          R5
      117 LOADNIL                          R6
      118 FORGPREP                         R4
      119 MOVE                             R10 R3
      120 GETUPVAL                         R11 0
      121 GETTABLEKS                       R11 R11 K12 ["localize"]
      123 MOVE                             R12 R8
      124 MOVE                             R13 R1
      125 LOADNIL                          R14
      126 CALL                             R11 3 -1
      127 FASTCALL                         TABLE_INSERT ; [+2]
      128 GETIMPORT                        R9 K14 [table.insert]
      130 CALL                             R9 -1 0
      131 FORGLOOP                         R4 2 ; [-13]
      133 RETURN                           R3 1
      134 GETIMPORT                        R3 K19 [table.clone]
      136 MOVE                             R4 R0
      137 CALL                             R3 1 1
      138 MOVE                             R4 R0
      139 LOADNIL                          R5
      140 LOADNIL                          R6
      141 FORGPREP                         R4
      142 FASTCALL1                        TYPE R7 ; [+3]
      143 MOVE                             R11 R7
      144 GETIMPORT                        R10 K1 [type]
      146 CALL                             R10 1 1
      147 JUMPIFNOTEQKS                    R10 K4 ["string"] ; [+6]
      149 MOVE                             R11 R7
      150 LOADK                            R12 K20 ["Args"]
      151 CONCAT                           R10 R11 R12
      152 GETTABLE                         R9 R0 R10
      153 JUMP                             ; [+1]
      154 LOADNIL                          R9
      155 GETUPVAL                         R10 0
      156 GETTABLEKS                       R10 R10 K12 ["localize"]
      158 MOVE                             R11 R8
      159 MOVE                             R12 R1
      160 MOVE                             R13 R9
      161 CALL                             R10 3 1
      162 SETTABLE                         R10 R3 R7
      163 FORGLOOP                         R4 2 ; [-22]
      165 RETURN                           R3 1

PROTO_4:
        0 NEWTABLE                         R3 0 0
        2 MOVE                             R4 R0
        3 LOADNIL                          R5
        4 LOADNIL                          R6
        5 FORGPREP                         R4
        6 GETIMPORT                        R9 K2 [table.clone]
        8 MOVE                             R10 R8
        9 CALL                             R9 1 1
       10 GETUPVAL                         R10 0
       11 GETTABLEKS                       R10 R10 K3 ["localize"]
       13 GETTABLEKS                       R12 R1 K4 ["Message"]
       15 GETTABLEKS                       R13 R8 K5 ["messageKey"]
       17 GETTABLE                         R11 R12 R13
       18 MOVE                             R12 R2
       19 LOADNIL                          R13
       20 CALL                             R10 3 1
       21 SETTABLEKS                       R10 R9 K6 ["text"]
       23 FASTCALL2                        TABLE_INSERT R3 R9 ; [+5]
       25 MOVE                             R11 R3
       26 MOVE                             R12 R9
       27 GETIMPORT                        R10 K8 [table.insert]
       29 CALL                             R10 2 0
       30 FORGLOOP                         R4 2 ; [-25]
       32 RETURN                           R3 1

PROTO_5:
        0 GETIMPORT                        R4 K2 [table.clone]
        2 MOVE                             R5 R0
        3 CALL                             R4 1 1
        4 MOVE                             R5 R0
        5 LOADNIL                          R6
        6 LOADNIL                          R7
        7 FORGPREP                         R5
        8 JUMPIFEQKS                       R8 K3 ["children"] ; [+8]
       10 GETUPVAL                         R10 0
       11 GETTABLEKS                       R10 R10 K4 ["resolve"]
       13 MOVE                             R11 R9
       14 MOVE                             R12 R1
       15 CALL                             R10 2 1
       16 SETTABLE                         R10 R4 R8
       17 FORGLOOP                         R5 2 ; [-10]
       19 GETTABLEKS                       R6 R0 K5 ["id"]
       21 GETTABLE                         R5 R2 R6
       22 JUMPIFEQKNIL                     R5 ; [+29]
       24 MOVE                             R6 R5
       25 LOADNIL                          R7
       26 LOADNIL                          R8
       27 FORGPREP                         R6
       28 JUMPIFNOTEQKS                    R9 K6 ["field"] ; [+13]
       30 GETUPVAL                         R11 0
       31 GETTABLEKS                       R11 R11 K7 ["localize"]
       33 MOVE                             R12 R10
       34 MOVE                             R13 R3
       35 LOADNIL                          R14
       36 CALL                             R11 3 3
       37 FORGPREP                         R11
       38 SETTABLE                         R15 R4 R14
       39 FORGLOOP                         R11 2 ; [-2]
       41 JUMP                             ; [+8]
       42 GETUPVAL                         R11 0
       43 GETTABLEKS                       R11 R11 K7 ["localize"]
       45 MOVE                             R12 R10
       46 MOVE                             R13 R3
       47 LOADNIL                          R14
       48 CALL                             R11 3 1
       49 SETTABLE                         R11 R4 R9
       50 FORGLOOP                         R6 2 ; [-23]
       52 NEWTABLE                         R6 0 0
       54 GETTABLEKS                       R7 R0 K3 ["children"]
       56 JUMPIF                           R7 ; [+2]
       57 NEWTABLE                         R7 0 0
       59 LOADNIL                          R8
       60 LOADNIL                          R9
       61 FORGPREP                         R7
       62 MOVE                             R13 R6
       63 GETUPVAL                         R14 0
       64 GETTABLEKS                       R14 R14 K8 ["materializeNode"]
       66 MOVE                             R15 R11
       67 MOVE                             R16 R1
       68 MOVE                             R17 R2
       69 MOVE                             R18 R3
       70 CALL                             R14 4 -1
       71 FASTCALL                         TABLE_INSERT ; [+2]
       72 GETIMPORT                        R12 K10 [table.insert]
       74 CALL                             R12 -1 0
       75 FORGLOOP                         R7 2 ; [-14]
       77 SETTABLEKS                       R6 R4 K3 ["children"]
       79 RETURN                           R4 1

MAIN:
        0 PREPVARARGS                      0
        1 NEWTABLE                         R0 8 0
        3 DUPCLOSURE                       R1 K0 [PROTO_0]
        4 SETTABLEKS                       R1 R0 K1 ["lookup"]
        6 DUPCLOSURE                       R1 K2 [PROTO_1]
        7 CAPTURE                          VAL R0
        8 SETTABLEKS                       R1 R0 K3 ["resolve"]
       10 DUPCLOSURE                       R1 K4 [PROTO_3]
       11 CAPTURE                          VAL R0
       12 SETTABLEKS                       R1 R0 K5 ["localize"]
       14 DUPCLOSURE                       R1 K6 [PROTO_4]
       15 CAPTURE                          VAL R0
       16 SETTABLEKS                       R1 R0 K7 ["localizeAlerts"]
       18 DUPCLOSURE                       R1 K8 [PROTO_5]
       19 CAPTURE                          VAL R0
       20 SETTABLEKS                       R1 R0 K9 ["materializeNode"]
       22 RETURN                           R0 1
